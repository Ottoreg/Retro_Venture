class_name Fighter
extends RefCounted
## Un combattant : personnage joueur ou monstre.

const TEAM_PLAYERS := 0
const TEAM_MONSTERS := 1

var id: String
var display_name: String
var team: int
## Identifiant du monstre ou de la Voie, pour l'affichage.
var kind: String
## Palier d'un monstre (1 à 5, sa menace) ; 0 pour un joueur.
var tier: int = 1
var cell: Vector2i
var max_hp: int
var hp: int
var max_pa: int
var pa: int
var max_pm: int
var pm: int
var initiative: int
## Résistance en % par élément (négatif = faiblesse).
var resistances: Dictionary = {}
var spells: Array[Spell] = []
## Comportement d'IA ; vide pour un combattant contrôlé par un joueur.
var ai: String = ""
## XP rapportée par ce combattant quand il est vaincu.
var xp: int = 0
## Race (personnages joueurs), pour l'affichage.
var race: String = ""
## Caractéristiques : vitalite, force, intelligence, perception, agilite.
var stats: Dictionary = {}
## Portée supplémentaire des sorts à distance (passif de race, équipement…).
var range_bonus: int = 0
## Passif de race en combat : « reduction_melee » (% de dégâts reçus au contact), « deja_mort » (survit une fois à 1 PV),
## « sporee » (poison Impie au frappeur au contact, `Combat._spores`), et ceux de `GameData.RACE_COMBAT_PASSIVES`.
var passives: Dictionary = {}
## Passifs de race : dernier ennemi qui l'a frappé (Rancunier), a marché pendant son tour (Repousse).
var grudge := ""
var walked := false
## PM retirés pour le prochain tour (effet « retrait_pm »).
var pm_malus: int = 0
## Prospection (joueurs) : augmente les chances de butin.
var prospection: int = 100
## Dommages : dégâts bruts ajoutés à chaque ligne de dégâts, sans élément ni résistance.
var dommages: int = 0
## Dommages par élément de base (équipement) : ajoutés aux dégâts de cet élément.
var element_dommages: Dictionary = {}
## Soins en plus de chaque soin (équipement), et par élément.
var soins: int = 0
var element_soins: Dictionary = {}
## Statistiques de combat (`COMBAT_STATS`) : équipement d'un joueur, « caracteristiques » d'un monstre.
var combat_stats: Dictionary = {}
## Bouclier : points de dégâts absorbés avant les PV, jusqu'au début de son prochain tour.
var shield: int = 0
## Qui a posé le bouclier, pour la pratique (`Combat.practice`) : { lanceur: id, pa } ; vide sans
## bouclier d'un joueur. Le lanceur progresse quand il absorbe des dégâts.
var shield_credit: Dictionary = {}
## Chance de coup critique en plus (en %, équipement).
var crit_bonus: int = 0
## États en cours (bonus, malus, poisons, états nommés) : { type, carac, element, valeur, min, max,
## tours, sort, lanceur, etat (états nommés) }. `tours` : fins de tour de ce combattant avant que l'état ne tombe.
var states: Array[Dictionary] = []
## Rangs de maîtrise des sorts (joueurs, id → rang ≥ 1), pour son profil (GDD § 4.5).
var masteries: Dictionary = {}
## Arme portée (id de l'objet, joueurs) : son attaque est le premier sort.
var weapon := ""
## Palier d'une arme forgée (0 : arme prédéfinie), pour recréer son attaque (`profile`).
var weapon_tier := 0
## Lignes d'une arme forgée, qui décident de l'élément de son attaque (`Forge.scaled_attack`).
var weapon_bonus: Dictionary = {}
## Phases pas encore déclenchées (monstres), dans l'ordre : { pv: int (% des PV max), message: String,
## sorts: Array[Spell], effets: Array[Dictionary] } (voir `Combat._check_phases`).
var phases: Array[Dictionary] = []
## Sorts remplacés quand il n'a plus d'allié en vie (monstres, champ « seul ») : id → Spell, et le message.
var alone_spells: Dictionary = {}
var alone_message := ""

## États élémentaires (Arcaniste) : éléments dans l'ordre où ils ont été pris, `ELEMENT_STATE_MAX` au
## plus (le plus ancien part quand un nouveau arrive). Permanents pour le combat, jamais retirés.
var element_states: Array[String] = []
## Sorts créés par « creer_sort » (ids, du plus ancien au plus récent), `created_slots()` au plus, à
## leur rang de maîtrise : ils sont dans `spells` ; un nouveau sort créé chasse le plus ancien.
var created_spells: Array[String] = []
## Arcaniste : dernier sort créé lancé (passif « Virtuose ») ; PA de moins au 1er lancer de sorts créés (id → PA, Écho arcanique).
var last_created := ""
var created_discounts: Dictionary = {}

## Ombre (GDD § 4.3) : dans le Monde des ombres ; dernière case où l'adversaire l'a vu (invisible ou dans les
## ombres, l'IA la cherche là) ; tours de « coup en traître » après une sortie d'invisibilité ou des ombres
## (passif de classe `coup_en_traitre` : rang + 1) et 1 PA de moins à son prochain sort pendant ce temps (rang 3).
var shadow := false
var last_seen := NO_CELL
var ambush := 0
var ambush_discount := false
## Démoniste (GDD § 4.3) : id du maître d'un serviteur invoqué ("" sinon). Le joueur du maître le contrôle.
var master := ""
## Guerrier (GDD § 4.3) : PV perdus pas encore comptés en crans de Rancune, PV payés ce tour (« cout_pv »), et prochain coup
## de mêlée critique (passif au rang 5, au dernier cran).
var rage_hp := 0
var hp_paid := 0
var rage_crit := false
## Boss ou mini-boss (monstre « boss » ou à phases) : à moitié provoqué, jamais assommé (perd des PA à la place).
var boss := false
## Élevage (GDD § 10.3) : espèce et robe d'un monstre apprivoisable (champ « monture », jamais une élite ni un boss) ;
## vrai une fois apprivoisé (sorti du combat sans son butin) ; bonus d'apprivoisement en % du joueur (palier d'éleveur, compétence).
var monture := {}
var tamed := false
var tame_bonus := 0
## Palier d'éleveur du joueur (0 = Inconnu) : certaines montures en demandent un (`palier_eleveur` du champ `monture`).
var breeder_tier := 0
## Chronomancien (GDD § 4.3) : cases et PV au début de ses `PAST_TURNS` derniers tours (le plus récent en tête),
## manipulations temporelles subies dans le combat, PA en plus au début de son prochain tour (« Temps volé », rang 3).
var past_cells: Array[Vector2i] = []
var past_hp: Array[int] = []
var manipulations := 0
var pa_next := 0
const PAST_TURNS := 3

const NO_CELL := Vector2i(-99999, -99999)
const ELEMENT_STATE_MAX := 3
## Emplacements de sorts créés dans la barre.
const CREATED_SPELL_SLOTS := 2
## Bonus de dégâts (en %) de chaque état élémentaire dans son élément.
const ELEMENT_STATE_BONUS := 4
## Myrmidon : % de résistance à chaque élément par cran de Blindage, crans au plus.
const ARMOR_RESISTANCE := 4
const ARMOR_MAX := 5
## Guerrier : crans de Rancune (état « rancune », tout le combat) : un par `RAGE_PER_HP` PV perdus, +`RAGE_BONUS` % de
## dégâts par cran ; crans au plus selon le rang du passif (0 à 5).
const RAGE := "rancune"
const RAGE_PER_HP := 5
const RAGE_BONUS := 3
const RAGE_MAX := [5, 5, 6, 8, 9, 10]
## Arcaniste : passif « Virtuose » (crans de Virtuosité, 3 au plus, % de dégâts par cran : 2 + rang + 1), Fusion arcanique
## gratuite à 3 crans au rang 3.
const VIRTUOSO := "virtuose"
const VIRTUOSITY := "virtuosite"
const VIRTUOSITY_MAX := 3
## Arkhé : crans de « Cœur qui s'emballe » (passif de race, % de dégâts de son élément par cran, tout le combat).
const HEART := "coeur_emballe"
const HEART_MAX := 5
const FUSION := "arcaniste_creer_un_sort"

## Statistiques de combat (GDD § 4.4, § 7.2, § 10.4) : tacle, fuite, retraits de PA / PM (infligés et esquivés),
## réduction de dégâts fixe, % de dommages de mêlée (finaux), dégâts spectraux et dévastateurs (% et fixes),
## épines brutes et de chaque élément (% et fixes).
const THORN_KINDS := ["brutes", "acier", "flamme", "givre", "tempete", "sacre", "impie"]
const COMBAT_STATS := ["tacle", "fuite", "retrait_pa", "retrait_pm", "reduction_degats", "dommages_melee",
	"degats_spectraux", "degats_spectraux_fixes", "degats_devastateurs", "degats_devastateurs_fixes",
	"epines_brutes", "epines_brutes_fixes", "epines_acier", "epines_acier_fixes", "epines_flamme", "epines_flamme_fixes",
	"epines_givre", "epines_givre_fixes", "epines_tempete", "epines_tempete_fixes", "epines_sacre", "epines_sacre_fixes",
	"epines_impie", "epines_impie_fixes"]

## Caractéristique qui augmente les dégâts de chaque élément.
const ELEMENT_STATS := {"acier": "force", "flamme": "intelligence", "givre": "perception", "tempete": "agilite"}

var _casts_this_turn: Dictionary = {}
var _cooldowns: Dictionary = {}


func is_alive() -> bool:
	return hp > 0


func is_ai() -> bool:
	return not ai.is_empty()


## Id du joueur qui le contrôle : son maître pour un serviteur.
func controller() -> String:
	return master if not master.is_empty() else id


func get_spell(spell_id: String) -> Spell:
	for spell in spells:
		if spell.id == spell_id:
			return spell.attuned(element_states)
	return null


## Résistance d'un joueur par élément venue de son équipement : 60 % au plus (demande de l'auteur du
## 03/11/2026 ; les monstres et les effets de combat n'ont pas de plafond).
const MAX_RESISTANCE := 60
## Résistance en % à un élément. Pour un élément composé (Sacré, Impie) : la moyenne des résistances
## aux deux éléments de base, plus sa résistance propre (10 % Flamme, 5 % Acier, 5 % Sacré : 12,5 %).
func resistance(element: String) -> float:
	var bases: Array = Spell.COMPOSITE_ELEMENTS.get(element, [])
	var own := float(resistances.get(element, 0)) + modifier("resistance", element) + (0 if not bases.is_empty() else ARMOR_RESISTANCE * stacks(Spell.EFFECT_ARMOR))
	return own if bases.is_empty() else (resistance(bases[0]) + resistance(bases[1])) / 2.0 + own


func stat(stat_name: String) -> int:
	return int(stats.get(stat_name, 0)) + modifier(stat_name)


## Somme des bonus moins les malus en cours sur cette caractéristique (`element` pour les résistances).
func modifier(carac: String, element := "") -> int:
	var total := 0
	for state in states:
		if state.get("carac") == carac and (carac != "resistance" or state.get("element") == element):
			total += int(state["valeur"]) * (1 if state["type"] == Spell.EFFECT_BONUS else -1 if state["type"] == Spell.EFFECT_MALUS else 0)
	return total


## Statistique de combat (`COMBAT_STATS`) : base et états.
func combat_stat(stat_name: String) -> int:
	return int(combat_stats.get(stat_name, 0)) + modifier(stat_name)


## Tacle et fuite : un point par 10 d'Agilité, plus la statistique (GDD § 7.2).
func tackle() -> int:  # Brute (passif de l'Orc) : % de tacle en plus.
	return (maxi(0, stat("agilite")) / 10 + combat_stat("tacle")) * (100 + int(passives.get("tacle_pourcent", 0))) / 100


func escape() -> int:
	return maxi(0, stat("agilite")) / 10 + combat_stat("fuite")


## Crans d'un état cumulable (Blindage, Gelures : un seul état, sa `valeur`).
func stacks(type: String) -> int:
	for state in states:
		if state["type"] == type:
			return int(state["valeur"])
	return 0


## État nommé `state_name` (vide s'il ne le porte pas).
func named_state(state_name: String) -> Dictionary:
	for state in states:
		if state["type"] == Spell.EFFECT_STATE and state.get("etat") == state_name:
			return state
	return {}


## Porte-t-il l'état nommé `state_name` (voir `Spell.NAMED_STATES`) ?
func has_state(state_name: String) -> bool:
	for state in states:
		if state["type"] == Spell.EFFECT_STATE and state.get("etat") == state_name:
			return true
	return false


## Portée en plus des sorts à distance : passif, équipement et états.
func total_range_bonus() -> int:
	return range_bonus + modifier("portee")


## Dommages : équipement et états (jamais négatifs).
func total_dommages() -> int:
	return maxi(0, dommages + modifier("dommages"))


## Dommages d'un élément (équipement) ; pour un élément composé, la moyenne de ses deux éléments plus les siens.
func element_damage(element: String) -> int:
	return _element_bonus(element_dommages, element)


## Soins d'un élément (équipement), même règle que les dommages, plus les soins neutres.
func total_heal_bonus(element: String) -> int:
	return soins + _element_bonus(element_soins, element)


static func _element_bonus(values: Dictionary, element: String) -> int:
	var bases: Array = Spell.COMPOSITE_ELEMENTS.get(element, [])
	return int(values.get(element, 0)) if bases.is_empty() else \
		roundi((int(values.get(bases[0], 0)) + int(values.get(bases[1], 0))) / 2.0) + int(values.get(element, 0))


## Chance de coup critique en plus : équipement et états.
func total_crit_bonus() -> int:
	return crit_bonus + modifier("critique")


## PA et PM qu'il aura au début de son prochain tour.
func next_turn_pa() -> int:
	return maxi(0, max_pa + modifier("pa"))


func next_turn_pm() -> int:
	return maxi(0, max_pm - pm_malus + modifier("pm"))


## Bonus en % des dégâts de cet élément : 1 % par point de la caractéristique associée ; pour un élément
## composé, de chacune des deux (Sacré : Force + Intelligence ; Impie : Agilité + Perception).
func power(element: String) -> int:
	if Spell.COMPOSITE_ELEMENTS.has(element):
		var bases: Array = Spell.COMPOSITE_ELEMENTS[element]
		return power(bases[0]) + power(bases[1])
	return stat(ELEMENT_STATS.get(element, "")) + state_bonus() * element_states.count(element) + int(passives.get("coeur_" + element, 0)) \
		+ int(passives.get("emballe_" + element, 0)) * stacks(HEART)


## Bonus en % de chaque état élémentaire : `ELEMENT_STATE_BONUS`, plus les rangs de maîtrise des sorts.
func state_bonus() -> int:
	var total := ELEMENT_STATE_BONUS
	for spell in spells:
		total += spell.state_bonus
	return total


## Places de sorts créés : `CREATED_SPELL_SLOTS`, plus les rangs de maîtrise des sorts.
func created_slots() -> int:
	var total := CREATED_SPELL_SLOTS
	for spell in spells:
		total += spell.created_slots
	return total


## Prend un état élémentaire (le plus ancien part au-delà de `ELEMENT_STATE_MAX`).
func add_element_state(element: String) -> void:
	element_states.append(element)
	while element_states.size() > ELEMENT_STATE_MAX:
		element_states.remove_at(0)


## Ajoute `spell` aux sorts créés ; renvoie l'id du sort chassé pour lui faire de la place ("" si
## aucun). Un sort déjà créé redevient simplement le plus récent.
func add_created_spell(spell: Spell) -> String:
	spell = spell.mastered(int(masteries.get(spell.id, 0)))
	if spell.id in created_spells:
		created_spells.erase(spell.id)
		created_spells.append(spell.id)
		return ""
	var removed := ""
	if created_spells.size() >= created_slots():
		removed = created_spells.pop_front()
		spells.erase(get_spell(removed))
	created_spells.append(spell.id)
	spells.append(spell)
	return removed


func start_turn() -> void:
	shield = 0
	shield_credit = {}
	pa = next_turn_pa() + pa_next
	pa_next = 0
	past_cells.push_front(cell)
	past_hp.push_front(hp)
	past_cells.resize(mini(past_cells.size(), PAST_TURNS))
	past_hp.resize(mini(past_hp.size(), PAST_TURNS))
	pm = next_turn_pm()
	pm_malus = 0
	hp_paid = 0
	_casts_this_turn.clear()
	for spell_id: String in _cooldowns.keys():
		_cooldowns[spell_id] -= 1
		if _cooldowns[spell_id] <= 0:
			_cooldowns.erase(spell_id)


## Fin de son tour : chaque état perd un tour ; renvoie vrai si au moins un état est tombé.
func end_turn() -> bool:
	var kept: Array[Dictionary] = []
	for state in states:
		state["tours"] = int(state["tours"]) - 1
		if int(state["tours"]) > 0:
			kept.append(state)
	var changed := kept.size() != states.size()
	states = kept
	return changed


## États pour l'affichage : { type, carac, element, valeur, tours, sort }.
func states_snapshot() -> Array:
	var result: Array = []
	for state in states:
		result.append({"type": state["type"], "carac": state.get("carac", ""), "element": state.get("element", ""),
			"valeur": state.get("valeur", 0), "min": state.get("min", 0), "max": state.get("max", 0),
			"tours": state["tours"], "sort": state.get("sort", ""), "etat": state.get("etat", ""), "delai": state.get("delai", 0)})
	return result


## Raison pour laquelle le sort ne peut pas être lancé maintenant (vide si possible).
## Nombre de fois que le sort a été lancé ce tour.
func cast_count(spell: Spell) -> int:
	return int(_casts_this_turn.get(spell.id, 0))


## Coût en PA du sort, moins le PA du coup en traître (rang 3 du passif de l'Ombre) et la remise d'un sort créé par Écho
## arcanique ; Fusion arcanique gratuite à 3 crans de Virtuosité (rang 3 du passif de l'Arcaniste).
func spell_cost(spell: Spell) -> int:
	if spell.id == FUSION and int(passives.get(VIRTUOSO, 0)) >= 4 and stacks(VIRTUOSITY) >= VIRTUOSITY_MAX:
		return 0
	return maxi(0, spell.pa_cost - int(ambush_discount) - int(created_discounts.get(spell.id, 0)))


func is_invisible() -> bool:
	return has_state(Spell.STATE_INVISIBLE)


## PV payés pour lancer le sort (« cout_pv » : % des PV max, au moins 1).
func hp_cost(spell: Spell) -> int:
	return 0 if spell.hp_cost == 0 else maxi(1, roundi(max_hp * spell.hp_cost / 100.0))


func cast_blocker(spell: Spell) -> String:
	if spell_cost(spell) > pa:
		return Protocol.REASON_NOT_ENOUGH_PA
	if hp_cost(spell) >= hp and hp_cost(spell) > 0:
		return Protocol.REASON_NOT_ENOUGH_HP
	if spell.hp_threshold > 0 and hp * 100 >= spell.hp_threshold * max_hp:
		return Protocol.REASON_HP_TOO_HIGH
	if spell.casts_per_turn > 0 and cast_count(spell) >= spell.casts_per_turn:
		return Protocol.REASON_SPELL_LIMIT
	if _cooldowns.has(spell.id):
		return Protocol.REASON_SPELL_COOLDOWN
	return ""


func register_cast(spell: Spell) -> void:
	pa -= spell_cost(spell)
	ambush_discount = false
	created_discounts.erase(spell.id)
	_casts_this_turn[spell.id] = int(_casts_this_turn.get(spell.id, 0)) + 1
	if spell.cooldown > 0:
		_cooldowns[spell.id] = spell.cooldown


## Tours restants avant de pouvoir relancer le sort (0 si disponible).
func cooldown_of(spell: Spell) -> int:
	return int(_cooldowns.get(spell.id, 0))


## Instantané envoyé au client dans les événements.
func to_dict() -> Dictionary:
	return {
		"id": id,
		"nom": display_name,
		"equipe": team,
		"type": kind,
		"palier": tier,
		"race": race,
		"case": cell,
		"pv": hp,
		"pv_max": max_hp,
		"pa": max_pa,
		"pm": max_pm,
		"initiative": initiative,
		"ia": is_ai(),
		"maitre": master,
	}


## Ce qu'il faut pour recréer un joueur chez les autres joueurs de son combat (copie de leur client,
## `GameData.create_profile_fighter`) : ses valeurs de départ, sans son inventaire.
func profile() -> Dictionary:
	var spell_ids: Array = []
	for i in spells.size():
		if (i == 0 and not weapon.is_empty()) or spells[i].id in created_spells:
			continue
		spell_ids.append(spells[i].id)
	return {"voie": kind, "nom": display_name, "race": race, "caracs": stats.duplicate(),
		"pv_max": max_hp, "pa": max_pa, "pm": max_pm, "initiative": initiative, "portee": range_bonus,
		"prospection": prospection, "dommages": dommages, "critique": crit_bonus, "resistances": resistances.duplicate(),
		"dommages_elements": element_dommages.duplicate(), "soins": soins, "soins_elements": element_soins.duplicate(),
		"stats_combat": combat_stats.duplicate(), "passifs": passives.duplicate(), "sorts": spell_ids, "maitrises": masteries.duplicate(), "arme": weapon, "palier_arme": weapon_tier, "bonus_arme": weapon_bonus.duplicate(true), "maitre": master}


## État complet du combattant pour la copie d'un client (voir `Combat.snapshot`) : ce qui change
## pendant le combat, le reste se recrée d'après les données (`restore`).
func snapshot() -> Dictionary:
	return {
		"id": id,
		"type": kind,
		"equipe": team,
		"palier": tier,
		"ia": is_ai(),
		"case": cell,
		"pv": hp,
		"pa": pa,
		"pm": pm,
		"pm_malus": pm_malus,
		"bouclier": shield,
		"etats": states.duplicate(true),
		"phases": phases.size(),
		"etats_elementaires": element_states.duplicate(),
		"sorts_crees": created_spells.duplicate(),
		"recharges": _cooldowns.duplicate(),
		"lances": _casts_this_turn.duplicate(),
		"ombres": shadow,
		"vu": [last_seen.x, last_seen.y],
		"traitre": [ambush, ambush_discount],
		"rancune": [rage_hp, hp_paid, rage_crit],
		"arcaniste": [last_created, created_discounts.duplicate()],
		"temps": {"cases": past_cells.map(func(c: Vector2i) -> Array: return [c.x, c.y]), "pv": past_hp.duplicate(),
			"manipulations": manipulations, "pa": pa_next},
	}


## Reprend l'état d'un instantané (voir `snapshot`) sur un combattant recréé d'après les données :
## phases passées (et leurs sorts appris), sorts créés, états, recharges.
func restore(saved: Dictionary) -> void:
	cell = saved["case"]
	hp = int(saved["pv"])
	pa = int(saved["pa"])
	pm = int(saved["pm"])
	pm_malus = int(saved["pm_malus"])
	shield = int(saved["bouclier"])
	states.assign(saved["etats"])
	while phases.size() > int(saved["phases"]):
		for spell: Spell in phases.pop_front()["sorts"]:
			if get_spell(spell.id) == null:
				spells.append(spell)
	element_states.assign(saved["etats_elementaires"])
	for spell_id: String in saved["sorts_crees"]:
		for source in spells.duplicate():
			var created: Spell = null
			for candidate: Spell in source.create_effect().get("sorts", {}).values():
				if candidate.id == spell_id:
					created = candidate
			if created != null and spell_id not in created_spells:
				add_created_spell(created)
	shadow = bool(saved.get("ombres", false))
	var seen: Array = saved.get("vu", [NO_CELL.x, NO_CELL.y])
	last_seen = Vector2i(int(seen[0]), int(seen[1]))
	ambush = int(saved.get("traitre", [0, false])[0])
	ambush_discount = bool(saved.get("traitre", [0, false])[1])
	var rage: Array = saved.get("rancune", [0, 0, false])
	rage_hp = int(rage[0])
	hp_paid = int(rage[1])
	rage_crit = bool(rage[2])
	last_created = str(saved.get("arcaniste", ["", {}])[0])
	created_discounts = saved.get("arcaniste", ["", {}])[1].duplicate()
	var time: Dictionary = saved.get("temps", {})
	past_cells.assign(time.get("cases", []).map(func(c: Variant) -> Vector2i: return Vector2i(int(c[0]), int(c[1]))))
	past_hp.assign(time.get("pv", []).map(func(value: Variant) -> int: return int(value)))
	manipulations = int(time.get("manipulations", 0))
	pa_next = int(time.get("pa", 0))
	_cooldowns = saved["recharges"].duplicate()
	_casts_this_turn = saved["lances"].duplicate()
