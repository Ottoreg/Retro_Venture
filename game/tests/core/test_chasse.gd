extends "res://tests/test_case.gd"
## Zones de chasse instanciées (GDD § 6.3) : chasseur de chaque zone, liste des chasses, entrée contre HUNT_PRICE brumes,
## une zone par famille de monstres (4 terrains de 3 groupes de 2 à 5, puis le repaire de l'élite) ; instance comme un donjon.

const HUNTERS := ["brumerive_0_0", "crasse_roc_0_0", "sylvebrume_0_0", "hautepierre_2_2", "grandesplaines_-1_0"]


func _load(id: String) -> GameMap:
	return DataLoader.load_map(DataLoader.map_path(id))


func test_chasseur_liste_et_entree() -> void:
	var world := World.new(_load("brumerive_0_0"), GameData.load_all(), _load)
	var talk := {"type": Protocol.CMD_TALK, "entite": World.PLAYER_ID, "pnj": "chasseur_brumerive"}
	var menu: Array = world.execute(talk).filter(func(e: Dictionary) -> bool: return e["type"] == Protocol.EVT_TRAVEL_MENU)
	assert_eq(menu.size(), 1, "le chasseur propose ses zones")
	var hunt: String = menu[0]["destinations"][0]["id"]
	assert_eq([menu[0]["pnj"], menu[0]["destinations"][0]["prix"]], ["chasseur_brumerive", World.HUNT_PRICE])
	world.character.inventory.ecus = World.HUNT_PRICE - 1
	world.execute(talk.merged({"chasse": hunt}))
	assert_eq(world.map.id, "brumerive_0_0", "pas assez de brumes")
	world.character.inventory.ecus = World.HUNT_PRICE + 7
	world.execute(talk.merged({"chasse": hunt}))
	assert_eq([world.map.id, world.character.inventory.ecus], [hunt, 7], "entrée payée")
	assert_true(world.instances.has(hunt + "#" + World.PLAYER_ID), "instance privée")
	world.execute({"type": Protocol.CMD_TALK, "entite": World.PLAYER_ID, "pnj": "rabatteur"})
	assert_eq(world.map.id, "brumerive_0_0", "le rabatteur ramène au village")


func test_une_zone_par_famille() -> void:
	var data := GameData.load_all()
	var hunts := {}
	for village: String in HUNTERS:
		for npc: Dictionary in _load(village).npcs:
			for hunt: Dictionary in npc.get("chasses", []):
				hunts[hunt["carte"]] = village
	var families: Array = data.monsters.values().filter(func(m: Dictionary) -> bool: return m.has("famille"))
	assert_eq(hunts.size(), families.size(), "une zone de chasse par famille")
	for elite: Dictionary in families:
		var first := "chasse_%s_1" % elite["famille"]
		assert_true(hunts.has(first), "%s : chez un chasseur" % elite["famille"])
		var map: GameMap = _load(first)
		for n in 4:
			assert_eq([map.dungeon, map.groups.size()], [first, 3], map.id)
			for group: Dictionary in map.groups:
				assert_true(group["monstres"].size() >= 2 and group["monstres"].size() <= 5 and group["monstres"].all(
					func(m: String) -> bool: return m == elite["famille"]), "%s : 2 à 5 monstres de la famille" % map.id)
			map = _load(map.exits["droite"])
		assert_eq([map.id, map.dungeon, map.groups[0]["monstres"][0]], ["chasse_%s_boss" % elite["famille"], first, elite["id"]])
		assert_eq(map.get_npc("porteur_de_trophees")["entree"], {"carte": hunts[first], "salle_videe": true})
