extends "res://tests/test_case.gd"
## Élevage, lot 4 (GDD § 10.3, `Paddock`) : enclos ouvert par le garçon d'enclos, dressage en temps réel accéléré par les
## objets d'élevage, monture dressée et fumier à la sortie, fumier qui divise la pousse restante par 2.

const Fixtures := preload("res://tests/helpers/fixtures.gd")

var _world: World
var _now := 1000.0
var _mount := {"espece": "ampa", "robe": "brun", "sexe": "male", "docilite": 50}


func before_each() -> void:
	var data := GameData.load_all()
	var character := Character.create("Testeur", "humain", "guerrier")
	character.inventory.add(data.items[World.WILD_MOUNT], 1, {}, false, {}, _mount)
	character.inventory.add(data.items["brosse"])
	_world = World.new(Fixtures.map({GameMap.plan_cell(4, 4): "a"}, [], {"pnj": [{"marqueur": "a", "id": "gaspard", "nom": "Gaspard",
		"repliques": ["Oui ?"], "enclos": true}]}), data, Callable(), character)
	_world.wall_clock = func() -> float: return _now


func _paddock(action: String, extra := {}) -> Array[Dictionary]:
	return _world.execute({"type": Protocol.CMD_PADDOCK, "entite": World.PLAYER_ID, "pnj": "gaspard", "action": action}.merged(extra))


func _uid(item_id: String) -> String:
	return _world.character.inventory.entries.values().filter(func(e: Dictionary) -> bool: return e["objet"] == item_id)[0]["uid"]


func test_regles() -> void:
	assert_eq(Paddock.places(0), 2)
	assert_eq(Paddock.places(5000), 4, "une place de plus par palier d'éleveur")
	assert_eq([Paddock.train_time(100, 0), Paddock.train_time(0, 0), Paddock.train_time(50, 20)], [3600.0, 7200.0, 4320.0])


func test_dressage_et_sortie() -> void:
	var opened := Fixtures.of_type(_world.execute({"type": Protocol.CMD_TALK, "entite": World.PLAYER_ID, "pnj": "gaspard"}), Protocol.EVT_PADDOCK)
	assert_eq(opened[0]["places"], 2, "le garçon d'enclos ouvre l'enclos")
	var character := _world.character
	_paddock("deposer", {"objet": "brosse"})
	assert_eq(character.paddock_state()["objets"], ["brosse"])
	assert_eq(_paddock("deposer", {"objet": _uid(World.WILD_MOUNT)})[0]["type"], Protocol.EVT_PADDOCK)
	assert_eq(character.paddock_state()["montures"], [{"monture": _mount, "pret": _now + 4860.0}], "1 h 30 à docilité 50, −10 % par la brosse")
	assert_eq(character.inventory.quantity_of(World.WILD_MOUNT), 0)
	var saved := Character.from_dict(character.to_dict(), _world.data.items)
	assert_eq(saved.paddock_state(), character.paddock_state(), "gardé dans la sauvegarde")
	_now += 4859.0
	assert_eq(_paddock("sortir", {"place": 0})[0]["type"], Protocol.EVT_PADDOCK)
	assert_eq(character.inventory.quantity_of(World.WILD_MOUNT), 1, "sortie trop tôt : encore sauvage")
	_paddock("deposer", {"objet": _uid(World.WILD_MOUNT)})
	_now += 5000.0
	var events := _paddock("sortir", {"place": 0})
	var mounts := character.inventory.entries.values().filter(func(e: Dictionary) -> bool: return e["objet"] == Paddock.TAMED_MOUNT)
	assert_eq(mounts.size(), 1, "dressée")
	assert_eq(mounts[0]["monture"], _mount.merged({"nature": "", "points": 0, "energie": Mount.ENERGY_MAX}), "nature à choisir, énergie pleine")
	assert_eq(character.inventory.quantity_of(Paddock.MANURE), Paddock.MANURE_PER_MOUNT, "avec du fumier")
	assert_eq(Fixtures.of_type(events, Protocol.EVT_JOB).size(), 1, "réputation d'éleveur")
	assert_true(character.paddock_state()["montures"].is_empty())


func test_enclos_plein_et_fumier() -> void:
	var character := _world.character
	_world.execute({"type": Protocol.CMD_TALK, "entite": World.PLAYER_ID, "pnj": "gaspard"})
	for i in 2:
		character.inventory.add(_world.data.items[World.WILD_MOUNT], 1, {}, false, {}, _mount)
	for i in 2:
		_paddock("deposer", {"objet": _uid(World.WILD_MOUNT)})
	assert_eq(_paddock("deposer", {"objet": _uid(World.WILD_MOUNT)})[0]["raison"], Protocol.REASON_PADDOCK_FULL)
	character.add_job_reputation("bucheron", Plots.OPEN_REPUTATION)
	var cell := GameMap.plan_cell(4, 4)
	character.plot_state("bucheron")["parcelles"][Plots.key(cell)] = ["F", _now + 600.0]
	var manure := {"type": Protocol.CMD_PLOT, "entite": World.PLAYER_ID, "metier": "bucheron", "case": cell, "marqueur": "", "fumier": true}
	assert_eq(_world.execute(manure)[0]["raison"], Protocol.REASON_INVALID_COMMAND, "sans fumier")
	character.inventory.add(_world.data.items[Paddock.MANURE])
	_world.execute(manure)
	assert_eq(character.plot_state("bucheron")["parcelles"][Plots.key(cell)], ["F", _now + 300.0], "pousse restante ÷ 2")
	assert_eq(character.inventory.quantity_of(Paddock.MANURE), 0)
