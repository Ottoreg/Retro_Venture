class_name Mount
extends RefCounted
## Monture dressée (GDD § 10.3, lot 5 de docs/design/elevage/etapes.md) : objet `monture` porté à l'emplacement `monture`,
## son état dans le champ `monture` de l'entrée d'inventaire : espece, robe, sexe, docilite, nature (« » tant qu'elle
## n'est pas choisie), points, energie. Son bonus (`bonus`) est rangé dans les `jets` de l'entrée par `refresh` : il compte
## comme celui d'un équipement. Valeurs provisoires.

const SLOT := "monture"
const NATURES := ["offensive", "defensive"]
## Éléments d'une robe d'ampa ou d'une espèce à élément unique (lot 6).
const ELEMENTS := {"brun": ["flamme", "tempete"], "ocre": ["flamme", "acier"], "roux": ["flamme", "givre"], "cramoisi": ["acier", "givre"],
	"stratos": ["acier", "tempete"], "empire": ["tempete", "givre"], "loup": ["tempete"], "cerf": ["givre"], "grouilleur": ["flamme"], "olifant": ["acier"]}
## Onyx et Cristal : [PA ou PM gardés, bonus offensif, bonus défensif].
const RARE := {"onyx": ["pm", "degats_spectraux", "reduction_degats"], "cristal": ["pa", "degats_devastateurs", "epines_brutes"]}
## Au palier 5, partagés entre les éléments : points de caractéristique (offensive), % de résistance (défensive), % ou points d'Onyx et de Cristal.
const STAT_TOTAL := 80
const RESISTANCE_TOTAL := 20
const RARE_TOTAL := 10
## Points pour atteindre les paliers 1 à 5 (20, 40, 60, 80, 100 % du bonus) ; plus rien après le dernier.
const TIERS := [100, 300, 600, 1000, 1500]
## Points par palier de monstre vaincu, quand la monture est portée pendant un combat gagné.
const POINTS_PER_TIER := 2
const ENERGY_MAX := 100
const ENERGY_PER_FIGHT := 5


static func tier(mount: Dictionary) -> int:
	return TIERS.filter(func(top: int) -> bool: return int(mount.get("points", 0)) >= top).size()


static func elements(mount: Dictionary) -> Array:
	return ELEMENTS.get(mount.get("robe", ""), ELEMENTS.get(mount.get("espece", ""), []))


## Bonus donné au cavalier : rien sans nature, sans énergie ou au palier 0.
static func bonus(mount: Dictionary) -> Dictionary:
	var share := tier(mount) / float(TIERS.size())
	var offensive: bool = mount.get("nature", "") == NATURES[0]
	if not mount.get("nature", "") in NATURES or int(mount.get("energie", ENERGY_MAX)) <= 0 or share == 0.0:
		return {}
	var found := {}
	for element: String in elements(mount):
		found[Fighter.ELEMENT_STATS[element] if offensive else "resistance_" + element] = roundi((STAT_TOTAL if offensive else RESISTANCE_TOTAL) * share / elements(mount).size())
	var rare: Array = RARE.get(mount.get("robe", ""), [])
	if not rare.is_empty():
		found[rare[0]] = roundi(share)
		found[rare[1] if offensive else rare[2]] = roundi(RARE_TOTAL * share)
	return found.keys().filter(func(stat: String) -> bool: return found[stat] > 0).reduce(func(kept: Dictionary, stat: String) -> Dictionary:
		kept[stat] = found[stat]
		return kept, {})


## Range le bonus de la monture dans les jets de son entrée d'inventaire.
static func refresh(entry: Dictionary) -> void:
	entry["jets"] = bonus(entry["monture"])


## Après un combat où elle était portée : de l'énergie en moins, des points en plus s'il est gagné (`monster_tiers` : paliers des vaincus).
static func after_fight(entry: Dictionary, won: bool, monster_tiers: Array) -> void:
	var mount: Dictionary = entry["monture"]
	mount["energie"] = maxi(0, int(mount.get("energie", ENERGY_MAX)) - ENERGY_PER_FIGHT)
	if won:
		mount["points"] = mini(TIERS[-1], int(mount.get("points", 0)) + POINTS_PER_TIER * monster_tiers.reduce(func(sum: int, t: int) -> int: return sum + t, 0))
	refresh(entry)
