class_name Paddock
extends RefCounted
## Enclos de l'éleveur (GDD § 10.3, lot 4 de docs/design/elevage/etapes.md), ouvert par le garçon d'enclos des Courses
## d'Ampas : on y laisse une monture sauvage, qui se dresse en temps réel (horloge `World.wall_clock`, le temps passé
## hors ligne compte). Les objets d'élevage posés accélèrent le dressage ; une monture dressée ressort prête à monter,
## avec du fumier. L'état est gardé dans le métier d'éleveur du personnage (`enclos`). Valeurs provisoires.

const JOB := "eleveur"
## Places à Inconnu, une de plus par palier d'éleveur.
const PLACES := 2
## Dressage d'une monture de docilité 100, en secondes ; deux fois plus long à docilité 0.
const TRAIN_BASE := 3600.0
## Objets d'élevage, posés une fois pour toutes : chacun retire `TOOL_BONUS` % au dressage.
const TOOLS := ["mangeoire", "abreuvoir", "brosse", "epouvantail"]
const TOOL_BONUS := 10.0
const TAMED_MOUNT := "monture"
## Fumier rapporté par monture dressée ; posé sur un emplacement d'instance de métier, il divise par 2 la pousse restante.
const MANURE := "fumier"
const MANURE_PER_MOUNT := 2
const REPUTATION := 50


## { montures: [{ monture, pret (horloge réelle) }], objets: [ids de `TOOLS`] }.
static func state_of(job_entry: Dictionary) -> Dictionary:
	if typeof(job_entry.get("enclos")) != TYPE_DICTIONARY:
		job_entry["enclos"] = {"montures": [], "objets": []}
	return job_entry["enclos"]


static func places(reputation: int) -> int:
	return PLACES + Character.tier_index(reputation)


## Durée du dressage en secondes, moins `bonus_percent` % (objets posés et compétence Dressage, 90 % au plus).
static func train_time(docility: int, bonus_percent: float) -> float:
	return TRAIN_BASE * (2.0 - docility / 100.0) * (1.0 - minf(bonus_percent, 90.0) / 100.0)
