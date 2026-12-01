class_name MountWindow
extends CanvasLayer
## Fenêtre de la monture dressée (GDD § 10.3, `Mount`), ouverte depuis l'inventaire : espèce, robe, nature, palier,
## points, énergie et bonus ; choix de la nature au palier 0, une fois pour toutes.

var map_view: MapView
var _backdrop: ColorRect
var _panel: PanelContainer
var _text: Label
var _natures: HBoxContainer
var _uid := ""


func _ready() -> void:
	layer = 4
	var frame := UiTheme.window_frame(self, "Monture", close)
	_backdrop = frame.backdrop
	_panel = frame.panel
	_text = Label.new()
	_text.add_theme_font_size_override("font_size", 15)
	_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_text.size_flags_vertical = Control.SIZE_EXPAND_FILL
	frame.column.add_child(_text)
	_natures = HBoxContainer.new()
	frame.column.add_child(_natures)
	for nature: String in Mount.NATURES:
		var button := Button.new()
		button.text = "Nature %s (définitive)" % nature
		button.focus_mode = Control.FOCUS_NONE
		button.pressed.connect(func() -> void: map_view.send_command({"type": Protocol.CMD_MOUNT_NATURE, "entite": map_view.world.player_id,
			"objet": _uid, "nature": nature}))
		_natures.add_child(button)
	close()


func setup(p_map_view: MapView) -> void:
	map_view = p_map_view
	map_view.inventory_changed.connect(refresh)


func open(uid: String) -> void:
	_uid = uid
	_panel.visible = true
	_backdrop.visible = true
	refresh()


func close() -> void:
	_panel.visible = false
	_backdrop.visible = false


func is_open() -> bool:
	return _panel.visible


func refresh() -> void:
	var entry: Dictionary = map_view.world.character.inventory.entries.get(_uid, {}) if map_view != null else {}
	if not is_open() or entry.is_empty():
		return
	var mount: Dictionary = entry["monture"]
	var tier := Mount.tier(mount)
	var lines: PackedStringArray = [
		"%s %s, %s, docilité %d" % [str(mount["espece"]).capitalize(), mount.get("robe", ""), "mâle" if mount.get("sexe") == "male" else "femelle", int(mount.get("docilite", 0))],
		"Éléments : %s" % (", ".join(Mount.elements(mount).map(func(e: String) -> String: return e.capitalize())) if not Mount.elements(mount).is_empty()
			else "aucun, mais elle donne un %s" % Mount.RARE.get(mount.get("robe", ""), ["PA ou un PM"])[0].to_upper()),
		"Nature : %s" % (mount.get("nature", "") if not str(mount.get("nature", "")).is_empty() else "à choisir (offensive : caractéristiques ; défensive : résistances)"),
		"Palier %d / %d (%d %% du bonus) : %d points%s" % [tier, Mount.TIERS.size(), tier * 20, int(mount.get("points", 0)),
			" sur %d" % Mount.TIERS[tier] if tier < Mount.TIERS.size() else ", plus rien à gagner"],
		"Énergie : %d / %d (−%d par combat ; à 0, plus de bonus : Gaspard la nourrit s'il a une mangeoire)" % [int(mount.get("energie", Mount.ENERGY_MAX)), Mount.ENERGY_MAX, Mount.ENERGY_PER_FIGHT],
		"", "Bonus :"]
	var bonus := InventoryWindow.roll_lines(entry, {}, false)
	lines.append_array(bonus if not bonus.is_empty() else PackedStringArray(["aucun pour l'instant"]))
	lines.append_array(["", "Portée, elle fait courir plus vite hors combat. Elle gagne des points dans les combats gagnés où elle est portée."])
	_text.text = "\n".join(lines)
	_natures.visible = str(mount.get("nature", "")).is_empty() and tier == 0
