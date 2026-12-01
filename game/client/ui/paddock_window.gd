class_name PaddockWindow
extends CanvasLayer
## Enclos de l'éleveur (`Paddock`), ouvert en parlant au garçon d'enclos : le sac (montures sauvages et objets
## d'élevage) à gauche, l'enclos à droite (montures au dressage, temps restant, objets posés).

var map_view: MapView

var _refusal_texts := {
	Protocol.REASON_PADDOCK_FULL: "L'enclos est plein (une place de plus par palier d'éleveur).",
	Protocol.REASON_INVENTORY_FULL: "Plus de place dans le sac.",
	Protocol.REASON_TOO_FAR: "Le garçon d'enclos est trop loin.",
}
var _backdrop: ColorRect
var _panel: PanelContainer
var _bag_list: ItemList
var _pen_title: Label
var _pen_list: ItemList
var _tools: Label
var _message: Label
var _state: Dictionary = {}
var _received := 0


func _ready() -> void:
	layer = 3
	_build()
	_set_visible(false)


func setup(p_map_view: MapView) -> void:
	map_view = p_map_view
	map_view.paddock_changed.connect(show_paddock)
	map_view.paddock_refused.connect(func(event: Dictionary) -> void: _message.text = _refusal_texts.get(event["raison"], "Impossible."))
	map_view.inventory_changed.connect(refresh)
	map_view.combat_started.connect(close)
	map_view.map_changed.connect(close)


func show_paddock(event: Dictionary) -> void:
	if not is_open():
		_message.text = ""
	_state = event
	_received = Time.get_ticks_msec()
	_set_visible(true)
	refresh()


func close() -> void:
	_set_visible(false)


func is_open() -> bool:
	return _panel.visible


func _process(_delta: float) -> void:
	if is_open() and Engine.get_process_frames() % 30 == 0:
		_fill_pen()


func refresh() -> void:
	if map_view == null or not is_open():
		return
	var world := map_view.world
	_bag_list.clear()
	for entry: Dictionary in world.character.inventory_sheet(world.data)["objets"]:
		if entry["objet"] in [World.WILD_MOUNT, Paddock.TAMED_MOUNT] or entry["objet"] in Paddock.TOOLS:
			var index := _bag_list.add_item("%s%s" % [_mount_name(entry["monture"]) if not entry["monture"].is_empty() else entry["nom"],
				" ×%d" % entry["quantite"] if int(entry["quantite"]) > 1 else ""], InventoryWindow.item_icon(entry["objet"]))
			_bag_list.set_item_metadata(index, entry["uid"])
	_fill_pen()
	var tools: Array = _state.get("objets", [])
	_tools.text = "Objets posés : %s (−%d %% de dressage chacun)" % [", ".join(tools.map(func(id: String) -> String: return world.data.items[id]["nom"]))
		if not tools.is_empty() else "aucun", Paddock.TOOL_BONUS]


func _fill_pen() -> void:
	var mounts: Array = _state.get("montures", [])
	var elapsed := (Time.get_ticks_msec() - _received) / 1000.0
	_pen_title.text = "Enclos (%d / %d)" % [mounts.size(), _state.get("places", 0)]
	var selected := _pen_list.get_selected_items()
	_pen_list.clear()
	for mount: Dictionary in mounts:
		var left := ceili((float(mount["reste"]) - elapsed) / 60.0)
		_pen_list.add_item("%s : %s" % [_mount_name(mount["monture"]), "dressée !" if left <= 0 else "dressée dans %d min" % left])
	if not selected.is_empty() and selected[0] < _pen_list.item_count:
		_pen_list.select(selected[0])


func _mount_name(mount: Dictionary) -> String:
	return "%s %s (%s, docilité %d)" % [str(mount.get("espece", "")).capitalize(), mount.get("robe", ""),
		"mâle" if mount.get("sexe") == "male" else "femelle", int(mount.get("docilite", 0))]


func _send(action: String, extra: Dictionary) -> void:
	_message.text = ""
	map_view.send_command({"type": Protocol.CMD_PADDOCK, "entite": map_view.world.player_id, "pnj": _state.get("pnj", ""), "action": action}.merged(extra))


func _set_visible(shown: bool) -> void:
	_panel.visible = shown
	_backdrop.visible = shown


func _build() -> void:
	var frame := UiTheme.window_frame(self, "Enclos", close)
	_backdrop = frame.backdrop
	_panel = frame.panel
	var row := HBoxContainer.new()
	row.size_flags_vertical = Control.SIZE_EXPAND_FILL
	row.add_theme_constant_override("separation", 12)
	frame.column.add_child(row)
	_bag_list = _column(row, "Sac : montures et objets d'élevage")
	var deposit := Button.new()
	deposit.text = "Déposer »"
	deposit.focus_mode = Control.FOCUS_NONE
	deposit.pressed.connect(func() -> void:
		if not _bag_list.get_selected_items().is_empty():
			_send("deposer", {"objet": _bag_list.get_item_metadata(_bag_list.get_selected_items()[0])}))
	var feed := Button.new()
	feed.text = "Nourrir"
	feed.focus_mode = Control.FOCUS_NONE
	feed.tooltip_text = "Monture dressée choisie dans le sac : énergie au plein, s'il y a une mangeoire posée."
	feed.pressed.connect(func() -> void:
		if not _bag_list.get_selected_items().is_empty():
			_send("nourrir", {"objet": _bag_list.get_item_metadata(_bag_list.get_selected_items()[0])}))
	var middle := VBoxContainer.new()
	middle.alignment = BoxContainer.ALIGNMENT_CENTER
	middle.add_child(deposit)
	middle.add_child(feed)
	row.add_child(middle)
	_pen_list = _column(row, "")
	_pen_title = _pen_list.get_parent().get_child(0)
	var take := Button.new()
	take.text = "« Sortir"
	take.focus_mode = Control.FOCUS_NONE
	take.tooltip_text = "Dressée, elle sort prête à monter, avec du fumier. Avant, elle ressort sauvage et son dressage est perdu."
	take.pressed.connect(func() -> void:
		if not _pen_list.get_selected_items().is_empty():
			_send("sortir", {"place": _pen_list.get_selected_items()[0]}))
	frame.column.add_child(take)
	_tools = _label(13, Color(0.85, 0.82, 0.72))
	frame.column.add_child(_tools)
	_message = _label(14, Color(1.0, 0.5, 0.4))
	frame.column.add_child(_message)


func _column(row: HBoxContainer, title: String) -> ItemList:
	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(box)
	var label := _label(15, Color(0.85, 0.82, 0.72))
	label.text = title
	box.add_child(label)
	var list := ItemList.new()
	list.fixed_icon_size = Vector2i(28, 28)
	list.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.add_child(list)
	return list


func _label(font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return label
