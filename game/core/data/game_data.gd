class_name GameData
extends RefCounted
## Contenu du jeu chargé depuis `res://data/` : sorts, monstres, Voies (classes) et races.
## Fabrique aussi les combattants correspondants.

const DATA_ROOT := "res://data"

## id → Spell
var spells: Dictionary = {}
## id → Dictionary (données brutes vérifiées)
var monsters: Dictionary = {}
## id → Dictionary (données brutes vérifiées)
var voies: Dictionary = {}
## id → Dictionary (données brutes vérifiées)
var races: Dictionary = {}
## id → Dictionary (données brutes vérifiées)
var items: Dictionary = {}
## id → Dictionary (données brutes vérifiées) : métiers de récolte et d'artisanat.
var jobs: Dictionary = {}
## Caractère du plan → ressource récoltable { marqueur, nom, objet, niveau, … , metier: id du métier }.
var nodes: Dictionary = {}
## Pierres de Passage : id → { id, nom, carte, prix, toujours_connue } (on voyage de l'une à l'autre ;
## `prix` et `toujours_connue` sont optionnels, voir `passage_price` et `passage_always_known`).
var passages: Dictionary = {}
## Panoplies : id → { id, nom, objets: Array (ids), bonus: { nombre de pièces (texte) → { stat: valeur } } }.
var sets: Dictionary = {}
## id d'objet → id de sa panoplie.
var item_sets: Dictionary = {}
## Quêtes : id → données (voir `Quest`).
var quests: Dictionary = {}

const STARTING_ECUS := 20

const CAMPS := ["allie", "ennemi", "neutre"]
## Effets de passif de race gérés : portée des sorts, % d'XP de métier en plus, prospection en
## plus, % de brumes de fin de combat en plus ; en combat (`Fighter.passives`), % de dégâts de mêlée reçus en moins
## et survie à un coup fatal une fois par combat ; % de PV max en plus (`Character.max_hp`) ; % de puissance et de
## résistance dans un élément (`coeur_elementaire`, champ « element » : Cœur élémentaire de l'Arkhé). 2e et 3e passifs
## (GDD § 4.2) : % de réputation de classe, de récolte ou de forgeron, % de prix d'achat en moins, % de temps de récolte en
## moins, % de vitesse de marche, % de score de forge et d'infusion dans un élément (`brique_premiere`), Radio-mycélium ;
## en combat (`RACE_COMBAT_PASSIVES`), voir `Combat`.
const PASSIVE_EFFECTS := ["portee", "reputation_metier", "prospection", "ecus", "reduction_melee", "deja_mort", "pv_max", "coeur_elementaire",
	"sporee", "retrait_pa", "retrait_pm", "reputation_classe", "reputation_recolte", "reputation_forgeron", "prix_marchands", "temps_recolte",
	"vitesse_marche", "brique_premiere", "radio_mycelium", "dernier_espoir", "droit_de_retrait", "de_haut", "reduction_critique", "rancunier",
	"tacle_pourcent", "coeur_emballe", "inebranlable", "reduction_poison", "repousse"]
## Passifs de race copiés dans `Fighter.passives` (valeur de l'effet).
const RACE_COMBAT_PASSIVES := ["reduction_melee", "deja_mort", "sporee", "dernier_espoir", "droit_de_retrait", "de_haut", "reduction_critique",
	"rancunier", "tacle_pourcent", "inebranlable", "reduction_poison", "repousse"]
## Effets de passif de race qui portent un « element ».
const ELEMENT_PASSIVES := ["coeur_elementaire", "brique_premiere", "coeur_emballe"]
## Caractéristiques d'un monstre (facultatives dans « caracteristiques », 0 par défaut) : comme
## celles des joueurs, +1 % de dégâts de leur élément par point.
const MONSTER_STATS := ["force", "intelligence", "perception", "agilite"]
## Effets qu'un monstre ne peut pas s'appliquer en changeant de phase (rien à viser au sol, nulle
## part où sauter, personne à pousser ni à attirer).
const PHASE_FORBIDDEN_EFFECTS := [Spell.EFFECT_GLYPH, Spell.EFFECT_TRAP, Spell.EFFECT_TELEPORT, Spell.EFFECT_PUSH, Spell.EFFECT_PULL,
	Spell.EFFECT_CHARGE, Spell.EFFECT_CREATE_SPELL, Spell.EFFECT_ELEMENT_STATE, Spell.EFFECT_COMPOSE_STATES,
	Spell.EFFECT_REMOVE_STATES, Spell.EFFECT_CLOCK, Spell.EFFECT_CLOCK_SHIFT]
## Pas de soin au changement de phase, ni en effet ni en sort appris : un monstre qui se soigne en
## passant sous un seuil peut enfermer le joueur dans un combat sans fin.
const PHASE_NO_HEAL := "pas de soin au changement de phase (risque de combat sans fin)"


## Charge tout le contenu ; les fichiers invalides sont signalés et ignorés.
static func load_all(root := DATA_ROOT) -> GameData:
	return from_dicts(_read_folder(root.path_join("sorts")), _read_folder(root.path_join("monstres")),
		_read_folder(root.path_join("voies")), _read_folder(root.path_join("races")), _read_folder(root.path_join("objets")),
		_read_folder(root.path_join("metiers")), _read_folder(root.path_join("passages")), _read_folder(root.path_join("panoplies")),
		_read_folder(root.path_join("quetes")))


## Construit le contenu à partir de données déjà lues (utile pour les tests).
static func from_dicts(spell_list: Array, monster_list: Array, voie_list: Array, race_list: Array = [], item_list: Array = [],
		job_list: Array = [], passage_list: Array = [], set_list: Array = [], quest_list: Array = []) -> GameData:
	var data := GameData.new()
	for raw: Variant in item_list:
		var errors := Item.validate(raw) if typeof(raw) == TYPE_DICTIONARY else PackedStringArray(["objet attendu"])
		if _report("objet", raw, errors):
			data.items[raw["id"]] = raw
	for item_id: String in data.items.keys():
		var made: Variant = data.items[item_id].get("recette", {}).get("objet")
		if made != null and not data.items.has(made):
			_report("objet", data.items[item_id], PackedStringArray(["plan : objet « %s » inconnu" % made]))
			data.items.erase(item_id)
			continue
		for resource_id: Variant in data.items[item_id].get("recette", {}).get("ressources", {}):
			if data.items.get(resource_id, {}).get("type") != Item.TYPE_RESOURCE:
				_report("objet", data.items[item_id], PackedStringArray(["plan : « %s » n'est pas une ressource" % resource_id]))
				data.items.erase(item_id)
				break
	for raw: Variant in spell_list:
		var errors := Spell.validate(raw) if typeof(raw) == TYPE_DICTIONARY else PackedStringArray(["objet attendu"])
		if _report("sort", raw, errors):
			data.spells[raw["id"]] = Spell.from_dict(raw)
	# « creer_sort » : chaque combinaison doit nommer un sort connu (qui ne crée rien lui-même).
	for spell_id: String in data.spells.keys():
		var link_errors := data._link_created_spells(data.spells[spell_id]) + data._link_servant_spells(data.spells[spell_id])
		if not _report("sort", {"id": spell_id}, link_errors):
			data.spells.erase(spell_id)
	for raw: Variant in monster_list:
		var errors := validate_monster(raw, data.spells, data.items) if typeof(raw) == TYPE_DICTIONARY else PackedStringArray(["objet attendu"])
		if _report("monstre", raw, errors):
			data.monsters[raw["id"]] = raw
	for raw: Variant in voie_list:
		var errors := validate_voie(raw, data.spells, data.items) if typeof(raw) == TYPE_DICTIONARY else PackedStringArray(["objet attendu"])
		if _report("voie", raw, errors):
			data.voies[raw["id"]] = raw
	for raw: Variant in race_list:
		var errors := validate_race(raw, data.spells) if typeof(raw) == TYPE_DICTIONARY else PackedStringArray(["objet attendu"])
		if _report("race", raw, errors):
			data.races[raw["id"]] = raw
	for raw: Variant in job_list:
		var errors := Profession.validate(raw, data.items) if typeof(raw) == TYPE_DICTIONARY else PackedStringArray(["objet attendu"])
		if errors.is_empty():
			errors = data._validate_job_links(raw)
		if _report("métier", raw, errors):
			data._add_job(raw)
	for raw: Variant in passage_list:
		var errors := validate_passage(raw) if typeof(raw) == TYPE_DICTIONARY else PackedStringArray(["objet attendu"])
		if _report("pierre de passage", raw, errors):
			data.passages[raw["id"]] = raw
	for raw: Variant in set_list:
		var errors := data.validate_set(raw) if typeof(raw) == TYPE_DICTIONARY else PackedStringArray(["objet attendu"])
		if _report("panoplie", raw, errors):
			data.sets[raw["id"]] = raw
			for item_id: String in raw["objets"]:
				data.item_sets[item_id] = raw["id"]
	for raw: Variant in quest_list:
		var errors := Quest.validate(raw) if typeof(raw) == TYPE_DICTIONARY else PackedStringArray(["objet attendu"])
		if _report("quête", raw, errors):
			data.quests[raw["id"]] = raw
	# Liens entre quêtes une fois toutes lues : une quête aux liens cassés est retirée.
	var broken: Array[String] = []
	for quest_id: String in data.quests:
		if not _report("quête", data.quests[quest_id], data.validate_quest_links(data.quests[quest_id])):
			broken.append(quest_id)
	for quest_id in broken:
		data.quests.erase(quest_id)
	return data


## Liens d'une quête vers le reste du contenu : monstres, objets, métiers, races, Voies, quêtes.
func validate_quest_links(quest: Dictionary) -> PackedStringArray:
	var errors: PackedStringArray = []
	var conditions: Dictionary = quest.get("conditions", {})
	for quest_id: String in conditions.get("quetes_terminees", []) + conditions.get("une_quete_terminee", []):
		if not quests.has(quest_id) or quest_id == quest["id"]:
			errors.append("quête requise inconnue : %s" % quest_id)
	if conditions.has("race") and not races.has(conditions["race"]):
		errors.append("race inconnue : %s" % conditions["race"])
	if conditions.has("voie") and not voies.has(conditions["voie"]):
		errors.append("Voie inconnue : %s" % conditions["voie"])
	var entries: Array = quest.get("donne", []) + quest.get("recompenses", {}).get("objets", [])
	for entry: Dictionary in entries:
		if not items.has(entry["objet"]):
			errors.append("objet inconnu : %s" % entry["objet"])
	for step: Dictionary in quest["etapes"]:
		for objective: Dictionary in step["objectifs"]:
			var type: String = objective["type"]
			if objective.has("monstre") and not monsters.has(objective["monstre"]):
				errors.append("monstre inconnu : %s" % objective["monstre"])
			if objective.has("objet") and not items.has(objective["objet"]):
				errors.append("objet inconnu : %s" % objective["objet"])
			if objective.has("metier") and not jobs.has(objective["metier"]):
				errors.append("métier inconnu : %s" % objective["metier"])
			if type == Quest.OBJ_DEFEAT_GROUP and not monsters.get(objective["monstre"], {}).get("boss", false):
				errors.append("« vaincre_groupe » : %s n'est pas un boss" % objective["monstre"])
			for monster_id: Variant in objective.get("butin", {}).get("monstres", []):
				if not monsters.has(monster_id):
					errors.append("butin de quête : monstre inconnu %s" % str(monster_id))
	return errors


## Panoplie : au moins deux équipements connus, chacun dans une seule panoplie ; bonus par nombre de
## pièces portées (de 2 au nombre de pièces), en caractéristiques ou bonus d'équipement.
func validate_set(data: Dictionary) -> PackedStringArray:
	var errors: PackedStringArray = []
	for key in ["id", "nom"]:
		if typeof(data.get(key)) != TYPE_STRING or str(data.get(key)).is_empty():
			errors.append("« %s » doit être un texte non vide" % key)
	var pieces: Variant = data.get("objets")
	if typeof(pieces) != TYPE_ARRAY or pieces.size() < 2:
		errors.append("« objets » doit lister au moins deux équipements")
		return errors
	var seen := {}
	for item_id: Variant in pieces:
		if typeof(item_id) != TYPE_STRING or not items.has(item_id) or not Item.is_equipment(items[item_id]):
			errors.append("objet de panoplie inconnu ou qui n'est pas un équipement : %s" % str(item_id))
		elif seen.has(item_id) or item_sets.has(item_id):
			errors.append("« %s » est déjà dans une panoplie" % item_id)
		seen[item_id] = true
	var tiers: Variant = data.get("bonus")
	if typeof(tiers) != TYPE_DICTIONARY or tiers.is_empty():
		errors.append("« bonus » doit être un objet { nombre de pièces: { stat: valeur } }")
		return errors
	for count: Variant in tiers:
		if not str(count).is_valid_int() or int(str(count)) < 2 or int(str(count)) > pieces.size():
			errors.append("bonus : « %s » doit être un nombre de pièces entre 2 et %d" % [str(count), pieces.size()])
		elif typeof(tiers[count]) != TYPE_DICTIONARY:
			errors.append("bonus %s : objet { stat: valeur } attendu" % str(count))
		else:
			for stat: Variant in tiers[count]:
				if stat not in Item.bonus_stats() or typeof(tiers[count][stat]) not in [TYPE_INT, TYPE_FLOAT]:
					errors.append("bonus %s : « %s » n'est pas un bonus possible" % [str(count), str(stat)])
	return errors


## Bonus de panoplie actif pour ce nombre de pièces portées : le palier le plus haut atteint ({} sous 2).
func set_tier(set_id: String, worn: int) -> Dictionary:
	var best := {}
	var best_count := 0
	var tiers: Dictionary = sets.get(set_id, {}).get("bonus", {})
	for count: Variant in tiers:
		var needed := int(str(count))
		if needed <= worn and needed > best_count:
			best_count = needed
			best = tiers[count]
	return best


## Statistiques des ressources d'une famille de monstres (champ `famille` des ressources), sans doublon.
func family_stats(family: String) -> Array:
	var stats: Array = []
	for item: Dictionary in items.values():
		for stat: String in Forge.stats_of(item) if item.get("famille") == family else []:
			if stat not in stats:
				stats.append(stat)
	return stats


## Pièces portées par panoplie : id de panoplie → nombre.
func worn_sets(inventory: Inventory) -> Dictionary:
	var counts := {}
	var counted := {}
	for uid: String in inventory.equipped.values():
		var item_id: String = inventory.entries[uid]["objet"]
		if item_sets.has(item_id) and not counted.has(item_id):
			counted[item_id] = true
			counts[item_sets[item_id]] = int(counts.get(item_sets[item_id], 0)) + 1
	return counts


## Total des bonus de panoplie actifs d'un inventaire (panoplies prédéfinies et d'objets forgés) : stat → valeur.
func set_bonuses(inventory: Inventory) -> Dictionary:
	var totals := Forge.set_bonuses(inventory.equipped.values().map(func(uid: String) -> Dictionary: return inventory.entries[uid]), self)
	var counts := worn_sets(inventory)
	for set_id: String in counts:
		var tier := set_tier(set_id, counts[set_id])
		for stat: String in tier:
			totals[stat] = int(totals.get(stat, 0)) + int(tier[stat])
	return totals


## Pierre de Passage : `id`, `nom` et `carte` obligatoires ; `prix` (brumes pour y voyager, entier ≥ 0)
## et `toujours_connue` (vrai ou faux) optionnels.
static func validate_passage(data: Dictionary) -> PackedStringArray:
	var errors: PackedStringArray = []
	for key in ["id", "nom", "carte"]:
		if typeof(data.get(key)) != TYPE_STRING or str(data.get(key)).is_empty():
			errors.append("« %s » doit être un texte non vide" % key)
	if not Spell._is_int_at_least(data.get("prix", 0), 0):
		errors.append("« prix » doit être un entier ≥ 0 (brumes)")
	if typeof(data.get("toujours_connue", false)) != TYPE_BOOL:
		errors.append("« toujours_connue » doit être vrai ou faux")
	return errors


## Écus à payer pour voyager jusqu'à cette Pierre de Passage (0 par défaut).
func passage_price(passage_id: String) -> int:
	return int(passages.get(passage_id, {}).get("prix", 0))


## Vrai si on peut voyager jusqu'à cette pierre sans l'avoir découverte (`toujours_connue`).
func passage_always_known(passage_id: String) -> bool:
	return passages.get(passage_id, {}).get("toujours_connue", false) == true


## Pierre de Passage de la zone de départ d'une race (celle dont la `carte` est sa `carte_depart`),
## ou "" s'il n'y en a pas.
func start_passage(race_id: String) -> String:
	var start_map := str(races.get(race_id, {}).get("carte_depart", ""))
	if start_map.is_empty():
		return ""
	for passage_id: String in passages:
		if passages[passage_id]["carte"] == start_map:
			return passage_id
	return ""


## Erreurs qui dépendent des autres métiers : marqueurs de ressources uniques.
func _validate_job_links(job: Dictionary) -> PackedStringArray:
	var errors: PackedStringArray = []
	for node: Dictionary in job.get("ressources", []):
		if nodes.has(node["marqueur"]):
			errors.append("marqueur « %s » déjà utilisé par %s" % [node["marqueur"], nodes[node["marqueur"]]["nom"]])
	return errors


func _add_job(job: Dictionary) -> void:
	jobs[job["id"]] = job
	for node: Dictionary in job.get("ressources", []):
		var entry := node.duplicate(true)
		entry["metier"] = job["id"]
		nodes[node["marqueur"]] = entry


static func validate_race(data: Dictionary, known_spells: Dictionary) -> PackedStringArray:
	var errors: PackedStringArray = []
	if typeof(data.get("id")) != TYPE_STRING or str(data.get("id")).is_empty():
		errors.append("« id » doit être un texte non vide")
	if typeof(data.get("nom")) != TYPE_STRING:
		errors.append("« nom » doit être un texte")
	if data.get("camp") not in CAMPS:
		errors.append("« camp » doit valoir %s" % str(CAMPS))
	if data.has("bonus"):
		errors.append("« bonus » n'existe plus : une race ne donne pas de caractéristiques, seulement son passif et son sort")
	var passives: Variant = [data.get("passif")] + (data.get("passifs_suivants", []) if typeof(data.get("passifs_suivants", [])) == TYPE_ARRAY else [null])
	for passive: Variant in passives:
		if typeof(passive) != TYPE_DICTIONARY or typeof(passive.get("nom")) != TYPE_STRING:
			errors.append("« passif » et « passifs_suivants » : objets avec un « nom » attendus")
			continue
		var effects: Variant = passive.get("effets", [])
		var valid := typeof(effects) == TYPE_ARRAY
		if valid:
			for effect: Variant in effects:
				valid = valid and typeof(effect) == TYPE_DICTIONARY and str(effect.get("type")) in PASSIVE_EFFECTS \
					and Spell._is_int_at_least(effect.get("valeur"), 1) \
					and (effect.get("type") not in ELEMENT_PASSIVES or effect.get("element") in Spell.ELEMENTS)
		if not valid:
			errors.append("« %s » : effets { type, valeur } attendus, types gérés : %s" % [passive["nom"], str(PASSIVE_EFFECTS)])
	if passives.size() > Character.RACE_PASSIVE_TIERS.size():
		errors.append("« passifs_suivants » : %d au plus" % (Character.RACE_PASSIVE_TIERS.size() - 1))
	if data.has("sort") and not known_spells.has(data["sort"]):
		errors.append("sort racial inconnu : %s" % str(data["sort"]))
	if typeof(data.get("carte_depart")) != TYPE_STRING:
		errors.append("« carte_depart » doit être un id de carte")
	return errors


static func validate_monster(data: Dictionary, known_spells: Dictionary, known_items: Dictionary = {}) -> PackedStringArray:
	var errors := _validate_common(data, known_spells)
	if not Spell._is_int_at_least(data.get("palier", 1), 1) or int(data.get("palier", 1)) > Forge.MAX_TIER:
		errors.append("« palier » doit être un entier de 1 à %d" % Forge.MAX_TIER)
	for old: String in ["niveau", "niveaux", "par_niveau"]:
		if data.has(old):
			errors.append("« %s » n'existe plus : un monstre a un « palier » et des caractéristiques fixes" % old)
	var stats: Variant = data.get("caracteristiques")
	if typeof(stats) == TYPE_DICTIONARY:
		for stat_name: String in MONSTER_STATS + Fighter.COMBAT_STATS:
			if not Spell._is_int_at_least(stats.get(stat_name, 0), 0):
				errors.append("« caracteristiques.%s » doit être un entier ≥ 0" % stat_name)
	if typeof(data.get("elite", false)) != TYPE_BOOL:
		errors.append("« elite » doit être vrai ou faux")
	if data.get("elite", false) == true and (typeof(data.get("famille")) != TYPE_STRING or str(data.get("famille")).is_empty()):
		errors.append("un monstre élite doit indiquer sa « famille » (l'id du monstre normal)")
	if typeof(data.get("boss", false)) != TYPE_BOOL:
		errors.append("« boss » doit être vrai ou faux")
	elif data.get("boss", false) == true and (data.get("elite", false) == true or data.has("famille")):
		errors.append("un boss est un monstre unique : ni « elite » ni « famille »")
	var mount: Variant = data.get("monture", {})
	if typeof(mount) != TYPE_DICTIONARY or data.has("monture") and (typeof(mount.get("espece")) != TYPE_STRING or data.get("elite", false) or data.get("boss", false)):
		errors.append("« monture » : { espece, robe } d'un monstre apprivoisable, ni élite ni boss (GDD § 10.3)")
	errors.append_array(_validate_phases(data.get("phases", []), known_spells))
	var alone: Variant = data.get("seul", {})
	if typeof(alone) != TYPE_DICTIONARY or (not alone.is_empty() and (typeof(alone.get("message")) != TYPE_STRING
			or typeof(alone.get("remplace")) != TYPE_DICTIONARY or alone["remplace"].keys().any(func(old: Variant) -> bool:
				return old not in data.get("sorts", []) or not known_spells.has(alone["remplace"][old])))):
		errors.append("« seul » doit être { message, remplace: { sort du monstre: sort connu } }")
	var loot: Variant = data.get("butin", [])
	if typeof(loot) != TYPE_ARRAY:
		errors.append("« butin » doit être une liste")
	else:
		for drop: Variant in loot:
			if typeof(drop) != TYPE_DICTIONARY or not known_items.has(drop.get("objet")):
				errors.append("butin : objet inconnu %s" % str(drop))
				continue
			var rate: Variant = drop.get("taux")
			if typeof(rate) not in [TYPE_INT, TYPE_FLOAT] or float(rate) <= 0.0 or float(rate) > 1.0:
				errors.append("butin « %s » : « taux » doit être entre 0 et 1" % drop["objet"])
			var amount: Variant = drop.get("quantite", [1, 1])
			if typeof(amount) != TYPE_ARRAY or amount.size() != 2 or not Spell._is_int_at_least(amount[0], 1) \
					or not Spell._is_int_at_least(amount[1], 1) or int(amount[0]) > int(amount[1]):
				errors.append("butin « %s » : « quantite » doit être [min, max]" % drop["objet"])
			if typeof(drop.get("par_joueur", false)) != TYPE_BOOL:
				errors.append("butin « %s » : « par_joueur » doit valoir true ou false" % drop["objet"])
	var coins: Variant = data.get("ecus", [0, 0])
	if typeof(coins) != TYPE_ARRAY or coins.size() != 2 or not Spell._is_int_at_least(coins[0], 0) \
			or not Spell._is_int_at_least(coins[1], 0) or int(coins[0]) > int(coins[1]):
		errors.append("« ecus » doit être [min, max]")
	if not Spell._is_int_at_least(data.get("xp", 0), 0):
		errors.append("« xp » doit être un entier positif ou nul")
	if str(data.get("ia", CombatAI.BASIC)) not in CombatAI.BEHAVIOURS:
		errors.append("« ia » doit valoir %s" % str(CombatAI.BEHAVIOURS))
	var resistances: Variant = data.get("resistances", {})
	if typeof(resistances) != TYPE_DICTIONARY:
		errors.append("« resistances » doit être un objet { element: % }")
	else:
		for element: Variant in resistances:
			if element not in Spell.ELEMENTS or typeof(resistances[element]) not in [TYPE_INT, TYPE_FLOAT]:
				errors.append("résistance invalide : %s" % str(element))
	return errors


## « phases » : seuils de PV en % (de 1 à 99, strictement décroissants), avec leur message, les sorts
## gagnés et les effets que le monstre s'applique (voir `PHASE_FORBIDDEN_EFFECTS`).
static func _validate_phases(phases: Variant, known_spells: Dictionary) -> PackedStringArray:
	var errors: PackedStringArray = []
	if typeof(phases) != TYPE_ARRAY:
		errors.append("« phases » doit être une liste de { pv, message, sorts, effets }")
		return errors
	var previous := 100
	for i in phases.size():
		var phase: Variant = phases[i]
		var label := "phase %d" % (i + 1)
		if typeof(phase) != TYPE_DICTIONARY:
			errors.append("%s : objet { pv, message, sorts, effets } attendu" % label)
			continue
		var threshold: Variant = phase.get("pv")
		if not Spell._is_int_at_least(threshold, 1) or int(threshold) > 99:
			errors.append("%s : « pv » doit être un entier de 1 à 99 (%% des PV max)" % label)
		elif int(threshold) >= previous:
			errors.append("%s : « pv » doit être plus bas que celui de la phase précédente (%d)" % [label, previous])
		else:
			previous = int(threshold)
		if typeof(phase.get("message")) != TYPE_STRING or str(phase.get("message")).is_empty():
			errors.append("%s : « message » doit être un texte non vide" % label)
		var spell_ids: Variant = phase.get("sorts", [])
		if typeof(spell_ids) != TYPE_ARRAY:
			errors.append("%s : « sorts » doit être une liste d'identifiants de sorts" % label)
		else:
			for spell_id: Variant in spell_ids:
				if not known_spells.has(spell_id):
					errors.append("%s : sort inconnu : %s" % [label, str(spell_id)])
				elif _heals(known_spells[spell_id].effects):
					errors.append("%s : sort %s : %s" % [label, str(spell_id), PHASE_NO_HEAL])
		var effects: Variant = phase.get("effets", [])
		if typeof(effects) != TYPE_ARRAY:
			errors.append("%s : « effets » doit être une liste d'effets" % label)
			continue
		var on_self: Array = []
		for effect: Variant in effects:
			if typeof(effect) == TYPE_DICTIONARY and effect.get("type") in PHASE_FORBIDDEN_EFFECTS:
				errors.append("%s : effet « %s » impossible sur soi-même" % [label, effect["type"]])
			elif typeof(effect) == TYPE_DICTIONARY and effect.get("type") == Spell.EFFECT_HEAL:
				errors.append("%s : %s" % [label, PHASE_NO_HEAL])
			else:
				on_self.append(effect)
		for error in Spell._validate_effects(on_self, true):
			errors.append("%s : %s" % [label, error])
	return errors


## Vrai si ces effets (ou ceux d'une glyphe ou d'un piège parmi eux) soignent.
static func _heals(effects: Array) -> bool:
	for effect: Variant in effects:
		if typeof(effect) != TYPE_DICTIONARY:
			continue
		if effect.get("type") == Spell.EFFECT_HEAL:
			return true
		if typeof(effect.get("effets")) == TYPE_ARRAY and _heals(effect["effets"]):
			return true
	return false


static func validate_voie(data: Dictionary, known_spells: Dictionary, known_items: Dictionary = {}) -> PackedStringArray:
	var errors := _validate_common(data, known_spells)
	if data.has("equipement_depart"):
		errors.append("« equipement_depart » n'existe plus : on commence sans équipement")
	var advanced: Variant = data.get("sorts_rang_2", {})
	if typeof(advanced) != TYPE_DICTIONARY:
		errors.append("« sorts_rang_2 » doit être un objet { id du sort : réputation qui le débloque }")
	else:
		for spell_id: Variant in advanced:
			if not known_spells.has(spell_id):
				errors.append("sort de rang II inconnu : %s" % str(spell_id))
			elif not Spell._is_int_at_least(advanced[spell_id], 0):
				errors.append("sort de rang II %s : la réputation doit être un entier positif ou nul" % str(spell_id))
			elif spell_id in data.get("sorts", []):
				errors.append("sort de rang II %s : déjà dans les sorts de rang I" % str(spell_id))
	var passive: Variant = data.get("passif", {})
	if typeof(passive) != TYPE_DICTIONARY or (not passive.is_empty() and (typeof(passive.get("id")) != TYPE_STRING
			or typeof(passive.get("nom")) != TYPE_STRING or passive.get("effet") not in CLASS_PASSIVES)):
		errors.append("« passif » doit être { id, nom, description, effet } avec un effet parmi %s" % str(CLASS_PASSIVES))
	return errors


## Effets de passif de classe gérés par le combat (GDD § 4.3 : un par classe, 5 rangs, débloqué à Apprenti).
const CLASS_PASSIVES := ["coup_en_traitre", "pacte_de_feu", "saint_paratonnerre", "point_de_mire", "rancune", "virtuose", "faire_la_quete",
	"temps_vole", "rabatteur"]


## Passif de la classe s'il est débloqué (palier Apprenti) avec `reputation_value`, sinon vide.
func class_passive(class_id: String, reputation_value: int) -> Dictionary:
	var passive: Dictionary = voies.get(class_id, {}).get("passif", {})
	return passive if reputation_value >= int(Character.REPUTATION_TIERS[1][0]) else {}


## Sorts d'une classe qui reçoivent des points de maîtrise : `class_spells`, puis ceux qu'ils créent
## (« creer_sort », Arcaniste).
func masterable_spells(class_id: String, reputation_value: int) -> Array[String]:
	var ids := class_spells(class_id, reputation_value)
	if not class_passive(class_id, reputation_value).is_empty():
		ids.append(class_passive(class_id, reputation_value)["id"])
	for spell_id in ids.duplicate():
		for created: Spell in spells[spell_id].create_effect().get("sorts", {}).values() if spells.has(spell_id) else []:
			if created.id not in ids:
				ids.append(created.id)
	return ids


## Sorts qu'une classe donne avec `reputation_value` de réputation (GDD § 5.1) : ceux de rang I, puis
## ceux de rang II débloqués (`sorts_rang_2` : id → réputation), dans l'ordre des données.
func class_spells(class_id: String, reputation_value: int) -> Array[String]:
	var ids: Array[String] = []
	var voie: Dictionary = voies.get(class_id, {})
	ids.assign(voie.get("sorts", []))
	var advanced: Dictionary = voie.get("sorts_rang_2", {})
	for spell_id: String in advanced:
		if reputation_value >= int(advanced[spell_id]):
			ids.append(spell_id)
	return ids


## Brumes de départ d'un personnage tout neuf (plus d'équipement de départ : demande de l'auteur
## du 29/10/2026, tout vient du butin, des marchands et des artisans).
func give_starting_kit(character: Character) -> void:
	character.inventory.ecus += STARTING_ECUS


## Paliers des monstres des groupes d'une carte (`monstres` ou `parmi`, variantes d'après boss
## comprises) : Vector2i(min, max), ou (0, 0) sans groupe.
func map_tier_range(map: GameMap) -> Vector2i:
	var result := Vector2i.ZERO
	for group: Dictionary in map.groups:
		for monster_id: Variant in group.get("monstres", group.get("parmi", [])):
			if monsters.has(monster_id):
				var tier := monster_tier(monster_id)
				result = Vector2i(tier, tier) if result == Vector2i.ZERO else Vector2i(mini(result.x, tier), maxi(result.y, tier))
	return result


## Palier d'un monstre (1 à `Forge.MAX_TIER`, 1 s'il est inconnu).
func monster_tier(monster_id: String) -> int:
	return int(monsters.get(monster_id, {}).get("palier", 1))


## Monstre prêt à combattre, ou `null` si l'id est inconnu. Ses caractéristiques sont fixes (plus de
## niveau, demande de l'auteur du 11/11/2026) ; son palier mesure sa menace (`Progression.difficulty`).
func create_monster(monster_id: String, fighter_id: String) -> Fighter:
	if not monsters.has(monster_id):
		return null
	var data: Dictionary = monsters[monster_id]
	var fighter := _create_fighter(data, fighter_id, str(data["nom"]), Fighter.TEAM_MONSTERS)
	fighter.tier = monster_tier(monster_id)
	fighter.ai = str(data.get("ia", "basique"))
	fighter.xp = int(data.get("xp", 0))
	for stat_name: String in MONSTER_STATS:
		fighter.stats[stat_name] = int(data["caracteristiques"].get(stat_name, 0))
	for stat_name: String in Fighter.COMBAT_STATS:
		if data["caracteristiques"].has(stat_name):
			fighter.combat_stats[stat_name] = int(data["caracteristiques"][stat_name])
	for element: String in data.get("resistances", {}):
		fighter.resistances[element] = int(data["resistances"][element])
	var alone: Dictionary = data.get("seul", {})
	for old: String in alone.get("remplace", {}):
		fighter.alone_spells[old] = spells[alone["remplace"][old]]
	fighter.alone_message = str(alone.get("message", ""))
	fighter.boss = bool(data.get("boss", false)) or not data.get("phases", []).is_empty()
	fighter.monture = data.get("monture", {}).duplicate()
	for phase: Dictionary in data.get("phases", []):
		var gained: Array[Spell] = []
		for spell_id: String in phase.get("sorts", []):
			gained.append(spells[spell_id])
		fighter.phases.append({"pv": int(phase["pv"]), "message": str(phase["message"]), "sorts": gained,
			"effets": Spell.normalized_effects(phase.get("effets", []))})
	return fighter


## Personnage joueur de la Voie donnée, ou `null` si elle est inconnue.
func create_player(voie_id: String, fighter_id: String, player_name: String) -> Fighter:
	if not voies.has(voie_id):
		return null
	return _create_fighter(voies[voie_id], fighter_id, player_name, Fighter.TEAM_PLAYERS)


## Passifs d'une race : le 1er (« passif »), puis « passifs_suivants » (GDD § 4.2).
func race_passives(race_id: String) -> Array:
	var race: Dictionary = races.get(race_id, {})
	return ([race["passif"]] if race.has("passif") else []) + race.get("passifs_suivants", [])


## Passif de race actif du personnage (`Character.race_passive`), le 1er s'il n'est pas débloqué.
func active_passive(character: Character) -> Dictionary:
	var passives := race_passives(character.race_id)
	var index := character.race_passive if character.race_passive < character.unlocked_race_passives() else 0
	return passives[index] if index < passives.size() else {}


## Effet de ce type du passif de race actif du personnage, {} sans.
func passive_effect(character: Character, effect_type: String) -> Dictionary:
	for effect: Dictionary in active_passive(character).get("effets", []):
		if effect.get("type") == effect_type:
			return effect
	return {}


## Valeur de l'effet de ce type du passif de race actif (`PASSIVE_EFFECTS`), 0 sans.
func passive_value(character: Character, effect_type: String) -> int:
	return int(passive_effect(character, effect_type).get("valeur", 0))


## Bonus en % de score à la forge et à l'infusion par ligne (Brique première de l'Arkhé).
func forge_boosts(character: Character) -> Dictionary:
	var brick := passive_effect(character, "brique_premiere") if character != null else {}
	return {} if brick.is_empty() else {"dommages_" + brick["element"]: int(brick["valeur"]), "resistance_" + brick["element"]: int(brick["valeur"])}


## Combattant d'un personnage joueur : Voie, caractéristiques, sort et passif de race.
func create_character_fighter(character: Character, fighter_id: String) -> Fighter:
	if not voies.has(character.voie_id):
		return null
	var fighter := _create_fighter(voies[character.voie_id], fighter_id, character.display_name, Fighter.TEAM_PLAYERS)
	# Sorts de la classe active : rang II débloqués par la réputation, rangs de maîtrise (GDD § 4.5).
	fighter.spells.clear()
	var class_ids := class_spells(character.voie_id, character.reputation())
	for spell_id in masterable_spells(character.voie_id, character.reputation()):
		if character.spell_rank(spell_id) > 0:
			fighter.masteries[spell_id] = character.spell_rank(spell_id)
		if spell_id in class_ids:
			fighter.spells.append(spells[spell_id].mastered(character.spell_rank(spell_id)))
	fighter.race = character.race_id
	fighter.tier = 0  # Un joueur n'a pas de palier de monstre (GDD § 4.5).
	for stat_name in Character.STATS:
		fighter.stats[stat_name] = character.stat(stat_name, self)
	fighter.max_hp = character.max_hp(self)
	fighter.hp = character.hp(self)  # Les PV perdus se gardent d'un combat à l'autre.
	# Initiative : base de la Voie + Force, Intelligence, Perception et Agilité + équipement.
	fighter.initiative = character.initiative(self)
	var race: Dictionary = races.get(character.race_id, {})
	if race.has("sort") and spells.has(race["sort"]):
		fighter.spells.append(spells[race["sort"]])
	fighter.range_bonus = passive_value(character, "portee")
	# Élevage (GDD § 10.3) : Apprivoiser tant qu'on a un licol ; bonus du palier d'éleveur et de la compétence.
	if character.inventory.quantity_of(Combat.TAME_ITEM) > 0 and spells.has(Combat.TAME_SPELL):
		fighter.spells.append(spells[Combat.TAME_SPELL])
	fighter.breeder_tier = Character.tier_index(character.job_reputation(Combat.TAME_JOB))
	fighter.tame_bonus = Combat.TAME_PER_TIER * Character.tier_index(character.job_reputation(Combat.TAME_JOB)) \
		+ roundi(Profession.skill_value(Combat.TAME_JOB, "apprivoisement", character.job_rank(Combat.TAME_JOB, "apprivoisement")))
	for effect_type: String in RACE_COMBAT_PASSIVES:
		fighter.passives[effect_type] = passive_value(character, effect_type)
	var passive := class_passive(character.voie_id, character.reputation())
	if not passive.is_empty():
		fighter.passives[passive["effet"]] = character.spell_rank(passive["id"]) + 1  # Rang + 1 (0 : pas de passif).
	# Équipement : bonus hors caractéristiques et attaque de l'arme.
	fighter.max_pa += character.extra("pa", self)
	fighter.pa = fighter.max_pa
	fighter.max_pm += character.extra("pm", self)
	fighter.pm = fighter.max_pm
	fighter.range_bonus += character.extra("portee", self)
	fighter.prospection = character.prospection(self)
	fighter.dommages = character.extra("dommages", self)
	fighter.crit_bonus = character.extra("critique", self)
	fighter.soins = character.extra("soins", self)
	for stat_name: String in Fighter.COMBAT_STATS:
		fighter.combat_stats[stat_name] = character.extra(stat_name, self) + passive_value(character, stat_name)
	for element: String in Spell.ELEMENTS:
		fighter.element_dommages[element] = character.extra("dommages_" + element, self)
		fighter.element_soins[element] = character.extra("soins_" + element, self)
		fighter.resistances[element] = mini(Fighter.MAX_RESISTANCE, int(fighter.resistances.get(element, 0)) + character.extra("resistance_" + element, self))
	for effect: Dictionary in active_passive(character).get("effets", []):
		if effect["type"] == "coeur_elementaire":  # Cœur élémentaire : % de dégâts (`Fighter.power`) et de résistance.
			fighter.passives["coeur_" + effect["element"]] = int(effect["valeur"])
			fighter.resistances[effect["element"]] = mini(Fighter.MAX_RESISTANCE, int(fighter.resistances.get(effect["element"], 0)) + int(effect["valeur"]))
		elif effect["type"] == "coeur_emballe":  # Cœur qui s'emballe : % de dégâts par cran (`Combat.SURGE`).
			fighter.passives["emballe_" + effect["element"]] = int(effect["valeur"])
	var weapon := character.inventory.equipped_entry("arme")
	if not weapon.is_empty() and items.has(weapon["objet"]):
		fighter.weapon = weapon["objet"]
		fighter.weapon_tier = int(weapon.get("forge", {}).get("palier", 0))
		fighter.weapon_bonus = weapon.get("forge", {}).get("bonus", {}).duplicate(true)
		fighter.spells.insert(0, Spell.from_dict(Item.weapon_spell_data(Item.entry_template(weapon, items))))
	return fighter


## Un joueur recréé d'après son profil (`Fighter.profile`), chez les autres joueurs de son combat ;
## `null` si sa Voie est inconnue.
func create_profile_fighter(profile: Dictionary, fighter_id: String) -> Fighter:
	var master := str(profile.get("maitre", ""))  # Un serviteur (Démoniste) n'a pas de Voie.
	if not voies.has(profile.get("voie", "")) and master.is_empty():
		return null
	var fighter := _create_fighter(voies.get(profile["voie"], {"id": profile["voie"], "caracteristiques": {"pv": 1, "pa": 0, "pm": 0},
		"sorts": []}), fighter_id, str(profile["nom"]), Fighter.TEAM_PLAYERS)
	fighter.master = master
	fighter.race = str(profile["race"])
	fighter.stats = (profile["caracs"] as Dictionary).duplicate()
	fighter.max_hp = int(profile["pv_max"])
	fighter.hp = fighter.max_hp
	fighter.max_pa = int(profile["pa"])
	fighter.pa = fighter.max_pa
	fighter.max_pm = int(profile["pm"])
	fighter.pm = fighter.max_pm
	fighter.initiative = int(profile["initiative"])
	fighter.range_bonus = int(profile["portee"])
	fighter.prospection = int(profile["prospection"])
	fighter.dommages = int(profile["dommages"])
	fighter.crit_bonus = int(profile["critique"])
	fighter.resistances = (profile["resistances"] as Dictionary).duplicate()
	fighter.element_dommages = (profile.get("dommages_elements", {}) as Dictionary).duplicate()
	fighter.soins = int(profile.get("soins", 0))
	fighter.element_soins = (profile.get("soins_elements", {}) as Dictionary).duplicate()
	fighter.combat_stats = (profile.get("stats_combat", {}) as Dictionary).duplicate()
	fighter.passives = (profile.get("passifs", {}) as Dictionary).duplicate()
	fighter.spells.clear()
	var ranks: Dictionary = profile.get("maitrises", {})
	for spell_id: String in profile["sorts"]:
		if spells.has(spell_id):
			fighter.spells.append(spells[spell_id].mastered(int(ranks.get(spell_id, 0))))
	fighter.masteries = ranks.duplicate()
	fighter.weapon = str(profile.get("arme", ""))
	fighter.weapon_tier = int(profile.get("palier_arme", 0))
	fighter.weapon_bonus = (profile.get("bonus_arme", {}) as Dictionary).duplicate(true)
	if items.has(fighter.weapon):
		var forged := {"forge": {"nom": items[fighter.weapon]["nom"], "artisan": "", "palier": fighter.weapon_tier, "bonus": fighter.weapon_bonus}} if fighter.weapon_tier > 0 else {}
		fighter.spells.insert(0, Spell.from_dict(Item.weapon_spell_data(Item.entry_template(forged.merged({"objet": fighter.weapon}), items))))
	return fighter


func _create_fighter(data: Dictionary, fighter_id: String, fighter_name: String, team: int) -> Fighter:
	var fighter := Fighter.new()
	fighter.id = fighter_id
	fighter.display_name = fighter_name
	fighter.team = team
	fighter.kind = data["id"]
	var stats: Dictionary = data["caracteristiques"]
	fighter.max_hp = int(stats["pv"])
	fighter.hp = fighter.max_hp
	fighter.max_pa = int(stats["pa"])
	fighter.pa = fighter.max_pa
	fighter.max_pm = int(stats["pm"])
	fighter.pm = fighter.max_pm
	fighter.initiative = int(stats.get("initiative", 0))
	for spell_id: String in data["sorts"]:
		fighter.spells.append(spells[spell_id])
	return fighter


static func _validate_common(data: Dictionary, known_spells: Dictionary) -> PackedStringArray:
	var errors: PackedStringArray = []
	if typeof(data.get("id")) != TYPE_STRING or str(data.get("id")).is_empty():
		errors.append("« id » doit être un texte non vide")
	if typeof(data.get("nom")) != TYPE_STRING:
		errors.append("« nom » doit être un texte")
	var stats: Variant = data.get("caracteristiques")
	if typeof(stats) != TYPE_DICTIONARY:
		errors.append("« caracteristiques » doit être un objet { pv, pa, pm, initiative }")
	else:
		if not Spell._is_int_at_least(stats.get("pv"), 1):
			errors.append("« caracteristiques.pv » doit être un entier ≥ 1")
		for key in ["pa", "pm"]:
			if not Spell._is_int_at_least(stats.get(key), 0):
				errors.append("« caracteristiques.%s » doit être un entier ≥ 0" % key)
		if not Spell._is_int_at_least(stats.get("initiative", 0), 0):
			errors.append("« caracteristiques.initiative » doit être un entier ≥ 0")
	var spell_ids: Variant = data.get("sorts")
	if typeof(spell_ids) != TYPE_ARRAY or spell_ids.is_empty():
		errors.append("« sorts » doit être une liste non vide d'identifiants de sorts")
	else:
		for spell_id: Variant in spell_ids:
			if not known_spells.has(spell_id):
				errors.append("sort inconnu : %s" % str(spell_id))
	return errors


static func _read_folder(dir_path: String) -> Array:
	var result: Array = []
	for path in DataLoader.list_json(dir_path):
		var data: Variant = DataLoader.load_json(path)
		if data != null:
			result.append(data)
	return result


## Affiche les erreurs éventuelles ; vrai si l'élément est valide.
## Relie les combinaisons d'un effet « creer_sort » à leurs sorts (`effet.sorts` : clé → Spell).
func _link_created_spells(spell: Spell) -> PackedStringArray:
	var errors: PackedStringArray = []
	var effect := spell.create_effect()
	if effect.is_empty():
		return errors
	var linked := {}
	for key: String in effect["combinaisons"]:
		var created: Spell = spells.get(effect["combinaisons"][key])
		if created == null:
			errors.append("creer_sort : sort inconnu pour %s : %s" % [key, effect["combinaisons"][key]])
		elif not created.create_effect().is_empty():
			errors.append("creer_sort : le sort %s crée lui-même un sort" % created.id)
		else:
			linked[key] = created
	effect["sorts"] = linked
	return errors


## Relie les sorts d'un serviteur d'un effet « invocation » (`serviteur.liens`, et `liens_rang_5` : ceux du rang 5).
func _link_servant_spells(spell: Spell) -> PackedStringArray:
	var errors: PackedStringArray = []
	var effect := spell.effect_of(Spell.EFFECT_SUMMON)
	for key: String in ["sorts", "sorts_rang_5"] if not effect.is_empty() else []:
		var linked: Array[Spell] = []
		for spell_id: String in effect["serviteur"].get(key, []):
			if spells.has(spell_id):
				linked.append(spells[spell_id])
			else:
				errors.append("invocation : sort de serviteur inconnu : %s" % spell_id)
		effect["serviteur"]["liens" if key == "sorts" else "liens_rang_5"] = linked
	return errors


static func _report(kind: String, raw: Variant, errors: PackedStringArray) -> bool:
	if errors.is_empty():
		return true
	var label := str(raw.get("id", "?")) if typeof(raw) == TYPE_DICTIONARY else "?"
	push_error("%s « %s » invalide :\n- %s" % [kind, label, "\n- ".join(errors)])
	return false
