extends "res://tests/test_case.gd"
## Passifs de race (GDD § 4.2) : 3 par race, débloqués par le palier des classes, un seul actif choisi hors combat ;
## effets des 2e et 3e passifs.

const Fixtures := preload("res://tests/helpers/fixtures.gd")
const RIGHT := Vector2i(1, 0)

var C := Fixtures.center()


## Monde de test dont la race « testeur » a pour 2e passif `effects`, actif (une classe au palier Compagnon).
func _world(effects: Array, maps := {}) -> World:
	var start: GameMap = maps.values()[0] if not maps.is_empty() else Fixtures.map()
	var world := World.new(start, Fixtures.data(), func(id: String) -> GameMap: return maps.get(id), Fixtures.character())
	world.data.races["testeur"]["passifs_suivants"] = [{"nom": "Deux", "effets": effects}, {"nom": "Trois", "effets": []}]
	world.character.add_reputation(5000)
	world.character.race_passive = 1
	return world


func test_trois_passifs_par_race() -> void:
	var data := GameData.load_all()
	for race_id: String in data.races:
		assert_eq(data.race_passives(race_id).size(), 3, "3 passifs : " + race_id)
		assert_eq(GameData.validate_race(data.races[race_id], data.spells), PackedStringArray(), race_id)
	assert_eq(data.passive_effect(_character("arkhe_tempete", 2), "coeur_emballe")["element"], "tempete", "l'Arkhé suit sa variante")


func _character(race_id: String, passive: int) -> Character:
	var character := Character.create("Essai", race_id, "guerrier")
	character.add_reputation(29000)
	character.race_passive = passive
	return character


func test_debloquer_et_choisir_hors_combat() -> void:
	var world := _world([])
	world.character.classes[world.character.voie_id]["reputation"] = 0
	var choose := func(index: int) -> Array[Dictionary]:
		return world.execute({"type": Protocol.CMD_CHOOSE_RACE_PASSIVE, "entite": World.PLAYER_ID, "passif": index})
	world.character.race_passive = 0
	assert_eq(choose.call(1)[0]["raison"], Protocol.REASON_REPUTATION_TOO_LOW, "2e passif : une classe Compagnon")
	world.character.add_reputation(5000)
	assert_eq(choose.call(1)[0]["personnage"]["passif_race"], 1)
	assert_eq(choose.call(2)[0]["raison"], Protocol.REASON_REPUTATION_TOO_LOW, "3e passif : une classe Maître")
	assert_eq(choose.call(3)[0]["raison"], Protocol.REASON_INVALID_COMMAND)
	world.character.add_reputation(24000)
	choose.call(2)
	assert_eq(Character.from_dict(world.character.to_dict()).race_passive, 2, "gardé dans la sauvegarde")
	assert_eq(world.data.active_passive(world.character)["nom"], "Trois")
	world.character.race_passive = 2
	world.character.classes[world.character.voie_id]["reputation"] = 0
	assert_eq(world.data.active_passive(world.character)["nom"], "Vue perçante", "pas débloqué : le 1er")


func test_passifs_hors_combat() -> void:
	var data := GameData.load_all()
	var events: Array[Dictionary] = []
	World.reputation_events(_character("humain", 1), 100, events, data)
	assert_eq(events[0]["gain"], 105, "Héros autoproclamé : +5 % de réputation de classe")
	var elf := _character("elfe", 1)
	assert_eq([elf.job_reputation_bonus(data, "bucheron"), elf.job_reputation_bonus(data, Forge.JOB)], [10, 0], "Lignée ancienne : récolte")
	assert_eq(_character("nain", 1).job_reputation_bonus(data, Forge.JOB), 10, "Naindustriel : forgeron")
	assert_eq(data.forge_boosts(_character("arkhe_givre", 1)), {"dommages_givre": 5, "resistance_givre": 5}, "Brique première")
	var resource := {"caracteristique": ["resistance_givre"], "niveau": 1, "valeur": 20}
	assert_eq(Infusion.essence(resource, "resistance_givre", false, false, {"resistance_givre": 5})["essence"]["valeur"], 21, "à l'infusion")
	assert_eq([data.passive_value(_character("geant", 1), "vitesse_marche"), data.passive_value(_character("squelette", 2), "temps_recolte")],
		[20, 10], "Grandes enjambées, Sans muscles à fatiguer")
	var world := _world([{"type": "prix_marchands", "valeur": 10}])
	var sold: Dictionary = Fixtures.items().filter(func(item: Dictionary) -> bool: return Item.buy_price(item) >= 20)[0]
	assert_eq(world.buy_price(world.character, sold), Item.buy_price(sold) * 9 / 10, "Syndiqué : −10 % à l'achat")


func test_radio_mycelium() -> void:
	var maps := {}
	for map_id: String in ["z_0_0", "z_1_0", "z_1_1", "z_3_0"]:
		maps[map_id] = Fixtures.map({C: "1"}, [{"monstres": ["mannequin"]}], {"id": map_id})
	var world := _world([{"type": "radio_mycelium", "valeur": 1}], maps)
	world.map_ids.assign(maps.keys())
	assert_eq(world.snapshot()["radio"], {"z_1_0": 1, "z_1_1": 1}, "groupes des cartes voisines")
	world.character.race_passive = 0
	assert_eq(world.radio_view(world.players[World.PLAYER_ID]), {}, "sans le passif")


func test_passifs_de_combat() -> void:
	var combat := Fixtures.combat(Fixtures.map(), C, [["mannequin", C + RIGHT], ["mannequin", C + RIGHT * 5]])
	combat.start()
	var player := combat.get_fighter(Fixtures.PLAYER)
	var near := combat.get_fighter("m0")
	var far := combat.get_fighter("m1")
	var events: Array[Dictionary] = []
	player.passives = {"de_haut": 5, "rancunier": 5, "dernier_espoir": 10}
	assert_eq([combat.race_bonus(player, near), combat.race_bonus(player, far)], [0, 5], "De haut : à 5 cases ou plus")
	combat._apply_effect(near, player, {"type": Spell.EFFECT_DAMAGE, "element": "acier", "min": 1, "max": 1}, events)
	assert_eq(combat.race_bonus(player, near), 5, "Rancunier : le dernier ennemi qui l'a frappé")
	var ally := Fighter.new()
	ally.team = player.team
	combat.fighters.append(ally)
	assert_eq(combat.race_bonus(player, near), 15, "Le dernier espoir : seul debout d'un camp de 2")
	ally.hp = 10
	assert_eq(combat.race_bonus(player, near), 5)
	player.hp = player.max_hp
	player.passives = {"reduction_critique": 10}
	combat._apply_effect(near, player, {"type": Spell.EFFECT_DAMAGE, "element": "acier", "min": 20, "max": 20}, events, true)
	var crit := player.max_hp - player.hp
	player.hp = player.max_hp
	player.passives = {}
	combat._apply_effect(near, player, {"type": Spell.EFFECT_DAMAGE, "element": "acier", "min": 20, "max": 20}, events, true)
	assert_eq(crit, roundi((player.max_hp - player.hp) * 0.9), "Barbe protectrice : −10 % sur un critique")
	near.combat_stats["tacle"] = 10
	near.passives = {"tacle_pourcent": 10, "inebranlable": 1, "reduction_poison": 50}
	assert_eq(near.tackle(), 11, "Brute : +10 % de tacle")
	combat._push(C, near, 2, false, events)
	assert_eq(near.cell, C + RIGHT, "Inébranlable")
	var hp := near.hp
	combat._tick(near, {"type": Spell.EFFECT_POISON, "element": "acier", "valeur": 10, "lanceur": player.id}, events)
	assert_eq(hp - near.hp, 5, "Pas d'estomac : −50 % de poison")
	player.passives = {"droit_de_retrait": 1, "repousse": 3}
	player.hp = 10
	var pm := player.pm
	combat._race_turn_start(player, events)
	assert_eq([player.pm, player.hp], [pm + 1, 10 + player.max_hp * 6 / 100], "Droit de retrait ; Repousse sans marcher : 6 %")
	player.walked = true
	combat._race_turn_start(player, events)
	assert_eq(player.hp, 10 + player.max_hp * 9 / 100, "Repousse après avoir marché : 3 %")
	player.passives = {"emballe_acier": 2}
	for i in 7:
		combat._racing_heart(player, Fixtures.data().spells["frappe"])
	assert_eq(player.stacks(Fighter.HEART), Fighter.HEART_MAX, "Cœur qui s'emballe : 5 crans au plus")
	assert_eq(player.power("acier") - player.stat("force"), 10)
