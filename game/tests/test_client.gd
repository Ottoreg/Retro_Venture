extends "res://tests/test_case.gd"
## Test de bout en bout de la scène du monde : exploration → combat → retour, sans affichage.
## Les animations sont accélérées en appelant `_process` à la main.


## Minicarte dépliée au début de chaque test (l'état est gardé dans `Session`, d'un test à l'autre).
func before_each() -> void:
	Session.tracker_folded = false
	Session.message_log_folded = false
	Session.message_log_channel = MessageLog.CHANNEL_ALL
	Session.quest_pin = {}
	Options.path = "user://options_tests.cfg"  # Jamais les options du joueur.
	Options.reset()


func _run_until_idle(view: MapView) -> void:
	for i in 1000:
		if not view.is_busy():
			return
		view.advance(0.5)


## Textes flottants affichés par la carte.
func _floating_texts(view: MapView) -> Array:
	return view._floating.map(func(text: Dictionary) -> String: return text["text"])


func test_scene_du_monde_jusqu_au_combat_et_retour() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	assert_true(view.server != null, "monde créé")
	assert_eq(view.server.groups().size(), 3, "groupes de monstres de Brumerive")

	# Clic sur un groupe : le joueur marche jusqu'à lui et le combat commence.
	var group: Dictionary = view.server.groups()[0]
	view._on_click(group["case"])
	_run_until_idle(view)
	assert_eq(view.mode, MapView.Mode.COMBAT, "mode combat")
	assert_true(view.is_placement(), "phase de placement")
	assert_eq(hud._spell_buttons.size(), 21, "20 sorts du Guerrier et le sort racial (plus d'arme de départ)")
	# Glisser un sort sur une autre place : l'occupant prend sa place, gardé par le personnage, et les touches suivent.
	var first: String = hud._bar_places.find_key(2)
	var second: String = hud._bar_places.find_key(5)
	hud._arrange_spell(first, 5)
	_run_until_idle(view)
	assert_eq([hud._bar_places[first], hud._bar_places[second]], [5, 2], "sorts échangés")
	assert_eq(view.server.character.classes[view.server.character.voie_id]["barre"][first], 5, "places gardées par le personnage")
	assert_eq((hud._spells_grid.get_child(3) as CombatHud.SpellSlot).spell_id, first, "le sort est à sa nouvelle place")
	hud._arrange_spell(first, 0)
	_run_until_idle(view)
	assert_eq(hud._bar_places[first], 0, "une place libre aussi")
	assert_true(hud._spells_grid.get_child(3).spell_id.is_empty())

	view.request_start_fight()
	_run_until_idle(view)
	assert_true(view.is_player_turn(), "la main revient au joueur")

	# Survol d'un monstre : ses infos remplacent la barre de sorts.
	var enemy: Fighter = null
	for fighter in view.server.combat.fighters:
		if fighter.team != Fighter.TEAM_PLAYERS:
			enemy = fighter
	view._set_hovered(enemy.cell)
	assert_true(hud._target_box.visible and not hud._spells_box.visible, "infos de la cible à la place des sorts")
	assert_eq(hud._target_name.text, enemy.display_name)
	assert_eq(hud._target_level.text, "Palier %d" % view.server.data.monster_tier(enemy.kind))
	assert_true(hud._target_stats.text.contains("PV %d / %d" % [enemy.hp, enemy.max_hp]), hud._target_stats.text)
	assert_eq(hud._target_resistances.size(), 6, "résistances aux 6 éléments")
	assert_eq(hud._target_resistances["givre"].text, "Givre " + CombatHud.percent_text(enemy.resistance("givre")))
	view._set_hovered(view.server.combat.get_fighter(World.PLAYER_ID).cell + Vector2i(40, 40))
	assert_true(hud._spells_box.visible and not hud._target_box.visible, "les sorts reviennent")
	var fighter := view.player_fighter()
	view.select_spell(fighter.spells[0].id)
	assert_eq(view.selected_spell, fighter.spells[0].id, "sort sélectionné")
	view.select_spell(fighter.spells[0].id)
	assert_eq(view.selected_spell, "", "second clic : sort désélectionné")

	# Le joueur passe ses tours jusqu'à la fin du combat.
	for i in 100:
		if view.mode == MapView.Mode.EXPLORATION:
			break
		view.request_end_turn()
		_run_until_idle(view)
	assert_true(hud._result_panel.visible, "récap de fin de combat affiché")
	assert_eq(view.mode, MapView.Mode.EXPLORATION, "le combat est terminé sans attendre le récap")
	assert_false(view.server.in_combat())
	assert_false(view.is_busy(), "rien ne bloque : le joueur peut rejouer, récap ouvert")
	assert_eq(hud._result_title.text, "Défaite…", "le joueur n'a rien fait")
	assert_true(hud._result_detail.text.contains("Pierre de Passage « Brumerive »"), hud._result_detail.text)
	assert_true(hud._result_info.text.contains("tour"), "durée du combat : " + hud._result_info.text)
	var bands := PackedStringArray()
	for strip in hud._result_rows.get_children():
		var content: Control = strip.get_child(0)
		if content is Label:
			bands.append(content.text)
	assert_eq(bands, PackedStringArray(["Gagnants", "Perdants"]), "les monstres gagnent, le joueur perd")
	assert_true(hud._result_rows.get_child_count() >= 5, "en-tête, deux bandeaux, le joueur et au moins un monstre")
	assert_true(hud.is_result_open())
	var cancel := InputEventAction.new()
	cancel.action = "ui_cancel"
	cancel.pressed = true
	scene._unhandled_input(cancel)
	assert_false(hud._result_panel.visible, "Échap referme le récap")
	var stone := view.current_map().travel_stone()
	assert_true(GameMap.is_adjacent(view.server.position_of(World.PLAYER_ID), stone), "réveil à côté de la Pierre de Passage")
	assert_eq(hud._message_label.text, "Vous vous réveillez près de la Pierre de Passage « Brumerive », un peu groggy.")
	scene.free()


func test_reveil_sur_une_autre_carte() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	# Combat perdu dans les champs de l'est : le point de résurrection est la pierre du village.
	Session.start_map = "brumerive_1_0"
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	Session.start_map = ""
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	view.request_start_fight()
	_run_until_idle(view)
	view.server.combat.get_fighter(World.PLAYER_ID).hp = 1
	view.refresh_state()
	for i in 100:
		if view.mode == MapView.Mode.EXPLORATION:
			break
		view.request_end_turn()
		_run_until_idle(view)
	assert_eq(hud._result_title.text, "Défaite…")
	assert_true(hud.is_result_open(), "récap affiché après le retour en exploration")
	assert_eq(view.mode, MapView.Mode.EXPLORATION)
	assert_eq(view.server.map.id, "brumerive_0_0", "réveil au village")
	assert_eq(view.current_map().id, "brumerive_0_0", "l'affichage a suivi")
	assert_true(GameMap.is_adjacent(view.server.position_of(World.PLAYER_ID), view.current_map().travel_stone()))
	assert_eq(view._actors[World.PLAYER_ID]["pos"], Vector2(view.server.position_of(World.PLAYER_ID)))
	assert_eq(view.server.visited_maps(), ["brumerive_1_0", "brumerive_0_0"] as Array[String])
	assert_eq(hud._message_label.text, "Vous vous réveillez près de la Pierre de Passage « Brumerive », un peu groggy.")
	scene.free()


func test_pnj_et_changement_de_carte() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var map := view.current_map()

	# Parler à Alric : il propose le tutoriel (fenêtre de quête), qu'on accepte.
	var npc := map.get_npc("alric_le_berger")
	assert_false(npc.is_empty(), "Alric au village")
	view._on_click(npc["case"])
	_run_until_idle(view)
	assert_true(scene.quest_dialog.is_open(), "proposition de quête")
	assert_eq(scene.quest_dialog.quest_id(), "brumerive_tutoriel")
	scene.quest_dialog.accept()
	_run_until_idle(view)
	assert_true(view.server.character.quests.is_active("brumerive_tutoriel"))
	assert_true(scene.quest_tracker.is_shown(), "quête suivie, dans la bande gauche")
	var hud: CombatHud = scene.get_node("CombatHud")
	_sort_layout(hud.bands()[0])
	scene.quest_tracker._place()
	assert_true(hud.bands()[0].get_global_rect().encloses(scene.quest_tracker.frame_rect()),
		"pas sur la zone de jeu : %s" % scene.quest_tracker.frame_rect())
	assert_true(scene.quest_tracker.shown_text().contains("Bienvenue à Brumerive"), scene.quest_tracker.shown_text())
	scene.quest_tracker.set_folded(true)
	assert_false(scene.quest_tracker._lines.visible, "suivi replié : seulement le nom de la quête")
	scene.quest_tracker.set_folded(false)
	assert_true(scene.quest_tracker._lines.visible)

	# Lui reparler : le joueur s'approche, la bulle s'affiche, chaque clic passe à la suite.
	view._on_click(npc["case"])
	_run_until_idle(view)
	var lines: Array = view.server.data.quests["brumerive_tutoriel"]["dialogues"]["alric_le_berger"]["en_cours"]
	assert_true(view._bubble.visible, "bulle de dialogue affichée")
	assert_eq(view._bubble_text.text, lines[0])
	for i in lines.size():
		view._next_dialogue_line()
	assert_false(view._bubble.visible, "bulle fermée après la dernière réplique")

	# Sortie par le bord droit.
	var exit_cell := Vector2i(-1, -1)
	for cell: Vector2i in map.cells():
		if map.is_walkable(cell) and "droite" in map.exit_directions(cell):
			exit_cell = cell
			break
	assert_true(map.is_inside(exit_cell), "case de sortie trouvée")
	view._on_click(exit_cell)
	_run_until_idle(view)
	assert_eq(view.server.map.id, map.exits["droite"])
	assert_eq(view.current_map().id, map.exits["droite"], "la vue affiche la nouvelle carte")
	assert_true(view.current_map().is_walkable(view.server.position_of(World.PLAYER_ID)))
	scene.free()


## Noms cliquables des textes de quête : un clic pose un repère sur la minicarte et la carte du
## monde ; le même clic le retire, arriver sur sa carte aussi.
func test_reperes_de_quete() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var minimap: Minimap = scene.get_node("Minimap")
	var world_map: WorldMapWindow = scene.get_node("WorldMapWindow")
	var world := view.world

	# Noms reconnus : PNJ (nom complet, court, mot propre), cartes, zones ; rien d'ambigu.
	var pins := {}
	for entries: Array in QuestLinks.names(world).values():
		for entry: Dictionary in entries:
			pins[entry["texte"]] = entry["carte"]
	assert_eq(pins.get("Grumm"), "crasse_roc_0_0", "nom court d'un PNJ")
	assert_eq(pins.get("Pansu"), "brumerive_0_0", "un mot propre au PNJ")
	assert_eq(pins.get("Mère Pomponne"), "brumerive_2_0")
	assert_false(pins.has("Pomponne"), "partagé par deux PNJ : pas de lien")
	assert_false(pins.has("Capitaine"), "un titre seul")
	assert_false(pins.has("Cogneuse"), "une épithète")
	assert_eq(pins.get("la Brèche"), "hautepierre_4_4", "une carte, sans majuscule")
	assert_eq(pins.get("Brumerive — Moulin de Tournevent"), "brumerive_1_1", "nom complet d'une carte")
	assert_eq(pins.get("Trône de Cendre"), "cendre_0_0", "sans « (élite) »")
	assert_eq(pins.get("Hautepierre"), "hautepierre_2_2", "une zone : sa Pierre de Passage")
	var linked := QuestLinks.linkify("Voir Grumm [vite], pas Grummeau, ni à la Grand-Place.", world)
	assert_true(linked.contains("[url=repere:crasse_roc_0_0|Grumm]Grumm[/url]"), linked)
	# Tous les noms reconnus (accents, apostrophes) : le BBCode se lit, rien ne reste en clair.
	var probe := RichTextLabel.new()
	probe.bbcode_enabled = true
	tree.root.add_child(probe)
	for entries: Array in QuestLinks.names(world).values():
		for entry: Dictionary in entries:
			probe.text = QuestLinks.linkify("Voir %s." % entry["texte"], world)
			assert_eq(probe.get_parsed_text(), "Voir %s." % entry["texte"], probe.text)
	probe.free()
	var lindore := QuestLinks.linkify("Lindorë Feuille-d'Argent coud.", world)
	var meta := lindore.get_slice("[url=", 1).get_slice("]", 0)
	assert_eq(QuestLinks.parse(meta), {"carte": "sylvebrume_0_0", "nom": "Lindorë Feuille-d'Argent"}, lindore)
	assert_true(linked.contains("[lb]vite]"), "crochets échappés : " + linked)
	assert_false(linked.contains("|Grumm]Grummeau"), "un mot entier seulement")
	assert_true(linked.contains("|Grand-Place]Grand-Place[/url]"), linked)

	# Le journal : texte et objectifs en liens.
	var npc := view.current_map().get_npc("alric_le_berger")
	view._on_click(npc["case"])
	_run_until_idle(view)
	scene.quest_dialog.accept()
	_run_until_idle(view)
	var journal: QuestsWindow = scene.quests_window
	journal.toggle()
	assert_true(journal._details.text.contains("[url=repere:brumerive_0_0|Alric%20le%20berger]"), journal._details.text)

	# La quête suivie : son objectif en épingle jaune, posée toute seule ; rien pour « équiper ».
	assert_eq(QuestLinks.objective_pin(world), {}, "équiper : nulle part en particulier")
	assert_eq(minimap._grid.objective, {})
	view.server.character.quests.set_step("brumerive_tutoriel", 1, 1)
	view.refresh_state()
	var prey: String = world.data.quests["brumerive_tutoriel"]["etapes"][1]["objectifs"][0]["monstre"]
	var objective := QuestLinks.objective_pin(world)
	assert_true(objective.get("carte", "") in world.quest_book.monster_maps(prey), "%s : %s" % [prey, objective])
	assert_true(str(objective["nom"]).begins_with("Bienvenue à Brumerive : "), str(objective))
	minimap.refresh()
	assert_eq(minimap._grid.objective, objective, "sur la minicarte")

	# Clic sur le Moulin : repère, carte du monde ouverte sur sa zone, épingle sur la minicarte.
	journal._details.meta_clicked.emit("repere:brumerive_1_1|Moulin de Tournevent")
	assert_eq(Session.quest_pin, {"carte": "brumerive_1_1", "nom": "Moulin de Tournevent"})
	assert_true(world_map.is_open(), "carte du monde ouverte")
	assert_eq(world_map.current_zone(), "brumerive")
	assert_true(world_map._grid.pin_in_grid())
	assert_eq(world_map._grid.objective, objective, "et sur la carte du monde")
	assert_true(world_map._clear_pin.visible, "bouton « Retirer le repère »")
	assert_true(minimap._grid.pin_in_grid(), "épingle sur la minicarte")
	var moulin: Dictionary = minimap.shown_layout()["cases"].filter(func(c: Dictionary) -> bool: return c["id"] == "brumerive_1_1")[0]
	assert_true(minimap._grid.case_tooltip(moulin).ends_with("Repère : Moulin de Tournevent"))
	world_map.close()
	# Hors de la fenêtre de la minicarte (même zone) : une flèche au bord, pas d'épingle.
	journal._details.meta_clicked.emit("repere:brumerive_3_2|Palissade de Krasbouk")
	assert_eq(minimap._grid.pin_cell(), WorldMapLayout.world_position("brumerive_3_2", WorldMapLayout.ZONE_ORIGINS) - minimap.shown_layout()["origine"])
	assert_false(minimap._grid.pin_in_grid())
	# Le même nom une seconde fois : retiré.
	journal._details.meta_clicked.emit("repere:brumerive_3_2|Palissade de Krasbouk")
	assert_eq(Session.quest_pin, {}, "retiré")
	assert_eq(minimap._grid.pin_cell(), null)
	world_map.close()
	journal.toggle()

	# Arriver sur la carte du repère le retire.
	var map := view.current_map()
	scene._on_pin_requested({"carte": map.exits["droite"], "nom": "Champs de l'est"})
	world_map.close()
	for cell: Vector2i in map.cells():
		if map.is_walkable(cell) and "droite" in map.exit_directions(cell):
			view._on_click(cell)
			break
	_run_until_idle(view)
	assert_eq(view.server.map.id, map.exits["droite"])
	assert_eq(Session.quest_pin, {}, "repère atteint")
	scene.free()


## Fenêtre sans focus ou cachée : le navigateur ralentit le jeu et Godot plafonne le `delta` d'une
## image. Le temps réel écoulé est rattrapé (marche de plusieurs cases d'un coup), sauf la pause.
func test_le_temps_continue_sans_le_focus() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	view._last_tick_usec = Time.get_ticks_usec() - 30 * 1000000
	assert_true(view._real_delta(0.13) >= 29.9, "30 s d'absence rattrapées")
	view._last_tick_usec = Time.get_ticks_usec() - 5000 * 1000000
	assert_eq(view._real_delta(0.13), MapView.MAX_CATCH_UP, "rattrapage plafonné")
	view._notification(Node.NOTIFICATION_UNPAUSED)
	assert_eq(view._real_delta(0.02), 0.02, "le temps du menu pause ne compte pas")

	var map := view.current_map()
	var start := view.server.position_of(World.PLAYER_ID)
	var far := start
	var longest := 0
	for cell: Vector2i in map.cells():
		if not map.is_walkable(cell) or not map.exit_directions(cell).is_empty():
			continue
		var length := map.find_path(start, cell).size()
		if length > longest:
			longest = length
			far = cell
	view._on_click(far)
	view.advance(60.0)
	var shown: Vector2 = view.actor(World.PLAYER_ID)["pos"]
	assert_eq(Vector2i(shown.round()), far, "toute la marche faite en une seule image de rattrapage")
	scene.free()


## Bordures d'interface autour de la zone de jeu, comme Dofus 2 : la carte, à l'échelle, tient entre
## les deux bandes latérales et la barre du bas (pas de bandeau en haut), et rien ne passe dessus.
func test_interface_hors_de_la_zone_de_jeu() -> void:
	# En 1280 × 720 : bandes d'au moins 150 px, carte à environ 81 %.
	var screen := Vector2(1280, 720)
	var area := ScreenLayout.play_rect(screen)
	assert_almost_eq(ScreenLayout.map_scale(screen), 980.0 / 1216.0, 0.001)
	assert_almost_eq(ScreenLayout.band_width(screen), ScreenLayout.BAND, 0.5)
	assert_true(area.position.y >= ScreenLayout.TOP and area.end.y <= screen.y - ScreenLayout.BOTTOM, "%s" % area)
	# Écran plus large (21:9) : le surplus élargit les bandes. Plus haut (4:3) : marge au-dessus.
	assert_true(ScreenLayout.band_width(Vector2(1706, 720)) > ScreenLayout.BAND + 50.0, "bandes élargies")
	# Sans bandeau, la carte prend toute la hauteur au-dessus de la barre dès que l'écran est assez large.
	assert_eq(ScreenLayout.TOP, 0.0)
	assert_almost_eq(ScreenLayout.map_scale(Vector2(1706, 720)), (720.0 - ScreenLayout.BOTTOM) / 544.0, 0.001)
	var tall := ScreenLayout.play_rect(Vector2(1280, 960))
	assert_almost_eq(tall.size.x, 980.0, 0.5)
	assert_true(tall.position.y > ScreenLayout.TOP + 50.0, "carte posée sur la barre, marge en haut : %s" % tall)
	assert_almost_eq(tall.end.y, 960.0 - ScreenLayout.BOTTOM, 1.0)
	# Une petite carte (intérieur) garde l'échelle et se centre dans la zone.
	var small := ScreenLayout.map_position(screen, Vector2(704, 160))
	assert_almost_eq(small.x + 704.0 * ScreenLayout.map_scale(screen) / 2.0, area.get_center().x, 1.0)

	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	var minimap: Minimap = scene.get_node("Minimap")
	var viewport_size: Vector2 = scene.get_viewport_rect().size
	assert_almost_eq(view.scale.x, ScreenLayout.map_scale(viewport_size), 0.001, "carte à l'échelle de la zone")
	var map_rect := Rect2(view.position, view.current_map().screen_rect().size * view.scale)
	assert_true(ScreenLayout.play_rect(viewport_size).grow(1.0).encloses(map_rect), "%s" % map_rect)
	for band: Control in hud.bands():
		_sort_layout(band)
		assert_false(band.get_global_rect().intersects(map_rect), "bande hors de la zone : %s" % band.get_global_rect())
	# Les messages s'affichent dans la bande droite, hors de la zone de jeu.
	hud.show_message("À vous de jouer !")
	assert_true(hud.bands()[1].is_ancestor_of(hud._message_label), "message dans la bande droite")
	assert_false(hud._message_label.get_global_rect().intersects(map_rect))
	assert_false(hud.bar().get_global_rect().intersects(map_rect), "barre du bas hors de la zone")
	assert_true(hud.bar().is_ancestor_of(hud.message_log), "historique dans la barre du bas")
	minimap._place()
	assert_true(hud.bands()[0].get_global_rect().encloses(minimap.frame_rect()), "minicarte dans la bande gauche")
	assert_true(minimap.frame_rect().size.x > minimap.frame_rect().size.y, "minicarte plus large que haute, comme les cartes")
	# Le suivi des quêtes : voir `test_pnj_et_changement_de_carte` ; l'ordre de jeu (bande droite) :
	# `test_ergonomie_du_combat`.
	view.advance(0.1)
	scene.free()


## Range tout de suite les conteneurs sous `root` (Godot le fait aux images suivantes).
func _sort_layout(root: Control) -> void:
	var controls: Array = [root] + root.find_children("*", "Control", true, false)
	for i in 2:
		for control: Control in controls:
			control.update_minimum_size()
		for control: Control in controls:
			if control is Container:
				control.notification(Container.NOTIFICATION_SORT_CHILDREN)


func test_nouveau_clic_pendant_la_marche() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var map := view.current_map()
	var start := view.server.position_of(World.PLAYER_ID)

	# Case la plus lointaine du départ, sans PNJ ni sortie.
	var far := start
	var longest := 0
	for cell: Vector2i in map.cells():
		if not map.is_walkable(cell) or not map.exit_directions(cell).is_empty():
			continue
		var length := map.find_path(start, cell).size()
		if length > longest:
			longest = length
			far = cell
	assert_true(longest >= 4, "trajet assez long pour être interrompu")

	view._on_click(far)
	view.advance(0.1)
	assert_true(view.is_busy(), "le joueur est en train de marcher")
	view._on_click(start)
	assert_eq(view._pending_click, MapView.NO_CELL, "le clic n'attend pas la fin de la marche")
	_run_until_idle(view)
	assert_eq(view.server.position_of(World.PLAYER_ID), start, "nouvelle destination prise en compte")
	var shown: Vector2 = view.actor(World.PLAYER_ID)["pos"]
	assert_eq(Vector2i(shown.round()), start, "l'affichage suit le noyau")
	scene.free()



func test_course_et_bouton_s_asseoir() -> void:
	assert_eq(MapView.walk_speed(MapView.RUN_CELLS), MapView.WALK_SPEED, "on marche jusqu'à 3 cases")
	assert_eq(MapView.walk_speed(MapView.RUN_CELLS + 1), MapView.WALK_SPEED * MapView.RUN_FACTOR, "on court au-delà")
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var button: Button = scene.get_node("CombatHud")._sit_button
	assert_true(button.visible and not button.button_pressed, "bouton visible hors combat")
	button.pressed.emit()
	_run_until_idle(view)
	assert_true(view.server.sitting and view.actor(World.PLAYER_ID)["assis"], "assis")
	assert_eq(button.text, "Se lever")
	var start := view.server.position_of(World.PLAYER_ID)
	for cell in IsoGrid.neighbors_4(start):
		if view.current_map().is_walkable(cell) and view.current_map().exit_directions(cell).is_empty():
			view._on_click(cell)
			break
	_run_until_idle(view)
	assert_false(view.server.sitting or view.actor(World.PLAYER_ID)["assis"], "relevé en marchant")
	assert_eq(button.text, "S'asseoir")
	scene.free()


func test_interrompre_la_marche_vers_un_combat_ou_une_sortie() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var map := view.current_map()
	var start := view.server.position_of(World.PLAYER_ID)

	# Vers un groupe de monstres, puis contrordre : pas de combat.
	var group: Dictionary = view.server.groups()[0]
	view._on_click(group["case"])
	view.advance(0.1)
	assert_true(view.is_busy(), "en marche vers le groupe")
	assert_false(view.server.in_combat(), "le combat attend l'arrivée")
	view._on_click(start)
	_run_until_idle(view)
	assert_eq(view.mode, MapView.Mode.EXPLORATION, "pas de combat")
	assert_false(view.server.in_combat())
	assert_eq(view.server.position_of(World.PLAYER_ID), start)

	# Vers la sortie, puis contrordre : on reste sur la carte.
	var exit_cell := Vector2i(-1, -1)
	for cell: Vector2i in map.cells():
		if map.is_walkable(cell) and "droite" in map.exit_directions(cell):
			exit_cell = cell
			break
	view._on_click(exit_cell)
	view.advance(0.1)
	assert_true(view.is_busy(), "en marche vers la sortie")
	assert_eq(view.server.map.id, map.id, "le changement de carte attend l'arrivée")
	view._on_click(start)
	_run_until_idle(view)
	assert_eq(view.server.map.id, map.id, "toujours sur la même carte")
	assert_eq(view.current_map().id, map.id)
	assert_eq(view.server.position_of(World.PLAYER_ID), start)
	scene.free()


func test_boutique_du_marchand() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var shop: ShopWindow = scene.get_node("ShopWindow")
	var merchant: Dictionary = {}
	for npc: Dictionary in view.current_map().npcs:
		if npc["marchand"]:
			merchant = npc
	assert_false(merchant.is_empty(), "un marchand au village")

	view._on_click(merchant["case"])
	_run_until_idle(view)
	assert_true(shop.is_open(), "la boutique s'ouvre")
	assert_false(view._bubble.visible, "pas de bulle de dialogue")
	var sold := view.server.data.items.values().filter(func(item: Dictionary) -> bool: return Item.is_sold(item)).size()
	assert_eq(shop._list.item_count, sold, "tous les objets en vente (sauf « boutique » : false)")
	# Recherche : par mot du nom ou du type, sans accents ni majuscules.
	var first: Dictionary = shop._shop["articles"][0]
	shop._search.text = ShopWindow.fold_text(first["nom"]).to_upper()
	shop._search.text_changed.emit(shop._search.text)
	assert_true(shop._list.item_count >= 1 and shop._list.item_count < sold, "recherche : %d" % shop._list.item_count)
	for i in shop._list.item_count:
		assert_true(ShopWindow.fold_text(shop._list.get_item_text(i)).contains(ShopWindow.fold_text(first["nom"])))
	shop._search.text = "zzzz introuvable"
	shop._search.text_changed.emit(shop._search.text)
	assert_eq(shop._list.item_count, 0)
	shop._search.text = ""
	shop._search.text_changed.emit("")
	assert_eq(shop._list.item_count, sold)
	assert_true(ShopWindow.matches_search({"nom": "Bâton d'Élan", "type": "arme"}, "baton elan"))
	assert_false(ShopWindow.matches_search({"nom": "Bâton d'Élan", "type": "arme"}, "baton chêne"))

	# Achat d'une ressource en plusieurs exemplaires.
	var inventory := view.server.character.inventory
	inventory.ecus = 500
	view.refresh_state()
	var cheapest := -1
	for i in shop._shop["articles"].size():
		var article: Dictionary = shop._shop["articles"][i]
		if article["type"] == Item.TYPE_RESOURCE and (cheapest < 0 or int(article["prix"]) < int(shop._shop["articles"][cheapest]["prix"])):
			cheapest = i
	var resource: Dictionary = shop._shop["articles"][cheapest]
	assert_eq(resource["type"], Item.TYPE_RESOURCE)
	shop._on_item_selected(cheapest)
	assert_true(shop._quantity_box.visible, "quantité réglable pour une ressource")
	shop._quantity.value = 3
	shop._on_action_pressed()
	assert_eq(inventory.quantity_of(resource["objet"]), 3, "achat effectué")
	assert_eq(inventory.ecus, 500 - 3 * int(resource["prix"]))
	assert_true(shop._message.text.begins_with("Acheté"), shop._message.text)
	var hud: CombatHud = scene.get_node("CombatHud")
	var trades := hud.message_log.lines(MessageLog.CHANNEL_TRADE)
	assert_eq(trades.size(), 1, "achat dans l'historique du commerce")
	assert_true(trades[0].contains(resource["nom"]) and trades[0].contains("×3") and trades[0].contains("chez %s," % merchant["nom"].get_slice(",", 0))
		and trades[0].contains("−%d brumes" % (3 * int(resource["prix"]))), trades[0])

	# Revente de ces ressources.
	shop._on_tab_pressed(ShopWindow.SELL)
	shop._selected = resource["objet"]
	shop.refresh()
	shop._quantity.value = 3
	shop._on_action_pressed()
	assert_eq(inventory.quantity_of(resource["objet"]), 0, "vente effectuée")
	assert_eq(inventory.ecus, 500 - 3 * int(resource["prix"]) + 3 * Item.sell_price(view.server.data.items[resource["objet"]]))
	assert_true(shop._message.text.begins_with("Vendu"), shop._message.text)
	trades = hud.message_log.lines(MessageLog.CHANNEL_TRADE)
	assert_eq(trades.size(), 2, "vente dans l'historique du commerce")
	assert_true(trades[1].begins_with("[color=#e8b04a]Vente") and trades[1].contains("+%d brumes"
		% (3 * Item.sell_price(view.server.data.items[resource["objet"]]))), trades[1])

	# Une arme portée ne se vend pas.
	var weapon_uid := inventory.add(view.server.data.items["marteau_enclume_rancuniere"], 1, {})
	inventory.equip(weapon_uid, "arme")
	view.refresh_state()
	var weapon := inventory.equipped_entry("arme")
	shop._selected = weapon["uid"]
	shop.refresh()
	assert_true(shop._action_button.disabled, "objet porté : bouton désactivé")

	shop.close()
	assert_false(shop.is_open())
	scene.free()


func test_recolte_et_repousse() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var map := view.current_map()
	var notices: Array[String] = []
	view.notice.connect(func(text: String) -> void: notices.append(text))
	view.server.rare_harvest_chance = 0.0  # Pas de frêne rare (1 %) qui ferait échouer le test.
	view.refresh_state()

	# Un frêne du village : le joueur marche jusqu'à lui et le coupe.
	var ash := Vector2i(-1, -1)
	for cell: Vector2i in map.resource_nodes:
		if view.server.resource_node(cell).get("objet") == "bois_de_frene":
			ash = cell
			break
	assert_true(map.is_inside(ash), "un frêne au village")
	assert_true(view._describe(ash).begins_with("Frêne"), view._describe(ash))
	view._on_click(ash)
	_run_until_idle(view)
	assert_false(view._harvest_bar.is_empty(), "barre de récolte")
	view.advance(Profession.harvest_time(1))
	_run_until_idle(view)
	assert_true(view._harvest_bar.is_empty(), "récolte finie")
	var inventory := view.server.character.inventory
	assert_true(inventory.quantity_of("bois_de_frene") > 0, "bois récolté")
	assert_true(GameMap.is_adjacent(view.server.position_of(World.PLAYER_ID), ash), "à côté de l'arbre")
	assert_true(view.server.is_depleted(ash), "arbre coupé")
	assert_true(view.server.character.job_reputation("bucheron") > 0, "réputation de bûcheron")

	# Un arbre tout en haut de la carte : un clic sur son feuillage, au-dessus de la carte, le vise.
	var top: Vector2i = map.cells().reduce(func(best: Vector2i, cell: Vector2i) -> Vector2i: return cell if IsoGrid.depth(cell) < IsoGrid.depth(best) else best)
	map.resource_nodes[top] = map.resource_nodes[ash]
	assert_eq(view._cell_at(IsoGrid.cell_to_screen(top) + Vector2(0, -40)), top, "feuillage au-dessus de la carte")
	map.resource_nodes.erase(top)

	# Déjà coupé : un message, pas de marche.
	view._on_click(ash)
	assert_false(view.is_busy(), "pas de marche vers un arbre coupé")
	assert_eq(notices.size(), 1, "message affiché")

	# Repousse au bout de deux minutes au plus.
	view.advance(121.0)
	assert_false(view.server.is_depleted(ash), "l'arbre a repoussé")
	scene.free()


func test_forge_a_l_enclume() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var forge: ForgeWindow = scene.get_node("ForgeWindow")
	var anvil: Vector2i = view.server.position_of(World.PLAYER_ID) + Vector2i(1, 0)
	view.server.map.obstacles[anvil] = "enclume"
	view.anvil_opened.emit({"type": Protocol.EVT_ANVIL, "case": anvil})
	assert_true(forge.is_open(), "la forge s'ouvre")
	var inventory := view.server.character.inventory
	inventory.add(view.server.data.items["peau_de_loup"], 1)
	inventory.add(view.server.data.items["croc_de_loup"], 2)
	inventory.add(view.server.data.items["plan_amulette_croc"], 1)
	view.refresh_state()
	forge._type = "bottes"
	forge.refresh()
	assert_eq(forge._bag.item_count, 3, "les ressources à forger et le plan, en icônes")
	assert_true(forge._forge_button.disabled, "rien sur l'enclume")
	var croc: int = range(forge._bag.item_count).filter(func(i: int) -> bool: return forge._bag.get_item_metadata(i) == "croc_de_loup")[0]
	forge._bag.size = Vector2(360, 300)
	forge._bag.force_update_list_size()
	var at := forge._bag.get_item_rect(croc).get_center()
	for button in [MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_LEFT]:
		var click := InputEventMouseButton.new()
		click.button_index = button
		click.position = at
		forge._bag.gui_input.emit(click)
	assert_eq(forge._chosen, {"croc_de_loup": 1}, "la molette n'ajoute rien, le clic gauche relâché ajoute une ressource")
	var slot := forge._slots[0]
	assert_eq(slot.get_meta("objet"), "croc_de_loup", "la première case de la recette")
	forge._drop_on_recipe(Vector2.ZERO, {"forge": "croc_de_loup"})
	assert_eq(slot.text, "×2", "ressource glissée sur la recette")
	for i in Forge.MAX_SLOTS:
		forge._chosen["autre_%d" % i] = 1
	forge._change("peau_de_loup", 1)
	assert_false(forge._chosen.has("peau_de_loup"), "8 ressources différentes au plus")
	forge._chosen = {"croc_de_loup": 2}
	forge.refresh()
	assert_true(forge._preview.text.contains("Manque : cuir"), forge._preview.text)
	assert_true(forge._preview.text.contains("caractéristique inconnue"), "jamais forgé : caractéristiques cachées")
	assert_true(forge._words[1].item_count > 1, "adjectifs proposés même pour les caractéristiques cachées")
	forge._change("peau_de_loup", 1)
	assert_false(forge._forge_button.disabled)
	assert_eq(forge._words[0].get_item_text(forge._words[0].selected), "Bottes")
	forge._words[0].select(1)
	forge._show_preview()
	assert_eq(forge._words_chosen(), ["Souliers", "givrés"], "mots proposés pour les bottes, adjectif accordé")
	inventory.add(view.server.data.items[Forge.PAPER], 1)
	view.refresh_state()
	forge._drop_on_recipe(Vector2.ZERO, {"forge": Forge.PAPER})
	assert_true(forge._paper and forge._paper_slot.icon != null, "feuille de papier dans la 9e case")
	forge._on_forge_pressed()
	_run_until_idle(view)
	assert_eq(inventory.quantity_of(Forge.PATTERN), 1, "le patron de l'objet")
	assert_false(forge._paper)
	assert_true(forge._message.text.begins_with("Forgé : Souliers"), forge._message.text)
	assert_true(forge._result.text.begins_with("Souliers givrés\nPalier 1"), "le jet obtenu à droite : " + forge._result.text)
	assert_eq(inventory.quantity_of("forge_bottes"), 1, "bottes forgées")
	assert_eq(inventory.quantity_of("croc_de_loup"), 0, "ressources consommées")
	inventory.add(view.server.data.items["croc_de_loup"], 3)
	view.refresh_state()
	forge.refresh()
	forge._bag.force_update_list_size()
	var click_on := func(objet: String, ctrl: bool) -> void:
		forge._bag.force_update_list_size()
		for i in forge._bag.item_count:
			if inventory.entries[forge._bag.get_item_metadata(i)]["objet"] == objet:
				var click := InputEventMouseButton.new()
				click.button_index = MOUSE_BUTTON_LEFT
				click.ctrl_pressed = ctrl
				click.position = forge._bag.get_item_rect(i).get_center()
				forge._bag.gui_input.emit(click)
				return
	click_on.call("croc_de_loup", true)
	assert_eq(forge._chosen, {"croc_de_loup": 3}, "Ctrl + clic : toute la quantité")
	click_on.call(Forge.PATTERN, false)
	assert_eq(forge._chosen, {"croc_de_loup": 2, "peau_de_loup": 1}, "le patron remplit la recette")
	assert_eq(forge._plan, "", "le nom reste à choisir")
	forge.close()
	scene.free()


## Onglets Essences et Infusion séparés (sur le modèle de l'atelier d'objets HTML) : fiche de l'objet et historique.
func test_onglets_essences_et_infusion() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var forge: ForgeWindow = scene.get_node("ForgeWindow")
	var anvil: Vector2i = view.server.position_of(World.PLAYER_ID) + Vector2i(1, 0)
	view.server.map.obstacles[anvil] = "enclume"
	var inventory := view.server.character.inventory
	inventory.add(view.server.data.items["croc_de_loup"], 20)
	var boots := inventory.add(view.server.data.items["forge_bottes"], 1, {"initiative": 9}, false,
		{"nom": "Souliers", "artisan": "Aventurier", "palier": 1, "bonus": {"initiative": [8, 11]}})
	view.refresh_state()
	view.anvil_opened.emit({"type": Protocol.EVT_ANVIL, "case": anvil})
	var bag_objects := func() -> Array:
		return range(forge._bag.item_count).map(func(i: int) -> String: return inventory.entries[forge._bag.get_item_metadata(i)]["objet"])
	forge._set_mode("essence")
	assert_true(forge._essence_box.visible and not forge._infusion_box.visible and not forge._card.visible)
	assert_false("forge_bottes" in bag_objects.call(), "Essences : seulement les ressources de forge")
	forge._source = "croc_de_loup"
	forge.refresh()
	assert_true(forge._essence_text.text.contains("Essence obtenue"), forge._essence_text.text)
	forge._send_infusion(false)
	_run_until_idle(view)
	assert_eq(inventory.quantity_of(Infusion.TEMPLATE), 1, "essence créée")
	forge._set_mode("infusion")
	assert_eq(bag_objects.call().filter(func(id: String) -> bool: return id == "croc_de_loup"), [], "Infusion : essences et équipements")
	forge._essence = inventory.entries.keys().filter(func(uid: String) -> bool: return inventory.entries[uid]["objet"] == Infusion.TEMPLATE)[0]
	forge._target = boots
	forge.refresh()
	assert_true(forge._card.text.contains("+9 Initiative (8 à 11)") and forge._card.text.contains("Exo : 0 / 200"), forge._card.text)
	forge._send_infusion(true)
	_run_until_idle(view)
	assert_eq(forge._journal.size(), 1, "l'essai dans l'historique")
	assert_true(forge._card.text.contains("(exo)") == view.server.character.inventory.entries[boots].has("exo"), forge._card.text)
	forge.close()
	scene.free()


func test_maison_lit_et_coffre() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var chest_window: ChestWindow = scene.get_node("ChestWindow")
	var village := view.current_map()
	assert_eq(village.doors.size(), 1, "la porte de la maison")
	var door: Vector2i = village.doors.keys()[0]
	assert_true(view._describe(door).begins_with("Porte"), view._describe(door))

	view._on_click(door)
	_run_until_idle(view)
	assert_eq(view.server.map.id, "maison_joueur", "dans la maison")
	assert_eq(view.current_map().id, "maison_joueur")
	var house := view.current_map()
	var bed := Vector2i(-99, -99)
	var chest := Vector2i(-99, -99)
	for cell: Vector2i in house.obstacles:
		if house.obstacles[cell] == "lit":
			bed = cell
		elif house.obstacles[cell] == "coffre":
			chest = cell

	# Le lit rend tous les PV.
	var character := view.server.character
	character.hp_lost = 30
	view.refresh_state()
	view._on_click(bed)
	_run_until_idle(view)
	assert_eq(character.hp_lost, 0, "PV au maximum après une nuit")

	# Le coffre : déposer puis reprendre une pile de ressources.
	character.inventory.add(view.server.data.items["peau_de_loup"], 3)
	view.refresh_state()
	view._on_click(chest)
	_run_until_idle(view)
	assert_true(chest_window.is_open(), "coffre ouvert")
	chest_window._select("peau_de_loup", false)
	assert_eq(int(chest_window._quantity.value), 3, "toute la pile par défaut")
	chest_window._on_deposit_pressed()
	assert_eq(character.chest.quantity_of("peau_de_loup"), 3, "rangé dans le coffre")
	assert_eq(character.inventory.quantity_of("peau_de_loup"), 0)
	assert_eq(chest_window._chest_list.item_count, 1, "le coffre affiche la pile")
	chest_window._select("peau_de_loup", true)
	chest_window._quantity.value = 1
	chest_window._on_withdraw_pressed()
	assert_eq(character.inventory.quantity_of("peau_de_loup"), 1, "une peau reprise")
	chest_window.close()

	# Ressortir.
	view._on_click(house.door_to(village.id))
	_run_until_idle(view)
	assert_eq(view.server.map.id, village.id, "de retour au village")
	assert_eq(view.server.position_of(World.PLAYER_ID), door, "devant la porte")
	scene.free()


func test_reapparition_des_monstres_et_fenetre_des_metiers() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var world := view.server

	# Un groupe vaincu (simulé) revient tout seul sur la carte affichée.
	var group: Dictionary = world.groups()[0]
	world._schedule_respawn(world.map.id, group)
	view.refresh_state()
	world._groups.erase(group["id"])
	view.refresh_state()
	world._positions.erase(group["id"])
	view.refresh_state()
	view._load_exploration_actors()
	assert_false(view._actors.has(group["id"]), "groupe vaincu")
	view.advance(200.0)
	assert_true(view._actors.has(group["id"]), "le groupe est réapparu à l'écran")
	assert_eq(world.groups().size(), 3)

	# Fenêtre des métiers : un onglet par métier.
	var jobs: JobsWindow = scene.get_node("JobsWindow")
	jobs.toggle()
	assert_true(jobs.is_open())
	assert_eq(jobs._tabs.tab_count, world.data.jobs.size(), "un onglet par métier")
	jobs.select_job("forgeron")
	assert_eq(jobs.current_job(), "forgeron")
	assert_eq(jobs._title.text, "Forgeron")
	assert_eq(jobs._list.item_count, 1, "ce que le forgeron sait lire des ressources")
	jobs.select_job("bucheron")
	assert_eq(jobs._list.item_count, world.data.jobs["bucheron"]["ressources"].size(), "toutes les ressources")
	assert_true(jobs._skills.get_child(-1).get_child(0).text.begins_with("Célérité, rang 0"), "compétences de récolte")
	jobs.toggle()
	scene.free()


func test_pierre_de_passage() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	var travel: TravelWindow = scene.get_node("TravelWindow")
	view.server.all_passages_known = false
	view.refresh_state()
	var stone := view.current_map().travel_stone()
	assert_ne(stone, Vector2i(-1, -1), "une Pierre de Passage à Brumerive")
	assert_true(view._describe(stone).begins_with("Pierre de Passage"), view._describe(stone))

	view._on_click(stone)
	_run_until_idle(view)
	assert_true(travel.is_open(), "la liste des destinations s'ouvre")
	var buttons := travel.destination_buttons()
	assert_eq(buttons.size(), view.server.data.passages.size())
	for button in buttons:
		var unknown := button.text.contains("pas encore découverte")
		assert_true(button.disabled == (button.text.contains("vous êtes ici") or unknown), button.text)
		if button.text.begins_with("Crasse-Roc"):
			assert_true(unknown, "Crasse-Roc pas encore découverte")
			assert_eq(TravelWindow.price_text(button), "10 brumes")
		if button.text.begins_with("Trône de Cendre"):
			assert_false(button.disabled, "la carte d'élite est toujours connue")
			assert_eq(TravelWindow.price_text(button), "gratuit")
	assert_eq(travel._respawn.text, "Point de résurrection : Brumerive")

	# Une fois Crasse-Roc découverte, le voyage coûte 10 brumes.
	view.server.character.discover_passage("crasse_roc")
	view.refresh_state()
	view._on_click(stone)
	_run_until_idle(view)
	var target: Button = null
	for button in travel.destination_buttons():
		if button.text.begins_with("Crasse-Roc"):
			target = button
	assert_true(target != null and not target.disabled, "Crasse-Roc parmi les destinations")
	var ecus := view.server.character.inventory.ecus
	target.pressed.emit()
	_run_until_idle(view)
	assert_false(travel.is_open())
	assert_eq(view.server.map.id, "crasse_roc_0_0", "téléporté à Crasse-Roc")
	assert_eq(view.current_map().id, "crasse_roc_0_0")
	assert_eq(view.server.character.inventory.ecus, ecus - 10, "voyage payé")
	assert_eq(hud._message_label.text, "Voyage payé : 10 brumes.")
	assert_eq(Art.palette, "crasse_roc", "couleurs de la zone gobeline")
	assert_eq(view.server.visited_maps(), ["brumerive_0_0", "crasse_roc_0_0"] as Array[String])
	assert_eq(view.server.character.respawn_passage, "brumerive", "arriver par un voyage ne change rien")

	# Toucher la pierre de Crasse-Roc en fait le point de résurrection.
	view._on_click(view.current_map().travel_stone())
	_run_until_idle(view)
	assert_eq(view.server.character.respawn_passage, "crasse_roc")
	assert_eq(hud._message_label.text, "Nouveau point de résurrection : Crasse-Roc.")
	assert_eq(SaveGame.read()["personnage"]["point_de_resurrection"], "crasse_roc", "sauvegardé aussitôt")
	travel.close()

	# Plus assez de brumes : le voyage est refusé, avec un message.
	view.server.character.inventory.ecus = 3
	view.refresh_state()
	view.server.character.discover_passage("sylvebrume")
	view.refresh_state()
	view.send_command({"type": Protocol.CMD_TRAVEL, "entite": World.PLAYER_ID, "case": view.current_map().travel_stone(),
		"destination": "sylvebrume"})
	_run_until_idle(view)
	assert_eq(view.server.map.id, "crasse_roc_0_0")
	assert_eq(hud._message_label.text, "Pas assez de brumes pour ce voyage.")
	scene.free()


func test_decouverte_d_une_pierre_de_passage() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	# Un humain qui commence (exceptionnellement) à Crasse-Roc : la pierre n'y est pas encore connue.
	Session.start_map = "crasse_roc_0_0"
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	Session.start_map = ""
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	var travel: TravelWindow = scene.get_node("TravelWindow")
	view.server.all_passages_known = false
	view.refresh_state()
	assert_false(view.server.is_passage_known("crasse_roc"))
	view._on_click(view.current_map().travel_stone())
	_run_until_idle(view)
	assert_true(view.server.is_passage_known("crasse_roc"), "découverte en la touchant")
	assert_eq(hud._message_label.text, "Pierre de Passage découverte : Crasse-Roc ! C'est votre nouveau point de résurrection.")
	# Sauvegardé aussitôt : rien n'est perdu si le joueur ferme le jeu juste après.
	var hero: Dictionary = SaveGame.read()["personnage"]
	assert_true("crasse_roc" in hero["pierres_connues"], str(hero["pierres_connues"]))
	assert_eq(hero["point_de_resurrection"], "crasse_roc")
	assert_eq(travel._respawn.text, "Point de résurrection : Crasse-Roc")
	view.send_command({"type": Protocol.CMD_TRAVEL, "entite": World.PLAYER_ID, "case": view.current_map().travel_stone(),
		"destination": "sylvebrume"})
	_run_until_idle(view)
	assert_eq(view.server.map.id, "crasse_roc_0_0", "Sylvebrume n'est pas encore découverte")
	assert_eq(hud._message_label.text, "Pierre de Passage pas encore découverte : allez-y à pied et touchez-la.")
	scene.free()


func test_chaque_race_part_de_sa_zone() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	for pair in [["gobelin", "crasse_roc_0_0"], ["elfe", "sylvebrume_0_0"], ["humain", "brumerive_0_0"]]:
		Session.continue_game = false
		Session.new_character = Character.create("Essai", pair[0], "guerrier")
		var scene: Node = load("res://client/world/world.tscn").instantiate()
		tree.root.add_child(scene)
		var view: MapView = scene.get_node("MapView")
		assert_eq(view.server.map.id, pair[1], "départ des %ss" % pair[0])
		scene.free()
	Session.new_character = null


func test_barre_d_action_et_fenetre_des_sorts() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	var spells: SpellsWindow = scene.get_node("SpellsWindow")
	var world := view.server

	# En exploration aussi, la barre montre les PV (cœur), PA (étoile), PM (case) ; à la place des
	# sorts, une barre d'objets (vide tant qu'il n'y a pas de consommables).
	hud._refresh_exploration()
	var sheet := world.character.sheet(world.data)
	assert_eq(hud._hp_gauge.value, int(sheet["pv"]))
	assert_eq(hud._hp_gauge.maximum, int(sheet["pv_max"]))
	assert_eq(hud._pa_gauge.value, int(sheet["pa"]))
	assert_eq(hud._pm_gauge.value, int(sheet["pm"]))
	assert_true(hud._items_box.visible and not hud._spells_box.visible, "barre d'objets hors combat")
	assert_eq(hud._items_box.get_child_count(), CombatHud.ITEM_SLOTS)
	assert_false(hud._orbs.visible, "pas d'orbes pour le Guerrier")
	assert_eq(hud._menu_buttons.size(), 6, "personnage, inventaire, sorts, métiers, carte du monde, quêtes")

	# La fenêtre des sorts montre la fiche d'un sort.
	var first: String = world.data.voies[world.character.voie_id]["sorts"][0]
	spells.show_spell(first)
	assert_true(spells.is_open(), "fenêtre des sorts ouverte")
	assert_eq(spells._selected, first)
	assert_eq(spells._tabs.tab_count, 2, "Voie, race (pas d'arme portée)")
	assert_eq(spells._title.text, world.data.spells[first].display_name)
	var preview := SpellsWindow.rank_preview(world.data.spells[first], 0)
	assert_eq(preview.size(), Spell.MASTERY_MAX_RANK, "aperçu des 5 rangs au-dessus du rang 0")
	assert_true(preview[0].begins_with("Rang 1 : ") and preview[0] != "Rang 1 : aucun changement", "le rang 1 change des valeurs : %s" % preview[0])
	assert_true(spells._details.text.contains(preview[-1]), "aperçu des rangs dans la fiche du sort")
	var voie: Dictionary = world.data.voies[world.character.voie_id]
	assert_eq(spells._list.item_count, SpellsWindow.CLASS_SPELL_SLOTS, "20 cases pour la Voie")
	assert_true(spells._list.get_item_text(voie["sorts"].size() - 1).begins_with(world.data.spells[voie["sorts"][-1]].display_name), "les 20 sorts de la Voie, sans case vide")

	# Onglet de la race, puis fermeture par le bouton de menu de la barre.
	spells._tabs.current_tab = 1
	assert_eq(spells._list.item_count, 4, "le sort racial et les 3 passifs de race")
	assert_eq(spells._selected, world.data.races[world.character.race_id]["sort"])
	hud.menu_pressed.emit("sorts")
	assert_false(spells.is_open())
	hud.menu_pressed.emit("metiers")
	assert_true((scene.get_node("JobsWindow") as JobsWindow).is_open(), "le bouton métiers ouvre la fenêtre")

	# En combat, les sorts reviennent, avec leurs icônes.
	view._on_click(world.groups()[0]["case"])
	_run_until_idle(view)
	assert_true(hud._spells_box.visible and not hud._items_box.visible, "barre de sorts en combat")
	assert_eq(hud._spell_buttons.size(), 21, "sorts du personnage dans la barre")
	for spell_id: String in hud._spell_buttons:
		var slot: CombatHud.SpellSlot = hud._spell_buttons[spell_id]
		assert_true(slot.icon != null, "icône du sort %s" % spell_id)
		assert_true(slot.icon != Art.texture("sort_inconnu"), "icône dessinée pour %s" % spell_id)
	scene.free()


func test_tous_les_membres_d_un_groupe_sont_affiches() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	for group: Dictionary in view.server.groups():
		var actor: Dictionary = view._actors[group["id"]]
		assert_eq(str(actor["members"]), str(group["monstres"]), "chaque membre du groupe est dessiné")
		assert_true(actor["members"].size() <= GameMap.MAX_GROUP_SIZE)
	for group: Dictionary in view.server.groups():
		assert_eq(view._actors[group["id"]]["name"], MapView.group_label(group["monstres"], view.server.data), "nommé au survol")
	assert_true(view._actors["groupe_2"]["name"].begins_with("Groupe : "), "grand groupe de la carte (5 à 6 monstres)")
	assert_eq(view._actors["groupe_1"]["name"], "Loup des collines")
	var data := view.server.data
	assert_eq(MapView.group_label(["gobelin_frondeur", "loup_des_collines"], data), "Groupe : Gobelin frondeur, Loup des collines",
		"groupe mixte")
	assert_eq(MapView.group_label(["loup_des_collines", "gobelin_frondeur", "loup_des_collines"], data),
		"Groupe : 2 × Loup des collines, Gobelin frondeur")

	# En haut de la bande gauche, seulement le nom de la carte ; ce qu'on survole va dans une bulle.
	var info: Label = scene.get_node("CombatHud").map_title
	assert_eq(info.text, view.current_map().display_name.get_slice(" — ", 1), "le nom de la carte (la zone est sur la minicarte), rien d'autre")
	view._set_hovered(view.server.groups()[0]["case"])
	assert_eq(info.text, view.current_map().display_name.get_slice(" — ", 1))
	assert_true(scene._hover_bubble.visible, "bulle au survol d'un groupe")
	var hovered: Dictionary = view.server.groups()[0]
	var expected: PackedStringArray = []
	for i in hovered["monstres"].size():
		var monster_id: String = hovered["monstres"][i]
		expected.append("P%d %s" % [view.server.data.monster_tier(monster_id), view.server.data.monsters[monster_id]["nom"]])
	expected.append(MapView.threat_line(hovered["monstres"].map(view.server.data.monster_tier), view.world.character))
	assert_eq(scene._hover_label.text, "\n".join(expected), "un monstre par ligne, palier devant, puis la menace")
	view._set_hovered(view.current_map().spawn)
	assert_false(scene._hover_bubble.visible, "pas de bulle sur une case vide")

	# Les groupes se promènent : la carte les fait marcher jusqu'à leur nouvelle case.
	var walked := false
	for i in 60:
		view.advance(1.0)
		if not view._group_walks.is_empty():
			walked = true
			break
	assert_true(walked, "un groupe s'est mis en marche")
	var walker: String = view._group_walks.keys()[0]
	for i in 20:
		view.advance(0.2)
	assert_false(view._group_walks.has(walker), "promenade terminée")
	assert_eq(Vector2i(view._actors[walker]["pos"].round()), view.server.position_of(walker), "arrivé là où le monde l'a mis")
	scene.free()


func test_sac_surcharge_pas_de_combat() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var inventory := view.server.character.inventory
	inventory.capacity = inventory.entries.size() - 1  # Le sac déborde d'un objet.
	view.refresh_state()
	var messages: Array[String] = []
	view.notice.connect(func(text: String) -> void: messages.append(text))
	var start := view.server.position_of(World.PLAYER_ID)
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	assert_eq(view.mode, MapView.Mode.EXPLORATION, "pas de combat")
	assert_eq(view.server.position_of(World.PLAYER_ID), start, "le personnage ne part même pas")
	assert_eq(messages, [CombatHud.OVERLOAD_TEXT] as Array[String], "on lui dit de faire de la place")
	var window: InventoryWindow = scene.get_node("InventoryWindow")
	window.toggle()
	assert_true(window._overload.visible, "l'inventaire le signale aussi")
	scene.free()


func test_couronne_d_anciennete_d_une_elite() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var world := view.server
	world.map_ids = [world.map.id]
	view.refresh_state()
	var events: Array[Dictionary] = []
	assert_true(world.spawn_elite("loup_alpha", events), "le Loup alpha apparaît à Brumerive")
	for event in events:
		view._apply_world_change(event)
	var where := world.elite_location("loup_alpha")
	var cell: Vector2i = world.group(where["groupe"])["case"]
	assert_true(view._actors[where["groupe"]]["members"].has("loup_alpha"), "dessiné sur la carte")
	world.clock += 7 * World.ELITE_RANK_SECONDS + 1.0
	view.refresh_state()
	view._set_hovered(cell)
	var crown: EliteCrown = scene._hover_crown
	assert_eq(crown.rank, 7)
	assert_eq(crown.diamonds(), 5, "5 losanges")
	assert_eq(crown.triangles(), 2, "puis des triangles au-dessus")
	assert_true(scene._hover_label.text.contains("Loup alpha (élite)"), scene._hover_label.text)
	assert_true(scene._hover_label.text.contains("Butin : +70 %"), scene._hover_label.text)
	view._set_hovered(view.current_map().spawn)
	assert_false(scene._hover_bubble.visible)
	scene.free()


func test_paliers_dans_la_bulle_et_en_combat() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	Session.continue_game = false
	Session.new_character = Character.create("Essai", "gobelin", "guerrier")
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	assert_eq(view.server.map.id, "crasse_roc_0_0")
	# Les rats du groupe moyen (3 à 4), de palier 1.
	var group: Dictionary = view.server.group("groupe_1")
	assert_true(group["monstres"].size() >= 3 and group["monstres"].all(func(m: String) -> bool: return m == "rat_des_galeries"))
	view._set_hovered(group["case"])
	assert_true(scene._hover_label.text.begins_with("P1 Rat des galeries\n".repeat(group["monstres"].size()) + "Menace : "),
		"le palier de chaque monstre")
	# En combat : le palier, affiché dans le cadre du combattant survolé.
	view._on_click(group["case"])
	_run_until_idle(view)
	view.request_start_fight()
	_run_until_idle(view)
	var strongest: Fighter = null
	for fighter in view.server.combat.fighters:
		if fighter.kind == "rat_des_galeries":
			strongest = fighter
	assert_true(strongest != null, "un rat en combat")
	if strongest == null:
		scene.free()
		return
	view._set_hovered(view.player_fighter().cell)
	view._set_hovered(strongest.cell)
	assert_eq(hud._target_level.text, "Palier 1")
	assert_eq(strongest.max_hp, int(view.server.data.monsters["rat_des_galeries"]["caracteristiques"]["pv"]), "PV fixes")
	# Changement de phase : message de combat et texte flottant, qui reste plus longtemps qu'un autre
	# (« -5 », ajouté en même temps) pour être lu.
	view._add_floating("-5", Color(1, 0.35, 0.3), Vector2(strongest.cell))
	view._queue.append({"type": Protocol.EVT_PHASE, "entite": strongest.id, "message": "Le rat se fâche !"})
	view._playing = true
	view._play_next()
	assert_eq(hud._message_label.text, "Le rat se fâche !", "message de combat")
	assert_true("Le rat se fâche !" in _floating_texts(view), "texte flottant au-dessus du monstre")
	view.advance(1.5)
	assert_eq(str(_floating_texts(view)), str(["Le rat se fâche !"]), "encore là quand les autres ont disparu")
	view.advance(1.5)
	assert_true(_floating_texts(view).is_empty(), "puis il disparaît aussi")
	scene.free()


## Cases de la grille de la carte du monde affichée, par id de carte.
func _world_map_cases(window: WorldMapWindow) -> Dictionary:
	var cases := {}
	for case: Dictionary in window.shown_layout()["cases"]:
		cases[case["id"]] = case
	return cases


func test_carte_du_monde_et_minicarte() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	var minimap: Minimap = scene.get_node("Minimap")
	var world_map: WorldMapWindow = scene.get_node("WorldMapWindow")
	var travel: TravelWindow = scene.get_node("TravelWindow")

	# Minicarte en haut de la bande gauche : jamais sur la zone de jeu ; seul son cadre attrape la
	# souris.
	assert_true(minimap.is_shown(), "minicarte affichée en exploration")
	_sort_layout(hud.bands()[0])
	minimap._place()
	var frame := minimap._frame.get_global_rect()
	var band := hud.bands()[0].get_global_rect()
	var slot := hud.minimap_slot.get_global_rect()
	assert_true(band.encloses(frame), "dans la bande gauche : %s dans %s" % [frame, band])
	assert_eq(frame.position, slot.position, "sur son emplacement")
	assert_eq(frame.size.x, slot.size.x)
	assert_true(minimap.get_index() > hud.get_index(), "dessinée par-dessus la bande")
	for node in minimap._frame.find_children("*", "Control", true, false):
		if node != minimap._grid:
			assert_eq((node as Control).mouse_filter, Control.MOUSE_FILTER_IGNORE, "%s laisse passer la souris" % node.name)
	assert_eq(minimap._grid.mouse_filter, Control.MOUSE_FILTER_PASS, "bulle de survol, clic au cadre")
	assert_eq(minimap._coordinates.text, "0, 0", "coordonnées de la carte")
	assert_eq(minimap._zone_name.text, "Brumerive")
	# Version réduite de la carte du monde : 5 × 5 cartes, la carte actuelle au milieu.
	var near := minimap.shown_layout()
	assert_eq([near["colonnes"], near["lignes"]], [5, 5])
	var near_cases := {}
	for case: Dictionary in near["cases"]:
		near_cases[case["id"]] = case
	assert_eq(near_cases["brumerive_0_0"]["case"], Vector2i(2, 2), "la place du village au milieu")
	assert_true(near_cases["brumerive_0_0"]["actuelle"])
	assert_eq(near_cases["brumerive_1_0"]["case"], Vector2i(3, 2), "les champs à droite")
	assert_eq(near_cases["brumerive_1_0"]["nom"], "Champs de l'est", "pas encore visités, mais montrés")
	assert_eq(minimap._grid.case_tooltip(near_cases["brumerive_0_0"]).get_slice("\n", 0), "Brumerive — Place du village  [0, 0]")

	# Touche M : la carte du monde s'ouvre sur la zone actuelle ; M la referme.
	var key := InputEventKey.new()
	key.keycode = KEY_M
	key.pressed = true
	world_map._unhandled_key_input(key)
	assert_true(world_map.is_open(), "M ouvre la carte du monde")
	assert_eq(world_map.current_zone(), "brumerive")
	# Tout le monde est montré dès le début (comme Dofus), sur un seul panneau : toutes les zones à leur
	# place, un bouton par zone pour y aller, la zone de départ en premier.
	var zone_count := WorldMapLayout.visited_zones(WorldMapWindow.shown_maps(view.world)).size()
	assert_true(zone_count >= 5, "Brumerive, Crasse-Roc, Sylvebrume, Hautepierre et le Trône de Cendre")
	assert_eq(world_map._zone_tabs.tab_count, zone_count, "un onglet par zone du jeu")
	assert_eq(world_map._zone_tabs.get_tab_title(0), "Brumerive", "le nom de sa Pierre de Passage")
	assert_eq(world_map._zone_ids[world_map._zone_tabs.current_tab], "brumerive", "la zone actuelle")
	var cases := _world_map_cases(world_map)
	assert_eq(world_map.shown_layout()["zones"].size(), zone_count, "toutes les zones ensemble")
	assert_true(cases["brumerive_0_0"]["actuelle"])
	assert_eq(cases["brumerive_0_0"]["pierre"], WorldMapLayout.STONE_KNOWN, "pierre de la zone de départ")
	assert_eq(cases["brumerive_1_0"]["nom"], "Champs de l'est", "pas encore visités, mais nommés")
	assert_eq(cases["hautepierre_0_2"]["case"] - cases["brumerive_3_1"]["case"], Vector2i(1, 0),
		"Hautepierre à l'est du gué, par la Route de l'Ouest")
	var brumerive_count := cases.values().filter(func(c: Dictionary) -> bool: return c["zone"] == "brumerive").size()
	assert_eq(world_map._zone_info.text, "1 / %d carte visitée" % brumerive_count)
	# Les cases ont toujours la forme d'une carte, à tous les zooms (Hautepierre n'est plus écrasée).
	for level in WorldMapWindow.ZOOM_WIDTHS.size():
		Options.world_map_zoom = level
		var cell := WorldMapWindow.zoom_cell()
		assert_almost_eq(cell.x / cell.y, WorldMapWindow.MAP_RATIO, 0.001, "zoom %d : %s" % [level, cell])
	Options.world_map_zoom = WorldMapWindow.DEFAULT_ZOOM
	assert_eq(world_map._grid.cell_size(), WorldMapWindow.zoom_cell())
	# Molette : zoom, puis dézoom ; la case sous la souris y reste.
	world_map._grid.size = Vector2(780, 330)  # Sans affichage, la mise en page n'a pas encore eu lieu.
	world_map.center_on("brumerive_0_0")
	var spot := world_map._grid.cell_rect(cases["brumerive_0_0"]["case"]).get_center()
	assert_true(Rect2(Vector2.ZERO, world_map._grid.size).has_point(spot), "ouverte sur la carte actuelle")
	var wheel := InputEventMouseButton.new()
	wheel.button_index = MOUSE_BUTTON_WHEEL_UP
	wheel.pressed = true
	wheel.position = spot
	world_map._grid.gui_input.emit(wheel)
	assert_eq(Options.world_map_zoom, WorldMapWindow.DEFAULT_ZOOM + 1, "molette vers le haut : plus gros")
	assert_eq(world_map._grid.case_at(spot).get("id", ""), "brumerive_0_0", "toujours sous la souris")
	wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
	world_map._grid.gui_input.emit(wheel)
	world_map._grid.gui_input.emit(wheel)
	assert_eq(Options.world_map_zoom, WorldMapWindow.DEFAULT_ZOOM - 1)
	Options.world_map_zoom = WorldMapWindow.DEFAULT_ZOOM
	world_map.refresh()
	# Glisser : la vue suit la souris.
	var before := world_map._grid.cell_rect(Vector2i.ZERO).position
	var press := InputEventMouseButton.new()
	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = Vector2(400, 150)
	world_map._grid.gui_input.emit(press)
	world_map.drag_to(Vector2(340, 130))
	assert_eq(world_map._grid.cell_rect(Vector2i.ZERO).position, before + Vector2(-60, -20), "glissé")
	# Survol d'une carte : toute sa zone est entourée, et nommée en haut.
	world_map.hover(world_map._grid.cell_rect(_world_map_cases(world_map)["sylvebrume_1_1"]["case"]).get_center())
	assert_eq(world_map._grid.hover_zone, "sylvebrume")
	assert_eq(world_map._zone_title.text, "Sylvebrume")
	world_map.hover(Vector2(-1e6, -1e6))
	assert_eq(world_map._grid.hover_zone, "", "hors des cartes : plus de contour")
	world_map.select_zone("hautepierre")
	assert_eq(world_map._zone_title.text, "Hautepierre")
	var middle := world_map._grid.cell_rect(_world_map_cases(world_map)["hautepierre_2_2"]["case"]).get_center()
	assert_true(middle.distance_to(world_map._grid.size / 2.0) < 2.0, "son bouton amène la vue sur la zone")
	world_map._unhandled_key_input(key)
	assert_false(world_map.is_open(), "M referme")

	# Bouton du bandeau, puis clic sur la minicarte.
	hud._menu_buttons["carte"].pressed.emit()
	assert_true(world_map.is_open(), "bouton « Carte du monde » du bandeau")
	world_map.close()
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	minimap._frame.gui_input.emit(click)
	var release := click.duplicate()
	release.pressed = false
	minimap._frame.gui_input.emit(release)
	assert_true(world_map.is_open(), "clic sur la minicarte")
	world_map.close()

	# Échap ferme d'abord la carte du monde, au-dessus de la fenêtre de voyage, puis celle-ci.
	view._on_click(view.current_map().travel_stone())
	_run_until_idle(view)
	assert_true(travel.is_open(), "fenêtre de voyage ouverte")
	world_map.open()
	var cancel := InputEventAction.new()
	cancel.action = "ui_cancel"
	cancel.pressed = true
	scene._unhandled_input(cancel)
	assert_false(world_map.is_open(), "Échap ferme la carte du monde")
	assert_true(travel.is_open(), "la fenêtre de voyage reste")
	scene._unhandled_input(cancel)
	assert_false(travel.is_open(), "puis la fenêtre de voyage")

	# Sortie à l'est : la minicarte suit, la carte du monde dévoile les champs.
	var map := view.current_map()
	var exit_cell := Vector2i(-1, -1)
	for cell: Vector2i in map.cells():
		if map.is_walkable(cell) and "droite" in map.exit_directions(cell):
			exit_cell = cell
			break
	view._on_click(exit_cell)
	_run_until_idle(view)
	assert_eq(view.server.map.id, "brumerive_1_0")
	assert_eq(minimap.center_map(), "brumerive_1_0", "la minicarte se recentre sur la nouvelle carte")
	assert_eq(minimap._coordinates.text, "1, 0")
	near_cases = {}
	for case: Dictionary in minimap.shown_layout()["cases"]:
		near_cases[case["id"]] = case
	assert_eq(near_cases["brumerive_1_0"]["case"], Vector2i(2, 2))
	assert_true(near_cases["brumerive_0_0"]["visitee"] and not near_cases["brumerive_0_0"]["actuelle"])
	assert_eq(near_cases["brumerive_0_0"]["case"], Vector2i(1, 2), "la place, maintenant à gauche")
	assert_eq(minimap._frame.get_global_rect().size.y, frame.size.y, "à sa taille d'avant")
	world_map.open()
	cases = _world_map_cases(world_map)
	assert_true(cases["brumerive_1_0"]["actuelle"] and cases["brumerive_1_0"]["visitee"])
	assert_eq(cases["brumerive_1_0"]["nom"], "Champs de l'est")
	assert_false(cases["brumerive_0_0"]["actuelle"])
	world_map.close()

	# Déjà passé par Crasse-Roc (simulé) : un second onglet ; on ouvre toujours sur la zone actuelle.
	view.server.character.visit_map("crasse_roc_0_0")
	view.refresh_state()
	world_map.open()
	assert_eq(world_map._zone_tabs.tab_count, zone_count, "toujours un onglet par zone")
	assert_eq(world_map._zone_ids[1], "crasse_roc", "les zones visitées d'abord")
	assert_eq(world_map.current_zone(), "brumerive", "toujours dans les champs de l'est")
	world_map.select_zone("crasse_roc")
	assert_eq(world_map._zone_title.text, "Crasse-Roc")
	for case: Dictionary in world_map.shown_layout()["cases"]:
		assert_ne(case["nom"], WorldMapLayout.UNKNOWN_NAME, "aucune carte cachée : %s" % case["id"])
	world_map.close()

	# En combat : la minicarte reste dans sa bande, mais ni elle ni M n'ouvrent la carte du monde.
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	assert_eq(view.mode, MapView.Mode.COMBAT)
	assert_true(minimap.is_shown(), "minicarte toujours là en combat")
	minimap._frame.gui_input.emit(click)
	assert_false(world_map.is_open(), "son clic n'ouvre rien en combat")
	world_map.open()
	assert_false(world_map.is_open(), "pas de carte du monde en combat")
	scene.free()


func test_minicarte_dans_une_maison_et_au_trone_de_cendre() -> void:
	# Dans la maison : la minicarte montre la carte devant sa porte.
	var tree := Engine.get_main_loop() as SceneTree
	Session.start_map = "maison_joueur"
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var minimap: Minimap = scene.get_node("Minimap")
	assert_eq(view.server.map.id, "maison_joueur")
	assert_eq(minimap.center_map(), "brumerive_0_0", "la place du village, devant la porte")
	assert_true(minimap._grid.indoors)
	var center: Dictionary = minimap.shown_layout()["cases"].filter(func(c: Dictionary) -> bool: return c["actuelle"])[0]
	assert_eq(center["case"], Vector2i(2, 2))
	assert_true(minimap._grid.case_tooltip(center).ends_with("Vous êtes dans une maison de cette carte."))
	scene.free()
	# Trône de Cendre : une carte isolée, au milieu de la minicarte.
	Session.start_map = "cendre_0_0"
	scene = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	Session.start_map = ""
	minimap = scene.get_node("Minimap")
	assert_eq(minimap.center_map(), "cendre_0_0")
	assert_eq(minimap._zone_name.text, "Trône de Cendre")
	assert_eq(minimap.shown_layout()["cases"].size(), 3, "seule de sa zone : les cartes des autres zones posées à moins de deux cases")
	scene.free()
	# Couleurs de base pour les tests suivants.
	Art.palette = ""


## Zone fictive « grande » de `columns` × `rows` cartes, toutes visitées et reliées en ligne
## (id de carte → { nom, sorties }, comme `WorldMapWindow.map_infos`).
func _big_zone(columns: int, rows: int) -> Dictionary:
	var maps := {}
	for y in rows:
		for x in columns:
			var exits: Array = []
			for offset: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				var other := Vector2i(x, y) + offset
				if other.x >= 0 and other.x < columns and other.y >= 0 and other.y < rows:
					exits.append("grande_%d_%d" % [other.x, other.y])
			maps["grande_%d_%d" % [x, y]] = {"nom": "Grande — Clairière des Ronces %d" % (y * columns + x), "sorties": exits}
	return maps


func test_carte_du_monde_grandes_zones() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	# L'écran du jeu (1280 × 720), pas celui des tests sans affichage.
	var screen_size := tree.root.size
	tree.root.size = Vector2i(1280, 720)
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var world_map: WorldMapWindow = scene.get_node("WorldMapWindow")
	world_map.open()
	# Mise en page tout de suite (Godot la fait aux images suivantes) : la grille prend sa vraie taille
	# dans la fenêtre. Deux passes : la légende, coupée en lignes, ne connaît sa hauteur qu'une fois sa
	# largeur donnée ; à chaque passe, le panneau est replacé d'après ses ancres (en touchant un bord),
	# puis les conteneurs rangent leurs enfants.
	var panel := world_map._panel
	for i in 2:
		for control in panel.find_children("*", "Control", true, false):
			(control as Control).update_minimum_size()
		panel.offset_bottom -= 1.0
		panel.offset_bottom += 1.0
		panel.notification(Container.NOTIFICATION_SORT_CHILDREN)
		for container in panel.find_children("*", "Container", true, false):
			container.notification(Container.NOTIFICATION_SORT_CHILDREN)
	var grid := world_map._grid
	assert_eq(panel.get_global_rect().size, UiTheme.WINDOW_SIZE, "grande taille fixe commune")
	assert_true(grid.size.x >= 1000.0 and grid.size.y >= 380.0 and grid.size.y <= 460.0,
		"taille réelle de la grille : %s" % grid.size)
	var area := Rect2(Vector2.ZERO, grid.size)
	assert_true(grid.clip_contents, "rien n'est dessiné hors de la grille")
	assert_true(grid.font_size() >= 12, "noms lisibles au zoom de départ : %d" % grid.font_size())
	# Zones très hautes, très larges, ou les deux : les cases gardent la forme d'une carte (rien n'est
	# écrasé pour tout faire tenir) ; on fait glisser la vue pour voir chaque coin.
	for dims: Vector2i in [Vector2i(1, 12), Vector2i(15, 1), Vector2i(17, 3), Vector2i(6, 14)]:
		var maps := _big_zone(dims.x, dims.y)
		var layout := WorldMapLayout.zone_layout("grande", maps, maps.keys(), "grande_0_0")
		assert_eq([layout["colonnes"], layout["lignes"]], [dims.x, dims.y])
		grid.layout = layout
		assert_eq(grid.cell_size(), WorldMapWindow.zoom_cell(), "%s : cases à la taille du zoom" % dims)
		var rects: Array[Rect2] = []
		var apart := true
		for case: Dictionary in layout["cases"]:
			var rect := grid.cell_rect(case["case"])
			for other in rects:
				apart = apart and not other.intersects(rect)
			rects.append(rect)
		assert_true(apart, "%s : aucune case n'en chevauche une autre" % dims)
		assert_true(grid.cell_gap().x > 0.0 and grid.cell_gap().y > 0.0, "%s : un écart entre les cases" % dims)
		for corner: Vector2i in [Vector2i.ZERO, Vector2i(dims.x - 1, dims.y - 1)]:
			grid.pan_to(grid.cell_rect(corner).get_center() - grid.cell_rect(Vector2i.ZERO).position)
			assert_true(area.encloses(grid.cell_rect(corner)), "%s : coin %s visible après glissement" % [dims, corner])
			assert_eq(grid.case_at(grid.cell_rect(corner).get_center())["coordonnees"], corner, "%s : case sous la souris" % dims)
		grid.pan = Vector2(1e6, -1e6)
		var whole := Rect2(grid.cell_rect(Vector2i.ZERO).position, grid.whole_size())
		assert_true(whole.intersects(area), "%s : on ne perd pas la carte en glissant trop loin" % dims)
	# Un mot trop large pour une case étroite (petit zoom) finit par « … », jamais coupé en deux lignes.
	Options.world_map_zoom = 0
	grid.cell_fixed = WorldMapWindow.zoom_cell()
	var font := grid.get_theme_default_font()
	var width := grid.cell_size().x - 6.0
	var fitted := WorldMapWindow.ZoneGrid.fit_words(font, "Clairière des Ronces", width, grid.font_size())
	for word in fitted.split(" "):
		assert_true(font.get_string_size(word, HORIZONTAL_ALIGNMENT_LEFT, -1, grid.font_size()).x <= width,
			"« %s » tient dans la case (%s)" % [word, fitted])
	Options.world_map_zoom = WorldMapWindow.DEFAULT_ZOOM
	scene.free()
	tree.root.size = screen_size


func test_carte_du_monde_depuis_une_maison() -> void:
	# Départ dans la maison, jamais sorti : la carte du monde montre déjà la place où mène la porte.
	var tree := Engine.get_main_loop() as SceneTree
	Session.start_map = "maison_joueur"
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	Session.start_map = ""
	var view: MapView = scene.get_node("MapView")
	var world_map: WorldMapWindow = scene.get_node("WorldMapWindow")
	assert_eq(view.server.map.id, "maison_joueur")
	assert_false(view.server.visited_maps().has("brumerive_0_0"), "pas encore sorti")
	world_map.open()
	assert_eq(world_map.current_zone(), "brumerive", "l'onglet de la zone de la maison")
	assert_eq(world_map._zone_title.text, "Brumerive")
	var cases := _world_map_cases(world_map)
	assert_true(cases["brumerive_0_0"]["visitee"], "la place devant la porte est connue")
	assert_true(cases["brumerive_0_0"]["actuelle"], "encadrée : la maison est sur cette carte")
	assert_true(world_map._grid.indoors, "on est dans une maison")
	assert_true(world_map._grid.case_tooltip(cases["brumerive_0_0"]).contains("Vous êtes dans une maison de cette carte."),
		"bulle de survol")
	assert_eq(cases["brumerive_1_0"]["nom"], "Champs de l'est", "sa voisine, nommée")
	scene.free()


func test_lecture_bloquee_repart_seule() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	# Lecture interrompue en route (comme après une erreur) : un événement attend encore.
	view._playing = true
	view._queue.append({"type": Protocol.EVT_QUEST_PROGRESS, "quete": "", "texte": "Reprise"})
	view.advance(0.5)
	assert_true(view.is_busy(), "pas encore")
	view.advance(0.6)
	assert_false(view.is_busy(), "la lecture a repris et s'est terminée")
	# Marche sans chemin : abandonnée.
	view._playing = true
	view._walk_actor = World.PLAYER_ID
	view._walk_path.clear()
	view.advance(0.1)
	assert_eq(view._walk_actor, "")
	scene.free()


func test_pause_avant_la_fin_du_combat() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	# Même au tour du joueur (son coup final), la fin du combat attend COMBAT_END_DELAY.
	view.mode = MapView.Mode.COMBAT
	view.current_turn = World.PLAYER_ID
	view._playing = true
	view._queue.append({"type": Protocol.EVT_COMBAT_ENDED})
	view._play_next()
	assert_eq(view._queue.size(), 1, "la fin du combat attend")
	view.advance(MapView.COMBAT_END_DELAY * 0.6)
	assert_eq(view._queue.size(), 1, "toujours en pause")
	assert_true(view.is_busy())
	# (Événement remplacé pour ne pas lancer le récap, sans combat réel.)
	view._queue[0] = {"type": Protocol.EVT_QUEST_PROGRESS, "quete": "", "texte": "Fin"}
	view.advance(MapView.COMBAT_END_DELAY * 0.6)
	assert_true(view._queue.is_empty(), "la pause est finie")
	view._end_delay_done = false
	scene.free()


func test_historique_du_combat() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	var log := hud.message_log
	assert_true(log.visible, "historique visible en exploration")
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	assert_true(log.visible, "historique en combat")
	view.request_start_fight()
	_run_until_idle(view)
	# Un monstre au contact du joueur : il frappe à coup sûr à son tour.
	var combat := view.server.combat
	var hero := combat.get_fighter(World.PLAYER_ID)
	var foe: Fighter = combat.enemies_of(hero)[0]
	for direction in [Vector2i.RIGHT, Vector2i.LEFT, Vector2i.UP, Vector2i.DOWN]:
		var next: Vector2i = hero.cell + direction
		if combat.map.is_walkable_in_combat(next) and combat.fighter_at(next) == null:
			foe.cell = next
			view.actor(foe.id)["pos"] = Vector2(next)
			break
	for i in 3:
		if log.plain_text().contains(" perd "):
			break
		view.request_end_turn()
		_run_until_idle(view)
	var text := log.plain_text()
	assert_true(text.contains("Le combat commence !"), text)
	assert_true(text.contains("— Tour de "), "début des tours")
	assert_true(text.contains(" lance "), "sorts lancés par les monstres")
	assert_true(text.contains(" perd "), "et leurs dégâts")
	# Dégâts, soins et boucliers à la couleur de leur élément.
	var player := World.PLAYER_ID
	var damage := view._log_line({"type": Protocol.EVT_DAMAGE, "entite": player, "valeur": 7, "element": "givre"})
	assert_true(damage.contains(SpellsWindow.ELEMENT_COLORS["givre"].to_html(false)), damage)
	assert_true(damage.contains("(Givre)"), damage)
	var heal := view._log_line({"type": Protocol.EVT_HEAL, "entite": player, "valeur": 5, "element": "tempete"})
	assert_true(heal.contains(SpellsWindow.ELEMENT_COLORS["tempete"].to_html(false)) and heal.contains("récupère"), heal)
	var shield := view._log_line({"type": Protocol.EVT_STATUS, "entite": player, "effet": Spell.EFFECT_SHIELD,
		"valeur": 9, "element": "sacre"})
	assert_true(shield.contains(SpellsWindow.ELEMENT_COLORS["sacre"].to_html(false)), shield)
	# Chiffres flottants à la couleur de l'élément aussi (rouge pour un choc, sans élément).
	view._apply({"type": Protocol.EVT_DAMAGE, "entite": player, "valeur": 3, "element": "givre", "pv": 40})
	assert_eq(view._floating[-1]["color"], SpellsWindow.ELEMENT_COLORS["givre"])
	view._apply({"type": Protocol.EVT_HEAL, "entite": player, "valeur": 2, "element": "tempete", "pv": 42})
	assert_eq(view._floating[-1]["color"], SpellsWindow.ELEMENT_COLORS["tempete"])
	view._apply({"type": Protocol.EVT_DAMAGE, "entite": player, "valeur": 4, "element": "", "pv": 38, "source": "choc"})
	assert_eq(view._floating[-1]["color"], Color(1, 0.35, 0.3))
	# Repli (touche H) : gardé pour la suite de la partie.
	var key := InputEventKey.new()
	key.keycode = KEY_H
	key.pressed = true
	hud._unhandled_key_input(key)
	assert_true(log.is_folded())
	hud._unhandled_key_input(key)
	assert_false(log.is_folded())
	scene.free()


func test_survol_des_glyphes_et_pieges() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	var enemy := ""
	for fighter in view.server.combat.fighters:
		if fighter.team != Fighter.TEAM_PLAYERS:
			enemy = fighter.id
	var cell := Vector2i(-50, -50)
	var cells: Array[Vector2i] = [cell]
	view._apply({"type": Protocol.EVT_GLYPH, "id": 900, "lanceur": enemy, "equipe": Fighter.TEAM_MONSTERS,
		"cases": cells, "tours": 2, "sort": "Champ maudit"})
	view._apply({"type": Protocol.EVT_TRAP, "id": 901, "lanceur": World.PLAYER_ID, "equipe": Fighter.TEAM_PLAYERS,
		"case": cell, "cases": cells, "sort": "Piège à loup"})
	var text := view.ground_description(cell)
	assert_true(text.contains("Glyphe ennemie : Champ maudit, lancée par %s" % view.actor(enemy)["name"]), text)
	assert_true(text.contains("Piège allié : Piège à loup, posé par %s" % view.server.player_name), text)
	# Piège ennemi : invisible, rien au survol.
	view._apply({"type": Protocol.EVT_TRAP, "id": 902, "lanceur": enemy, "equipe": Fighter.TEAM_MONSTERS,
		"case": cell + Vector2i.RIGHT, "cases": cells, "sort": "Souche piégée"})
	assert_eq(view.ground_description(cell + Vector2i.RIGHT), "")
	scene.free()


## Retours de test, lot 3 : frise de portraits, clic droit pour se cibler, prévisualisation des
## soins, glyphes à la couleur de leur élément (le trou du mode tactique : voir la capture « tactique »).
func test_ergonomie_du_combat() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	Session.new_character = Character.create("Mirabelle", "humain", "theologue")
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	assert_true(hud._order_label.visible and not hud._order_box.visible, "« Placement » avant le combat")
	view.request_start_fight()
	_run_until_idle(view)
	assert_true(view.is_player_turn())
	# Ordre de jeu (bande droite) : une ligne par combattant vivant, le joueur avec son dessin.
	assert_true(hud._order_box.visible and not hud._order_label.visible)
	assert_eq(hud.order_portraits(), view.turn_order.filter(func(id: String) -> bool: return view.actor(id)["alive"]))
	var portrait: CombatHud.TurnPortrait = (hud._portraits[World.PLAYER_ID] as CombatHud.OrderRow).portrait
	assert_true(portrait.look.has("rig"), "le personnage dessiné dans son cadre")
	assert_true(portrait.current, "cadre doré : c'est son tour")
	assert_true(portrait.tooltip_text.begins_with("Mirabelle"), portrait.tooltip_text)
	# Prévisualisation : soin limité aux PV qui manquent, au-dessus du joueur.
	var hero := view.server.combat.get_fighter(World.PLAYER_ID)
	hero.hp -= 5
	view.refresh_state()
	view.select_spell("theologue_imposition")
	view._set_hovered(hero.cell)
	assert_eq(view.spell_preview()[World.PLAYER_ID]["soin"], [5, 5])
	assert_eq(MapView.preview_lines(view.spell_preview()[World.PLAYER_ID])[0][0], "+5")
	assert_eq(MapView.preview_lines({"degats": [12, 18], "element": "flamme"})[0], ["-12 à 18", MapView.element_color("flamme")])
	view.select_spell("theologue_imposition")
	assert_true(view.spell_preview().is_empty(), "plus de sort choisi : plus de prévision")
	# Clic droit sur le sort : lancé sur soi.
	var right := InputEventMouseButton.new()
	right.button_index = MOUSE_BUTTON_RIGHT
	right.pressed = true
	(hud._spell_buttons["theologue_imposition"] as CombatHud.SpellSlot)._gui_input(right)
	_run_until_idle(view)
	assert_eq(hero.hp, hero.max_hp, "soigné")
	assert_eq(hero.pa, hero.max_pa - 3)
	# Glyphes : couleur de l'élément, celle du camp sans élément.
	var colors := MapView.glyph_colors({"equipe": Fighter.TEAM_MONSTERS, "element": "flamme"})
	assert_eq(colors[1], Color(MapView.element_color("flamme"), 0.85))
	assert_eq(MapView.glyph_colors({"equipe": Fighter.TEAM_MONSTERS, "element": ""})[0], MapView.COLOR_GLYPH[1])
	# Survol d'un ennemi : ses cases de déplacement, effacées quand la souris le quitte.
	var enemy: Fighter = view.server.combat.fighters.filter(func(f: Fighter) -> bool: return f.team != hero.team and f.is_alive())[0]
	view._set_hovered(enemy.cell)
	assert_eq(view.enemy_reach(), view.server.combat.movement_zone(enemy))
	assert_false(view.enemy_reach().is_empty(), "l'ennemi a des PM")
	view.select_spell("theologue_imposition")
	assert_true(view.enemy_reach().is_empty(), "sort choisi : la portée du sort seule")
	view.select_spell("theologue_imposition")
	assert_false(view.enemy_reach().is_empty(), "sort retiré : la zone revient")
	view._set_hovered(hero.cell)
	assert_true(view.enemy_reach().is_empty(), "plus survolé : plus affiché")
	scene.free()


func test_arcaniste_compose_et_cree_un_sort() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	Session.new_character = Character.create("Mirabelle", "humain", "arcaniste")
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	view.request_start_fight()
	_run_until_idle(view)
	assert_true(view.is_player_turn())
	var hero := view.server.combat.get_fighter(World.PLAYER_ID)
	assert_false(hud._spell_buttons.has("arcaniste_choc_thermique"), "pas encore de sort créé")
	assert_true(hud._orbs.visible, "orbes des états élémentaires dans la barre")
	assert_true(hud._orbs.states.is_empty())
	assert_true(hud._spell_buttons.has(CombatHud.EMPTY_SLOT_PREFIX + "0") and hud._spell_buttons.has(CombatHud.EMPTY_SLOT_PREFIX + "1"),
		"deux places de sorts créés, vides")
	assert_false(hud._spell_buttons.has("arcaniste_braise"), "plus de Braise ni de Frimas : un seul sort de composition")
	# Clic sur Composition : la grille des 10 combinaisons s'ouvre au-dessus du sort.
	hud._on_spell_pressed("arcaniste_composition")
	assert_eq(hud.composition_choices().size(), 10, "toutes les combinaisons de Flamme, Givre et Tempête")
	var slot_rect: Rect2 = hud._spell_buttons["arcaniste_composition"].get_global_rect()
	var grid_rect := hud.composition_rect()
	assert_true(grid_rect.end.y <= slot_rect.position.y, "grille au-dessus du sort : %s / %s" % [grid_rect, slot_rect])
	assert_true(absf(grid_rect.get_center().x - slot_rect.get_center().x) < 2.0 or grid_rect.position.x <= 4.0,
		"centrée sur le sort")
	hud._on_spell_pressed("arcaniste_composition")
	assert_true(hud.composition_choices().is_empty(), "un 2e clic la referme")
	# Par raccourci : la grille s'ouvre à la souris ; la touche d'une combinaison la choisit.
	var key := InputEventKey.new()
	key.pressed = true
	for index in CombatHud.SPELL_KEYS.size():
		for ctrl in [false, true]:
			if hud._key_place(index, ctrl) == hud._bar_places["arcaniste_composition"]:
				key.physical_keycode = CombatHud.SPELL_KEYS[index]
				key.ctrl_pressed = ctrl
	hud._unhandled_key_input(key)
	assert_eq(hud.composition_choices().size(), 10, "raccourci : grille ouverte")
	var mouse := hud.get_viewport().get_mouse_position()
	assert_true(hud.composition_rect().end.y <= mouse.y + 1.0 or hud.composition_rect().position.y <= 4.0, "au-dessus de la souris")
	var choice := InputEventKey.new()
	choice.physical_keycode = CombatHud.SPELL_KEYS[2]
	choice.pressed = true
	hud._unhandled_key_input(choice)
	assert_true(hud.composition_choices().is_empty(), "grille refermée")
	_run_until_idle(view)
	assert_eq(hero.element_states, ["flamme", "flamme", "givre"] as Array[String], "2e combinaison : Flamme, Flamme, Givre")
	assert_eq(hero.pa, hero.max_pa, "1 PA rendu")
	view.select_spell("arcaniste_creer_un_sort")
	view._on_click(hero.cell)
	_run_until_idle(view)
	assert_true(hud._spell_buttons.has("arcaniste_choc_thermique"), "Flamme, Flamme, Givre : Choc thermique dans la barre")
	assert_true(hud._spell_buttons.has(CombatHud.EMPTY_SLOT_PREFIX + "0") and not hud._spell_buttons.has(CombatHud.EMPTY_SLOT_PREFIX + "1"),
		"une place encore vide")
	assert_eq(hud._orbs.states, ["flamme", "flamme", "givre"], "les orbes prennent la couleur des états")
	var text := hud.message_log.plain_text()
	assert_true(text.contains("Mirabelle compose ses états : Flamme · Flamme · Givre"), text)
	assert_true(text.contains("Mirabelle crée le sort Choc thermique"), text)
	view._set_hovered(hero.cell)
	assert_true(hud._target_stats.text.contains("États élémentaires : Flamme · Flamme · Givre"), hud._target_stats.text)
	scene.free()


## Retour de test : un clic sur une combinaison de la grille (ou à côté, pour la fermer) ne passe pas
## à la carte en dessous, même sur une case accessible (sinon le personnage s'y déplaçait).
func test_clic_sur_la_grille_de_composition_ne_deplace_pas() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	Session.new_character = Character.create("Mirabelle", "humain", "arcaniste")
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	view.request_start_fight()
	_run_until_idle(view)
	assert_true(view.is_player_turn())
	var hero := view.server.combat.get_fighter(World.PLAYER_ID)
	var start := hero.cell
	var cells: Array = view._reachable.keys()
	cells.erase(start)
	assert_true(cells.size() >= 2, "des cases accessibles")
	var to_screen := func(cell: Vector2i) -> Vector2:
		return view.get_global_transform_with_canvas() * IsoGrid.cell_to_screen(cell)
	# Sonde : compte les clics que l'interface laisse passer à la carte (`_unhandled_input`).
	var probe_script := GDScript.new()
	probe_script.source_code = "extends Node\nvar clicks := 0\nfunc _unhandled_input(event: InputEvent) -> void:\n\tif event is InputEventMouseButton and event.pressed:\n\t\tclicks += 1\n"
	probe_script.reload()
	var probe := Node.new()
	probe.set_script(probe_script)
	scene.add_child(probe)
	var click := func(at: Vector2) -> void:
		for pressed: bool in [true, false]:
			var button := InputEventMouseButton.new()
			button.button_index = MOUSE_BUTTON_LEFT
			button.pressed = pressed
			button.position = at
			button.global_position = at
			hud.get_viewport().push_input(button, true)
	# La 1re combinaison posée juste au-dessus d'une case accessible, puis cliquée.
	hud._on_spell_pressed("arcaniste_composition")
	var panel := hud._composition.get_child(0) as Control
	var grid := panel.find_children("*", "GridContainer", true, false)[0] as GridContainer
	var first := grid.get_child(0) as Control
	panel.size = panel.get_combined_minimum_size()
	panel.notification(Container.NOTIFICATION_SORT_CHILDREN)  # Mise en page tout de suite.
	(grid.get_parent() as Container).notification(Container.NOTIFICATION_SORT_CHILDREN)
	grid.notification(Container.NOTIFICATION_SORT_CHILDREN)
	assert_true(first.size.x > 0.0, "grille mise en page")
	# Une case accessible dont le centre est bien à l'écran (la grille doit pouvoir la recouvrir).
	var visible := hud.get_viewport().get_visible_rect().grow(-80.0)
	var on_screen := cells.filter(func(cell: Vector2i) -> bool: return visible.has_point(to_screen.call(cell)))
	assert_false(on_screen.is_empty(), "une case accessible à l'écran")
	var spot: Vector2 = to_screen.call(on_screen[0])
	panel.position += spot - first.get_global_rect().get_center()
	assert_true(first.get_global_rect().has_point(spot), "la combinaison recouvre la case")
	click.call(spot)
	_run_until_idle(view)
	assert_eq(probe.get("clicks"), 0, "le clic sur la combinaison ne passe pas à la carte")
	assert_true(hud.composition_choices().is_empty(), "grille refermée par le choix")
	assert_eq(hero.element_states, ["flamme", "flamme", "flamme"] as Array[String], "1re combinaison lancée")
	assert_eq(hero.cell, start, "pas de déplacement vers la case sous la grille")
	assert_eq(hero.pm, hero.max_pm, "aucun PM dépensé")
	# Un clic à côté de la grille la referme, sans déplacer non plus.
	hud._on_spell_pressed("arcaniste_composition")
	var outside: Vector2 = to_screen.call(on_screen[-1])
	assert_false(hud.composition_rect().has_point(outside), "case hors de la grille")
	click.call(outside)
	_run_until_idle(view)
	assert_eq(probe.get("clicks"), 0, "le clic qui referme ne passe pas à la carte")
	assert_true(hud.composition_choices().is_empty(), "grille refermée par le clic à côté")
	assert_eq(hero.cell, start, "le clic qui referme ne déplace pas")
	scene.free()


## Retour de test « combats lents » : un sort ne fait pas attendre ses animations, et les actions
## données pendant une animation de son tour partent dans l'ordre dès que possible.
func test_sorts_enchaines_sans_attendre_les_animations() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	Session.new_character = Character.create("Mirabelle", "humain", "arcaniste")
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	view.request_start_fight()
	_run_until_idle(view)
	assert_true(view.is_player_turn())
	var hero := view.server.combat.get_fighter(World.PLAYER_ID)
	view.cast_composition("arcaniste_composition", "flamme+flamme+flamme")
	assert_eq(hero.element_states, ["flamme", "flamme", "flamme"] as Array[String], "sort lancé")
	assert_false(view.is_busy(), "la main revient tout de suite, sans attendre les textes flottants")
	assert_true(view.is_player_turn())
	# Une marche d'une case : pendant qu'elle s'anime, on choisit un sort et sa cible.
	var step := MapView.NO_CELL
	for cell: Vector2i in view._reachable:
		if (view._reachable[cell] as Array).size() == 1:
			step = cell
	assert_ne(step, MapView.NO_CELL, "une case voisine accessible")
	view._on_click(step)
	assert_true(view.is_busy(), "en marche")
	view.select_spell("arcaniste_creer_un_sort")
	assert_eq(view.selected_spell, "arcaniste_creer_un_sort", "un sort se choisit pendant la marche")
	assert_true(hud._spell_buttons["arcaniste_composition"].usable, "la barre reste utilisable")
	view.select_spell("arcaniste_creer_un_sort")
	view.cast_composition("arcaniste_composition", "flamme+flamme+givre")
	assert_eq(view.planned_actions().size(), 1, "composition gardée pour la fin de la marche")
	assert_eq(view.selected_spell, "")
	assert_eq(hero.element_states, ["flamme", "flamme", "flamme"] as Array[String], "pas encore lancée")
	view.request_end_turn()
	view.cast_composition("arcaniste_composition", "givre+givre+givre")
	assert_eq(view.planned_actions().size(), 2, "rien n'est gardé après la fin du tour")
	_run_until_idle(view)
	assert_true(view.planned_actions().is_empty())
	assert_eq(hero.element_states, ["flamme", "flamme", "givre"] as Array[String], "composition lancée à l'arrivée, sur la nouvelle case")
	assert_true(hud.message_log.plain_text().contains("compose ses états"))
	assert_true(view.is_player_turn() or view.mode == MapView.Mode.EXPLORATION, "le tour est passé, la main revient au joueur")
	scene.free()


func test_raccourcis_de_sorts_azerty() -> void:
	var cases := [[KEY_NONE, 0, KEY_QUOTELEFT, 0], [KEY_NONE, "²".unicode_at(0), KEY_NONE, 0], [KEY_AMPERSAND, "&".unicode_at(0), KEY_1, 1],
		[KEY_NONE, "é".unicode_at(0), KEY_NONE, 2], [KEY_MINUS, "-".unicode_at(0), KEY_6, 6], [KEY_NONE, "à".unicode_at(0), KEY_NONE, 10],
		[KEY_NONE, 0, KEY_EQUAL, 12], [KEY_A, "a".unicode_at(0), KEY_Q, -1]]
	for case: Array in cases:
		var key := InputEventKey.new()
		key.keycode = case[0]
		key.unicode = case[1]
		key.physical_keycode = case[2]
		assert_eq(CombatHud.spell_key_index(key), case[3], str(case))
	var hud := CombatHud.new()
	hud._spells_grid = GridContainer.new()
	hud._spells_grid.columns = 10
	assert_eq([hud._key_place(0, false), hud._key_place(0, true), hud._key_place(1, false), hud._key_place(1, true), hud._key_place(10, false),
		hud._key_place(11, false)], [0, 1, 2, 12, 11, -1], "² : colonne à l'écart ; & à à : la grille, la 2e ligne avec Ctrl")
	hud._spells_grid.free()
	hud.free()


func test_textes_flottants_au_meme_endroit_decales() -> void:
	var view := MapView.new()
	view._add_floating("Frimas", Color.WHITE, Vector2(2, 3))
	view._add_floating("-12", Color.RED, Vector2(2, 3))
	view._add_floating("Ailleurs", Color.RED, Vector2(5, 3))
	assert_eq(view._floating[1]["age"], -MapView.FLOATING_STAGGER, "le second attend son tour")
	assert_eq(view._floating[2]["age"], 0.0, "un texte ailleurs apparaît tout de suite")
	view.free()


## Infobulles : au premier plan (calque au-dessus des bandes, de la barre et des fenêtres) et
## entières à l'écran, recalées au bord ou passées de l'autre côté du curseur.
func test_infobulles_au_premier_plan_et_dans_l_ecran() -> void:
	var scene_script: GDScript = load("res://client/world/world_scene.gd")
	var screen := Vector2(1280, 720)
	var bubble := Vector2(260, 30)
	# Au milieu : à droite et en dessous du curseur.
	assert_eq(scene_script.bubble_position(Vector2(400, 300), bubble, screen), Vector2(418, 322))
	# Près du bord droit (sortie « Vers : … ») ou en bas : de l'autre côté du curseur, entière.
	for mouse: Vector2 in [Vector2(1270, 300), Vector2(1100, 715), Vector2(1279, 719), Vector2(5, 5)]:
		var spot: Vector2 = scene_script.bubble_position(mouse, bubble, screen)
		assert_true(Rect2(Vector2.ZERO, screen).encloses(Rect2(spot, bubble)), "%s → %s" % [mouse, spot])
	# Étiquettes dessinées sur la carte : recalées entre les bandes et au-dessus de la barre.
	var visible := ScreenLayout.visible_rect(screen)
	assert_almost_eq(visible.position.x, ScreenLayout.band_width(screen), 0.5)
	assert_almost_eq(visible.end.y, screen.y - ScreenLayout.BOTTOM, 0.5)
	var label := ScreenLayout.fit_inside(Rect2(1100, -10, 80, 20), visible)
	assert_true(visible.encloses(label), "%s" % label)
	assert_eq(ScreenLayout.fit_inside(Rect2(500, 200, 80, 20), visible), Rect2(500, 200, 80, 20))
	# Le calque des bulles passe au-dessus du menu pause (50) et des options (60).
	assert_true(UiTheme.TOOLTIP_LAYER > 60)
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var layer: CanvasLayer = scene.get_node_or_null("Infobulles")
	assert_true(layer != null and layer.layer == UiTheme.TOOLTIP_LAYER, "calque des infobulles")
	scene.free()


## Minicarte façon Dofus Rétro : vignettes, icônes, molette, glisser, drapeaux.
func test_minicarte_vignettes_zoom_glisser_et_drapeaux() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var minimap: Minimap = scene.get_node("Minimap")
	var world_map: WorldMapWindow = scene.get_node("WorldMapWindow")
	# Vignettes et icônes de la carte de départ.
	var here := view.world.map.id
	assert_ne(MapThumbnail.texture(here, view.world.map_by_id), null, "vignette de la carte")
	var picture := MapThumbnail.image(view.world.map)
	assert_true(picture.get_width() > picture.get_height(), "plus large que haute")
	var kinds := MapIcons.of(view.world, here)
	assert_true("pierre" in kinds and "marchand" in kinds, "Pierre de Passage et marchand à Brumerive : %s" % [kinds])
	assert_eq(minimap._grid.world, view.world)
	# Molette : 3 × 3 à 9 × 9, retenu dans les options.
	var wheel := InputEventMouseButton.new()
	wheel.button_index = MOUSE_BUTTON_WHEEL_UP
	wheel.pressed = true
	minimap._frame.gui_input.emit(wheel)
	assert_eq(Options.minimap_radius, 1)
	assert_eq(minimap.shown_layout()["colonnes"], 3)
	minimap._frame.gui_input.emit(wheel)
	assert_eq(Options.minimap_radius, 1, "pas plus près que 3 × 3")
	minimap.zoom(5)
	assert_eq(minimap.shown_layout()["colonnes"], 9)
	minimap.zoom(-2)
	# Glisser d'une case vers la gauche : la fenêtre part d'une carte vers la droite ; un clic recentre.
	minimap._grid.size = Vector2(130, 82)  # Sans affichage, la mise en page n'a pas encore eu lieu.
	var origin: Vector2i = minimap.shown_layout()["origine"]
	var press := InputEventMouseButton.new()
	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = Vector2(80, 50)
	minimap._frame.gui_input.emit(press)
	minimap.drag_to(press.position - Vector2(minimap._grid.cell_size().x, 0))
	assert_eq(minimap.shown_layout()["origine"], origin + Vector2i(1, 0), "glissé d'une carte")
	var release := press.duplicate()
	release.pressed = false
	minimap._frame.gui_input.emit(release)
	assert_false(world_map.is_open(), "un glisser n'ouvre pas la carte du monde")
	minimap._frame.gui_input.emit(press)
	minimap._frame.gui_input.emit(release)
	assert_eq(minimap.shown_layout()["origine"], origin, "un clic recentre")
	assert_false(world_map.is_open())
	# Clic droit : drapeau sur la carte visée, avec sa flèche ; le même le retire.
	var center: Dictionary = minimap.shown_layout()["cases"].filter(func(case: Dictionary) -> bool: return case["actuelle"])[0]
	var east := WorldMapLayout.map_coordinates(here)
	var target := ""
	for case: Dictionary in minimap.shown_layout()["cases"]:
		if case["coordonnees"] == center["coordonnees"] + Vector2i(1, 0):
			target = case["id"]
			minimap.flag_at(minimap._grid.cell_rect(case["case"]).get_center(), false)
	assert_eq(Session.quest_pin.get("carte"), target, "drapeau posé")
	assert_true(minimap._flag_row.visible)
	assert_true(minimap._flag_label.text.ends_with(": 1 carte"), minimap._flag_label.text)
	assert_eq(minimap._flag_arrow.direction, Vector2(1, 0), "flèche vers l'est (%s)" % east)
	minimap.flag_requested.emit(Session.quest_pin.duplicate(), false)
	assert_true(Session.quest_pin.is_empty(), "le même drapeau le retire")
	# Légende : une sorte d'icônes masquée, retenue dans les options.
	world_map.open()
	world_map._icon_toggles["marchand"].button_pressed = false
	assert_true("marchand" in Options.hidden_icons)
	world_map._icon_toggles["marchand"].button_pressed = true
	assert_false("marchand" in Options.hidden_icons)
	world_map.close()
	scene.queue_free()


func test_caracteristiques_detaillees() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var inventory := view.server.character.inventory
	inventory.equip(inventory.add(view.server.data.items["forge_bottes"], 1, {"resistance_givre": 8}), "bottes")
	view.refresh_state()
	var sheet: CharacterSheet = scene.get_node("CharacterSheet")
	sheet.toggle()
	assert_true(sheet._details.is_visible_in_tree(), "détail toujours affiché")
	assert_eq(sheet._elements.get_child_count(), 4 * (1 + Spell.ELEMENTS.size()), "une ligne par élément")
	var givre: int = (1 + Spell.ELEMENTS.find("givre")) * 4
	assert_eq((sheet._elements.get_child(givre + 3) as Label).text, "8 %", "résistance Givre de l'équipement")
	sheet.toggle()
	assert_false(sheet._details.is_visible_in_tree(), "se ferme avec la fiche")
	scene.free()


## Mode héros (GDD § 4.6) : la liste de l'équipe, le changement de héros, et en combat la main passe
## à chaque héros à son tour.
func test_mode_heros_dans_la_scene() -> void:
	var tree := Engine.get_main_loop() as SceneTree
	var scene: Node = load("res://client/world/world.tscn").instantiate()
	tree.root.add_child(scene)
	var view: MapView = scene.get_node("MapView")
	var hud: CombatHud = scene.get_node("CombatHud")
	var sam := view.server.add_hero(Character.create("Sam", "humain", "rodeur"))
	view.refresh_state()
	hud._refresh_exploration()
	assert_eq(view.world.heroes.size(), 2)
	assert_eq(hud._heroes_box.get_child_count(), 6, "titre, deux héros, le receveur du butin et « Nouveau héros »")
	assert_false(view._actors.has(sam.id), "le héros caché n'est pas dessiné")
	view.control_hero(sam.id)
	_run_until_idle(view)
	assert_eq(view.world.player_id, sam.id, "Sam est contrôlé")
	assert_eq(view.world.player_name, "Sam")
	assert_true(view._actors.has(sam.id) and not view._actors.has(World.PLAYER_ID))
	view._on_click(view.server.groups()[0]["case"])
	_run_until_idle(view)
	assert_eq(view.server.combat.player_fighters().size(), 2, "toute l'équipe combat")
	view.request_start_fight()
	_run_until_idle(view)
	var played: Array = []
	for i in 6:
		if view.is_player_turn() and view.world.player_id not in played:
			played.append(view.world.player_id)
			view.request_end_turn()
		_run_until_idle(view)
	played.sort()
	assert_eq(played, [sam.id, World.PLAYER_ID], "le joueur joue chacun de ses héros")
	scene.free()
