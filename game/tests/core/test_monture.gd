extends "res://tests/test_case.gd"
## Élevage, lots 5 et 6 (GDD § 10.3, `Mount`) : monture dressée portée, nature choisie une fois au palier 0, bonus selon le
## palier et l'énergie, points gagnés dans les combats gagnés, montures-monstres à élément unique.

const TameTest := preload("res://tests/core/test_apprivoisement.gd")

var _mount := {"espece": "ampa", "robe": "brun", "sexe": "male", "docilite": 50, "nature": "", "points": 0, "energie": Mount.ENERGY_MAX}


func test_bonus_selon_palier_nature_et_energie() -> void:
	assert_eq(Mount.bonus(_mount), {}, "sans nature")
	assert_eq(Mount.bonus(_mount.merged({"nature": "offensive"}, true)), {}, "palier 0")
	assert_eq(Mount.bonus(_mount.merged({"nature": "offensive", "points": 1500}, true)), {"intelligence": 40, "agilite": 40}, "brun : Flamme et Tempête")
	assert_eq(Mount.bonus(_mount.merged({"nature": "defensive", "points": 300}, true)), {"resistance_flamme": 4, "resistance_tempete": 4}, "palier 2 : 40 %")
	assert_eq(Mount.bonus(_mount.merged({"nature": "offensive", "points": 1500, "energie": 0}, true)), {}, "sans énergie")
	assert_eq(Mount.bonus({"robe": "onyx", "nature": "defensive", "points": 1500}), {"pm": 1, "reduction_degats": 10}, "Onyx garde son PM")
	assert_eq(Mount.bonus({"espece": "olifant", "robe": "de guerre", "nature": "offensive", "points": 1500}), {"force": 80}, "élément unique (lot 6)")
	var entry := {"monture": _mount.merged({"nature": "offensive", "points": 1490}, true)}
	Mount.after_fight(entry, true, [2, 3])
	assert_eq([entry["monture"]["points"], entry["monture"]["energie"]], [1500, Mount.ENERGY_MAX - Mount.ENERGY_PER_FIGHT], "plafond au palier 5")
	assert_eq(entry["jets"], {"intelligence": 40, "agilite": 40})


func test_portee_nature_et_combat_gagne() -> void:
	var tame := TameTest.new()
	var world: World = tame._fight(["ampa_brun"])
	var character: Character = world.players[World.PLAYER_ID].character
	var uid := character.inventory.add(world.data.items["monture"], 1, {}, false, {}, _mount)
	var nature := {"type": Protocol.CMD_MOUNT_NATURE, "entite": World.PLAYER_ID, "objet": uid, "nature": "offensive"}
	world.combat.get_fighter("groupe_1_1").hp = 1
	world.combat.get_fighter(World.PLAYER_ID).tame_bonus = 100
	while world.in_combat():
		tame._tame()
	assert_eq(world.execute({"type": Protocol.CMD_EQUIP, "entite": World.PLAYER_ID, "objet": uid})[0]["type"], Protocol.EVT_INVENTORY)
	world.execute(nature)
	assert_eq(character.inventory.entries[uid]["monture"]["nature"], "offensive")
	assert_eq(world.execute(nature.merged({"nature": "defensive"}, true))[0]["raison"], Protocol.REASON_INVALID_COMMAND, "une fois pour toutes")
	character.inventory.entries[uid]["monture"]["points"] = 1500
	Mount.refresh(character.inventory.entries[uid])
	var fighter := world.data.create_character_fighter(character, "j")
	assert_eq(fighter.stats["intelligence"], character.stat("intelligence", world.data), "le bonus compte comme un équipement")
	assert_eq(character.stat("intelligence", world.data) - int(character.earned.get("intelligence", 0)), 40)
	character.inventory.entries[uid]["monture"]["points"] = 0
	tame._fight(["ampa_brun"])
	character = tame._world.players[World.PLAYER_ID].character
	uid = character.inventory.add(world.data.items["monture"], 1, {}, false, {}, _mount)
	character.inventory.equip(uid, Mount.SLOT)
	tame._world.combat.get_fighter("groupe_1_1").hp = 1
	tame._world.combat.get_fighter(World.PLAYER_ID).tame_bonus = 100
	while tame._world.in_combat():
		tame._tame()
	assert_eq(character.inventory.entries[uid]["monture"]["points"], Mount.POINTS_PER_TIER * 2, "palier 2 vaincu : 4 points")
	assert_eq(character.inventory.entries[uid]["monture"]["energie"], Mount.ENERGY_MAX - Mount.ENERGY_PER_FIGHT)
