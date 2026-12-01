class_name SpellsWindow
extends CanvasLayer
## Fenêtre des sorts (touche S) : un onglet par famille (Voie, race, arme), la liste des sorts avec
## leurs icônes et la fiche du sort choisi. L'onglet de la Voie a toujours 20 cases : ses sorts, puis des
## cases vides pour les sorts pas encore conçus.

const GOLD := Color(0.95, 0.76, 0.3)
const CLASS_SPELL_SLOTS := 20
## Préfixe des passifs de race listés dans l'onglet de la race (suivi de leur index).
const RACE_PASSIVE := "passif_race_"
const TARGET_NAMES := {"ennemis": "ennemis", "allies": "alliés"}
const ELEMENT_NAMES := {"acier": "Acier (Force)", "flamme": "Flamme (Intelligence)", "givre": "Givre (Perception)", "tempete": "Tempête (Agilité)",
	"sacre": "Sacré (Force et Intelligence)", "impie": "Impie (Agilité et Perception)"}
## Noms courts des éléments.
const ELEMENT_LABELS := {"acier": "Acier", "flamme": "Flamme", "givre": "Givre", "tempete": "Tempête", "sacre": "Sacré", "impie": "Impie"}
const ELEMENT_COLORS := {"acier": Color("d9a066"), "flamme": Color("ff8a5a"), "givre": Color("7ccfff"), "tempete": Color("9ade6a"),
	"sacre": Color("ffe9a0"), "impie": Color("c48aff")}

var map_view: MapView

var _panel: PanelContainer
var _tabs: TabBar
var _list: ItemList
var _icon: TextureRect
var _title: Label
var _details: Label
## Maîtrise du sort choisi (sorts de la Voie) : rang, points à placer, bouton pour monter d'un rang.
var _mastery_row: PanelContainer
var _mastery_label: Label
var _mastery_button: Button
## Onglets : { nom, sorts: Array[Spell] }.
var _families: Array[Dictionary] = []
var _selected := ""
## Vrai pendant qu'on change les onglets par le code (pas de rafraîchissement en boucle).
var _quiet := false


## Aperçu des rangs au-dessus de `rank` : pour chacun, les lignes de `describe` qui changent (une à une).
static func rank_preview(base: Spell, rank: int) -> PackedStringArray:
	var preview: PackedStringArray = []
	var before := "\n".join(describe(base.mastered(rank))).split("\n")
	for next in range(rank + 1, Spell.MASTERY_MAX_RANK + 1):
		var after := "\n".join(describe(base.mastered(next))).split("\n")
		var changed := Array(after).filter(func(line: String) -> bool: return not line.is_empty() and line not in before).map(func(line: String) -> String: return line.trim_suffix(" :"))
		preview.append("Rang %d : %s" % [next, " ; ".join(changed) if not changed.is_empty() else "aucun changement"])
		before = after
	return preview


## Fiche d'un sort, ligne par ligne (aussi l'infobulle de la barre de sorts).
static func describe(spell: Spell) -> PackedStringArray:
	var lines: PackedStringArray = [spell.display_name]
	var reach := "soi-même"
	if spell.range_max > 0 and spell.range_min == spell.range_max:
		reach = "%d case%s" % [spell.range_max, "s" if spell.range_max > 1 else ""]
	elif spell.range_max > 0:
		reach = "%d à %d cases" % [spell.range_min, spell.range_max]
	var notes: PackedStringArray = []
	if spell.cast_in_line:
		notes.append("en ligne")
	if not spell.needs_line_of_sight and spell.range_max > 0:
		notes.append("sans ligne de vue")
	if spell.fixed_range:
		notes.append("portée non modifiable")
	lines.append("Coût : %d PA%s — Portée : %s%s" % [spell.pa_cost, " et %d %% des PV max" % spell.hp_cost if spell.hp_cost > 0 else "", reach, "" if notes.is_empty() else " (%s)" % ", ".join(notes)])
	lines.append_array(effect_lines(spell.effects, "", Fighter.ELEMENT_STATE_BONUS + spell.state_bonus))
	if spell.zone_type == Spell.ZONE_CIRCLE:
		lines.append("Zone : cercle de %d case%s" % [spell.zone_size, "s" if spell.zone_size > 1 else ""])
	elif spell.zone_type == Spell.ZONE_LATIN_CROSS:
		lines.append("Zone : croix centrée sur la case visée (tête au loin, pied de 2 cases vers le lanceur)")
	if spell.casts_per_turn > 0:
		lines.append("%d fois par tour au plus" % spell.casts_per_turn)
	if spell.crit_chance != Spell.DEFAULT_CRIT_CHANCE:
		lines.append("Coup critique : %d %%" % spell.crit_chance)
	if spell.cooldown > 0:
		lines.append("Relance : tous les %d tours" % spell.cooldown)
	if not spell.description.is_empty():
		lines.append("")
		lines.append(spell.description)
	return lines


## Une ligne par effet (avec les effets d'une glyphe ou d'un piège, en retrait).
## `state_bonus` : % de chaque état élémentaire (base et rangs de maîtrise de Composition).
static func effect_lines(effects: Array, indent := "", state_bonus := Fighter.ELEMENT_STATE_BONUS) -> PackedStringArray:
	var lines: PackedStringArray = []
	for effect: Dictionary in effects:
		var type: String = effect["type"]
		var element: String = ELEMENT_NAMES.get(effect.get("element", ""), str(effect.get("element", "")))
		var turns := int(effect.get("duree", 0))
		var duration := "%d tour%s" % [turns, "s" if turns > 1 else ""]
		var line := ""
		match type:
			Spell.EFFECT_DAMAGE:
				line = "Dégâts %s : %s%s" % [element, _range_text(effect), " (+%d %% par cran de Blindage, dépensés)" % effect["par_blindage"]
					if effect.has("par_blindage") else " (+%d %% par Gelure de la cible, qui tombent)" % effect["par_gelure"] if effect.has("par_gelure")
					else " par cran d'Hérésie de la cible (tous consommés)" if effect.get("par_heresie", false)
					else " par manipulation temporelle subie par la cible (%d au plus)" % effect["par_manipulation"] if effect.has("par_manipulation") else ""]
				for field: String in ["par_rancune", "par_pv_manquant", "execution", "vol"]:
					if effect.has(field):
						line += {"par_rancune": " (+%d %% par cran de Rancune, dépensés)", "par_pv_manquant": " (+1 %% par %% de PV manquant, %d %% au plus)",
							"execution": " (+%d %% contre une cible sous 30 %% de ses PV)", "vol": " (vole %d %% des PV ôtés)"}[field] % (
							100 if typeof(effect[field]) == TYPE_BOOL else int(effect[field]))
			Spell.EFFECT_HEAL:
				line = "Soin %s : %s%s" % [element, _range_text(effect), " (+%d %% si le croisement est sur une Terre consacrée)" % effect["si_consacree"]
					if effect.has("si_consacree") else ""]
			Spell.EFFECT_HERESY:
				line = "+%d cran(s) d'Hérésie (%d au plus, tout le combat, ne peuvent pas être retirés ; le Bûcher les consomme)" % [effect["min"], Combat.HERESY_MAX]
			Spell.EFFECT_PROCESSION:
				line = "Se téléporte sur la case visée si elle est libre, sinon échange de place avec l'allié visé"
			Spell.EFFECT_SHIELD:
				line = "Bouclier %s : %s%s (absorbe les dégâts jusqu'au prochain tour de la cible)" % [element, _range_text(effect),
					", au moins %d %% des PV payés ce tour" % effect["par_pv_payes"] if effect.has("par_pv_payes") else ""]
			Spell.EFFECT_REMOVE_PM:
				line = "Retire %d PM au prochain tour" % effect["min"]
			Spell.EFFECT_GAIN_PA:
				line = "Donne %d PA%s" % [effect["min"], " (premier lancer du tour)" if effect.get("premier_lancer", false) else ""]
			Spell.EFFECT_TELEPORT:
				line = "Téléporte sur la case visée"
			Spell.EFFECT_BONUS, Spell.EFFECT_MALUS:
				var carac: String = MapView.CARAC_NAMES.get(effect["carac"], effect["carac"])
				if effect["carac"] == "resistance":
					carac = "résistance %s (%%)" % ELEMENT_LABELS.get(effect["element"], effect["element"])
				line = "%s %s : %s (%s)" % ["Bonus" if type == Spell.EFFECT_BONUS else "Malus", carac, _range_text(effect), duration]
			Spell.EFFECT_POISON:
				line = "Poison %s : %s par tour (%s)" % [element, _range_text(effect), duration]
			Spell.EFFECT_BOUNCE:
				line = "Rebond %s : %s à l'ennemi le plus proche (%d case(s) au plus) pas encore touché" % [element, _range_text(effect), effect["distance"]]
			Spell.EFFECT_PUSH:
				line = "Pousse de %s case(s)" % _range_text(effect)
			Spell.EFFECT_PULL:
				line = "Attire de %s case(s)" % _range_text(effect)
			Spell.EFFECT_GLYPH:
				line = ("Terre consacrée sur la zone (%s du lanceur) : alliés dessus +%d %% de soins et de boucliers reçus ; au début du tour de qui s'y trouve :"
					% [duration, Combat.CONSECRATED_HEAL]) if effect.get("consacree", false) else "Glyphe sur la zone (%s du lanceur), au début du tour de qui s'y trouve :" % duration
			Spell.EFFECT_ELEMENT_STATE:
				line = "État élémentaire %s : +%d %% de dégâts de %s, permanent, 3 au plus (le plus ancien part), ne peut pas être retiré" % [
					ELEMENT_LABELS.get(effect["element"], effect["element"]), state_bonus,
					ELEMENT_LABELS.get(effect["element"], effect["element"])]
			Spell.EFFECT_COMPOSE_STATES:
				line = "Choisit d'un coup 3 états élémentaires (+%d %% de dégâts de leur élément chacun, permanents, ne peuvent pas être retirés) :" % \
					state_bonus
				for key in Spell.combinations_of(effect["elements"]):
					line += "\n    · %s" % MapView.element_states_text(Array(key.split("+")))
			Spell.EFFECT_CREATE_SPELL:
				line = "Avec 3 états élémentaires, donne le sort de leur combinaison (2 sorts créés au plus : un 3e chasse le plus ancien) :"
				for key: String in effect["combinaisons"]:
					var created: Spell = effect.get("sorts", {}).get(key)
					line += "\n    · %s : %s" % [MapView.element_states_text(Array(key.split("+"))), created.display_name if created != null else "?"]
			Spell.EFFECT_CHARGE:
				line = "Charge en ligne droite jusqu'au contact de la cible (ou jusqu'à la case si elle est libre) ; les effets suivants ne touchent qu'au contact" + (
					" ; renverse le premier arbre ou rocher du chemin" if effect.get("demolit", false) else " ; passe sur l'eau en la gelant" if effect.get("gele", false) else "")
			Spell.EFFECT_ARMOR:
				line = "+%d cran(s) de Blindage : +%d %% de résistance à tout par cran (%d au plus, %d tours)" % [effect["min"], Fighter.ARMOR_RESISTANCE,
					Fighter.ARMOR_MAX, Combat.STACK_TURNS]
			Spell.EFFECT_FROSTBITE:
				line = "+%d Gelure(s) : −1 PM par Gelure au début de chaque tour ; à %d, gelé un tour (%d tours)" % [effect["min"], Combat.FROST_MAX, Combat.STACK_TURNS]
			Spell.EFFECT_DEMOLISH:
				line = "Démolit l'arbre ou le rocher visé pour le reste du combat"
			Spell.EFFECT_FREEZE:
				line = "Gèle l'eau de la zone (praticable %d tours)" % Combat.FREEZE_TURNS
			Spell.EFFECT_REMOVE_STATES:
				var kinds: PackedStringArray = []
				for kind: String in effect["etats"]:
					kinds.append({"bonus": "bonus", "malus": "malus", "poison": "poisons"}.get(kind, kind))
				line = "Retire les %s (sauf les états qui ne peuvent pas être retirés)" % " et ".join(kinds)
			Spell.EFFECT_STATE:
				line = "État %s (%s)" % [MapView.STATE_NAMES.get(effect["etat"], effect["etat"]), duration]
			Spell.EFFECT_CLOCK:
				line = "Horloge : cadran de 12 cases autour de la cible, 12 h dans la direction du lancer ; la cible passe aussitôt à 12 h (avec son effet), état Manipulation du temps (%s, ne peut pas être retiré) ; quand un sort la décale, l'heure d'arrivée lui applique :" % duration
				for hour in range(1, 13):
					var hour_lines := effect_lines(effect["heures"].get(str(hour), []))
					line += "\n    · %d h : %s" % [hour, " ; ".join(hour_lines) if not hour_lines.is_empty() else "sans effet pour l'instant"]
			Spell.EFFECT_CLOCK_SHIFT:
				var hours := int(effect["heures"])
				line = "Sur son horloge, la cible %s de %d heure%s (une case occupée : échange de place ; un obstacle : heure suivante)" % [
					"avance" if hours > 0 else "recule", absi(hours), "s" if absi(hours) > 1 else ""]
				line += " (en coup critique)" if effect.get("si_critique", false) else ""
			Spell.EFFECT_PULSE:
				line = "Pulsion %s : %s au début du %de tour de la cible (%d au plus, ne peut pas être retirée)" % [element, _range_text(effect),
					int(effect.get("delai", 2)), Combat.MAX_PULSES]
			Spell.EFFECT_RETURN:
				line = "Ramène à sa case du début de son tour%s (case occupée : échange de place)" % (" d'il y a %d tours" % effect["tours"] if int(effect.get("tours", 1)) > 1 else "")
			Spell.EFFECT_FUTURE:
				line = "Envoie %d tour(s) dans le futur : relances, malus%s et poisons écoulés d'un coup, pulsions de ce délai explosées" % [
					int(effect.get("tours", 1)), "" if effect.get("cibles") == Spell.TARGETS_ALLIES else ", bonus"]
			Spell.EFFECT_REPLAY:
				line = "La dernière heure atteinte sur son horloge rejoue son effet, sans bouger"
			Spell.EFFECT_RESPITE:
				line = "Rend %d %% des PV perdus depuis le début de son tour précédent" % int(effect.get("pourcent", 50))
			Spell.EFFECT_SWAP when effect.get("tous", false):
				line = "Échange de place avec la cible"
			Spell.EFFECT_TRAP:
				var zone: Dictionary = effect.get("zone", {})
				line = "Piège invisible pour l'adversaire%s, au premier ennemi qui y entre :" % (
					" (explosion : cercle de %d)" % int(zone["taille"]) if zone.get("type") == Spell.ZONE_CIRCLE else "")
		if line.is_empty():
			continue
		if effect.get("cibles", Spell.TARGETS_ALL) != Spell.TARGETS_ALL and type not in Spell.GROUND_EFFECTS:
			line += " (%s)" % TARGET_NAMES[effect["cibles"]]
		lines.append(indent + line)
		if type in Spell.GROUND_EFFECTS:
			lines.append_array(effect_lines(effect["effets"], indent + "    · "))
	return lines


static func _range_text(effect: Dictionary) -> String:
	var text := func(value: Variant) -> String: return str(value).replace(".", ",")
	return text.call(effect["min"]) if effect["min"] == effect["max"] else "%s à %s" % [text.call(effect["min"]), text.call(effect["max"])]


func _ready() -> void:
	_build()
	_panel.visible = false


func setup(p_map_view: MapView) -> void:
	map_view = p_map_view
	map_view.combat_started.connect(func() -> void: _panel.visible = false)
	map_view.inventory_changed.connect(refresh)
	map_view.character_changed.connect(refresh)


func toggle() -> void:
	if map_view == null or map_view.mode == MapView.Mode.COMBAT:
		return
	_panel.visible = not _panel.visible
	refresh()


func is_open() -> bool:
	return _panel.visible


## Ouvre la fenêtre sur ce sort.
func show_spell(spell_id: String) -> void:
	if map_view == null or map_view.mode == MapView.Mode.COMBAT:
		return
	_panel.visible = true
	_selected = spell_id
	_update_families()
	_quiet = true
	for i in _families.size():
		for spell: Spell in _families[i]["sorts"]:
			if spell.id == spell_id:
				_tabs.current_tab = i
	_quiet = false
	refresh()


func refresh() -> void:
	if map_view == null or not _panel.visible:
		return
	_update_families()
	_list.clear()
	if _families.is_empty():
		return
	var family: Dictionary = _families[clampi(_tabs.current_tab, 0, _families.size() - 1)]
	var shown: Spell = null
	for spell: Spell in family["sorts"]:
		var index := _list.add_item(spell.display_name if spell.effects.is_empty() else "%s   (%d PA)" % [spell.display_name, spell.pa_cost],
			CombatHud.spell_icon(spell.id, map_view.world))
		_list.set_item_custom_fg_color(index, Color(0.92, 0.9, 0.85))
		_list.set_item_metadata(index, spell.id)
		if spell.id == _selected:
			_list.select(index)
			shown = spell
	for i in CLASS_SPELL_SLOTS - family["sorts"].size() if _tabs.current_tab == 0 else 0:
		_list.set_item_disabled(_list.add_item("Sort à venir", ImageTexture.create_from_image(Image.create(40, 40, false, Image.FORMAT_RGBA8))), true)
	if shown == null and not family["sorts"].is_empty():
		shown = family["sorts"][0]
		_selected = shown.id
		_list.select(0)
	_show(shown)


## Familles de sorts du personnage : sa Voie, sa race, son arme.
func _update_families() -> void:
	var world := map_view.world
	var data := world.data
	var families: Array[Dictionary] = []
	var voie: Dictionary = data.voies.get(world.character.voie_id, {})
	var voie_spells: Array[Spell] = []
	# Sorts de rang I et de rang II débloqués, au rang de maîtrise du personnage (GDD § 4.5).
	var character := world.character
	# Sorts que la Voie peut créer (Arcaniste) compris, maîtrisables eux aussi.
	for spell_id in data.masterable_spells(character.voie_id, character.reputation()):
		if data.spells.has(spell_id):
			voie_spells.append(data.spells[spell_id].mastered(character.spell_rank(spell_id)))
	var passive := data.class_passive(character.voie_id, character.reputation())
	if not passive.is_empty():  # Passif de classe (débloqué à Apprenti) : maîtrisable comme un sort, jamais lancé.
		var shown := Spell.new()
		shown.id = passive["id"]
		shown.display_name = "%s (passif)" % passive["nom"]
		shown.description = passive.get("description", "")
		voie_spells.append(shown)
	families.append({"nom": "Voie : %s" % voie.get("nom", "?"), "sorts": voie_spells})
	var race: Dictionary = data.races.get(world.character.race_id, {})
	var race_spells: Array[Spell] = []
	if data.spells.has(race.get("sort", "")):
		race_spells.append(data.spells[race["sort"]])
	var passives := data.race_passives(character.race_id)
	for i in passives.size():  # Passifs de race (GDD § 4.2) : un seul actif, les autres débloqués par le palier des classes.
		var shown := Spell.new()
		shown.id = RACE_PASSIVE + str(i)
		shown.display_name = "%s (%s)" % [passives[i]["nom"], "actif" if passives[i] == data.active_passive(character)
			else "passif" if i < character.unlocked_race_passives() else "verrouillé"]
		shown.description = passives[i].get("description", "")
		race_spells.append(shown)
	families.append({"nom": "Race : %s" % race.get("nom", "?"), "sorts": race_spells})
	var weapon := world.character.inventory.equipped_entry("arme")
	if not weapon.is_empty() and data.items.has(weapon["objet"]):
		var template := Item.entry_template(weapon, data.items)
		var weapon_spells: Array[Spell] = [Spell.from_dict(Item.weapon_spell_data(template))]
		families.append({"nom": "Arme : %s" % template["nom"], "sorts": weapon_spells})
	var names: Array[String] = []
	for family in families:
		names.append(family["nom"])
	var current: Array[String] = []
	for i in _tabs.tab_count:
		current.append(_tabs.get_tab_title(i))
	_families = families
	if names != current:
		_quiet = true
		var keep := _tabs.current_tab
		_tabs.clear_tabs()
		for tab_name in names:
			_tabs.add_tab(tab_name)
		_tabs.current_tab = clampi(keep, 0, names.size() - 1)
		_quiet = false


func _show(spell: Spell) -> void:
	if spell == null:
		_icon.texture = null
		_title.text = "Aucun sort"
		_details.text = ""
		_mastery_row.visible = false
		return
	_icon.texture = CombatHud.spell_icon(spell.id, map_view.world)
	_title.text = spell.display_name
	var color := GOLD
	for effect in spell.effects:
		if effect["type"] in Spell.ELEMENT_EFFECTS:
			color = ELEMENT_COLORS.get(effect["element"], GOLD)
			break
	_title.add_theme_color_override("font_color", color)
	var lines := describe(spell)
	lines.remove_at(0)
	_details.text = spell.description if spell.effects.is_empty() else "\n".join(lines)
	_show_mastery(spell)


## Rang de maîtrise d'un sort de la Voie et bouton pour placer des points (GDD § 4.5) ; caché pour
## les sorts de race et d'arme.
func _show_mastery(spell: Spell) -> void:
	var character := map_view.world.character
	var data := map_view.world.data
	if spell.id.begins_with(RACE_PASSIVE):  # Passif de race : le rendre actif, hors combat, une fois débloqué.
		var index := int(spell.id.trim_prefix(RACE_PASSIVE))
		var tier := Character.tier_name(Character.RACE_PASSIVE_TIERS[index])
		var active: bool = data.race_passives(character.race_id)[index] == data.active_passive(character)
		_mastery_row.visible = true
		_mastery_label.text = "Passif de race actif" if active else "Débloqué : une de vos classes est %s" % tier \
			if index < character.unlocked_race_passives() else "Se débloque quand une de vos classes atteint %s" % tier
		_mastery_button.text = "Rendre actif"
		UiTheme.lock(_mastery_button, "Déjà actif." if active else "Pas encore débloqué." if index >= character.unlocked_race_passives()
			else "Seulement hors combat." if map_view.world.in_combat() else "")
		return
	_mastery_row.visible = spell.id in data.masterable_spells(character.voie_id, character.reputation())
	if not _mastery_row.visible:
		return
	var rank := character.spell_rank(spell.id)
	var points := character.mastery_points()
	var maxed := rank >= Spell.MASTERY_MAX_RANK
	_mastery_label.text = "Maîtrise : rang %d / %d   ·   %d point%s à placer" % [rank, Spell.MASTERY_MAX_RANK, points, "s" if points > 1 else ""]
	if data.spells.has(spell.id):  # Les passifs décrivent leurs rangs dans leur description.
		_details.text += "\n\n" + "\n".join(rank_preview(data.spells[spell.id], rank))
	_mastery_button.text = "Rang maximal" if maxed else "Monter au rang %d\n(%d point%s)" % [rank + 1, rank + 1, "s" if rank > 0 else ""]
	UiTheme.lock(_mastery_button, "" if maxed or points >= rank + 1 else "Il vous manque %d point%s de maîtrise." % [rank + 1 - points, "s" if rank - points > 0 else ""])
	_mastery_button.disabled = _mastery_button.disabled or maxed


func _on_mastery_pressed() -> void:
	map_view.send_command({"type": Protocol.CMD_CHOOSE_RACE_PASSIVE, "entite": map_view.world.player_id, "passif": int(_selected.trim_prefix(RACE_PASSIVE))}
		if _selected.begins_with(RACE_PASSIVE) else {"type": Protocol.CMD_RAISE_SPELL, "entite": map_view.world.player_id, "sort": _selected})


func _on_tab_changed(_index: int) -> void:
	if _quiet:
		return
	_selected = ""
	refresh()


func _on_item_selected(index: int) -> void:
	_selected = _list.get_item_metadata(index)
	refresh()


func _unhandled_key_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key != null and key.pressed and not key.echo and key.keycode == KEY_S:
		toggle()
		get_viewport().set_input_as_handled()


# --- Construction des contrôles ----------------------------------------------------------------

func _build() -> void:
	var frame := UiTheme.window_frame(self, "Sorts", toggle, false)
	_panel = frame.panel
	var column: VBoxContainer = frame.column
	_tabs = UiTheme.tabs([], _on_tab_changed)
	column.add_child(_tabs)

	var row := HBoxContainer.new()
	row.size_flags_vertical = Control.SIZE_EXPAND_FILL
	row.add_theme_constant_override("separation", 14)
	column.add_child(row)
	_list = ItemList.new()
	_list.custom_minimum_size = Vector2(320, 0)
	_list.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_list.fixed_icon_size = Vector2i(40, 40)
	_list.item_selected.connect(_on_item_selected)
	row.add_child(_list)
	var detail := VBoxContainer.new()
	detail.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(detail)
	var title_row := HBoxContainer.new()
	title_row.add_theme_constant_override("separation", 12)
	detail.add_child(title_row)
	_icon = TextureRect.new()
	_icon.custom_minimum_size = Vector2(64, 64)
	_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	title_row.add_child(_icon)
	_title = _label(22, GOLD)
	_title.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title_row.add_child(_title)
	# Fiche défilante : une longue fiche (l'Horloge et ses 12 heures) reste dans la fenêtre, et la
	# ligne de maîtrise en dessous reste visible.
	_details = _label(15, Color(0.92, 0.9, 0.85))
	_details.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	detail.add_child(UiTheme.scroll_area(_details))
	_mastery_row = PanelContainer.new()  # Encadré : la maîtrise se lit comme un bloc à part, avec son bouton.
	detail.add_child(_mastery_row)
	var mastery_line := HBoxContainer.new()
	mastery_line.add_theme_constant_override("separation", 10)
	_mastery_row.add_child(mastery_line)
	_mastery_label = _label(14, GOLD)
	_mastery_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_mastery_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	mastery_line.add_child(_mastery_label)
	_mastery_button = Button.new()
	_mastery_button.focus_mode = Control.FOCUS_NONE
	_mastery_button.pressed.connect(_on_mastery_pressed)
	_mastery_button.custom_minimum_size = Vector2(190, 52)
	mastery_line.add_child(_mastery_button)
	var hint := _label(12, Color(0.6, 0.58, 0.52))
	hint.text = "Touche S : ouvrir / fermer · En combat, les touches 1 à 0 choisissent les sorts de la barre"
	column.add_child(hint)


func _label(font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	return label
