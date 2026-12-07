class_name MapView
extends Node2D
## Affichage d'une carte, dessiné avec des formes simples en attendant les graphismes.
##
## La vue envoie les commandes du joueur au noyau (`World`) et rejoue les événements reçus un par
## un, avec des animations (marche, dégâts…). Elle garde une copie de ce qu'elle affiche (`_actors`),
## mise à jour au fil des événements, pour rester cohérente pendant les animations.

signal hovered_cell_changed(cell: Vector2i, description: String)
signal combat_started
signal combat_state_changed
signal combat_message(text: String)
## Ligne de l'historique de combat (BBCode : dégâts, soins et boucliers à la couleur de leur élément),
## au moment où l'événement est joué.
signal combat_logged(line: String)
signal combat_ended(result: Dictionary)
signal exploration_resumed
signal map_changed
signal character_changed
## Le joueur s'est assis ou relevé (voir `World.sitting`).
signal sitting_changed(sitting: bool)
## Palier de réputation atteint par la classe active (son nom).
signal tier_reached(tier_name: String)
## Le joueur parle à un marchand : événement EVT_SHOP.
signal shop_opened(event: Dictionary)
## Résultat d'un achat ou d'une vente : EVT_TRADE, ou EVT_REFUSED.
signal trade_result(event: Dictionary)
## Le joueur utilise l'enclume : événement EVT_ANVIL.
signal anvil_opened(event: Dictionary)
## Résultat d'une forge : EVT_CRAFTED, ou EVT_REFUSED.
signal craft_result(event: Dictionary)
## Message court pour le joueur (récolte impossible, ressource épuisée…).
signal notice(text: String)
## Coffre ouvert ou modifié : événement EVT_CHEST.
signal chest_changed(event: Dictionary)
## Refus d'un dépôt ou d'un retrait au coffre : EVT_REFUSED.
signal chest_refused(event: Dictionary)
## Enclos de l'éleveur ouvert ou modifié (EVT_PADDOCK), ou commande refusée.
signal paddock_changed(event: Dictionary)
signal paddock_refused(event: Dictionary)
## Pierre de Passage utilisée : événement EVT_TRAVEL_MENU.
signal travel_opened(event: Dictionary)
signal inventory_changed
## Un PNJ propose une quête : événement EVT_QUEST_OFFER.
signal quest_offered(event: Dictionary)
## Journal des quêtes changé (voir `QuestBook.sheet`).
signal quests_changed(journal: Dictionary)
## Quête terminée : événement EVT_QUEST_DONE.
signal quest_done(event: Dictionary)
## Progression à sauvegarder sans changement de la fiche : Pierre de Passage découverte, nouveau
## point de résurrection.
signal progress_changed
## Multijoueur : un joueur invite dans son groupe (EVT_PARTY_INVITE), le groupe change (EVT_PARTY),
## un autre joueur est cliqué en exploration (id et nom : proposer de l'inviter).
signal party_invited(event: Dictionary)
signal party_changed
## Message de chat reçu (EVT_CHAT, jalon M3), le sien compris : à ranger dans l'historique.
signal chat_received(event: Dictionary)
## Amis ou ignorés changés (EVT_RELATIONS) ; `annonce` : un ami vient d'arriver ou de partir.
signal relations_changed(event: Dictionary)
## Signalement enregistré par le serveur (EVT_REPORTED).
signal report_sent(event: Dictionary)
## Message de chat refusé par le serveur (trop vite, destinataire hors ligne) : à dire au joueur.
signal chat_refused(event: Dictionary)
## Échange entre joueurs (jalon M4) : proposition reçue (EVT_EXCHANGE_REQUEST), état de l'échange
## (EVT_EXCHANGE), fin (EVT_EXCHANGE_CLOSED), commande refusée.
signal exchange_requested(event: Dictionary)
signal exchange_changed(event: Dictionary)
signal exchange_closed(event: Dictionary)
signal exchange_refused(event: Dictionary)
signal player_clicked(player_id: String, player_name: String)
## Le joueur suivi a changé (`follow_id`).
signal follow_changed

enum Mode { EXPLORATION, COMBAT }

## Vitesse de marche, en pixels par seconde.
const WALK_SPEED := 170.0
## Au-delà de RUN_CELLS cases, on court : vitesse de marche × RUN_FACTOR.
const RUN_CELLS := 3
const RUN_FACTOR := 1.4
## Hors combat, sur sa monture (GDD § 10.3) : on court à × RUN_FACTOR_MOUNT.
const RUN_FACTOR_MOUNT := 1.8
## Les groupes de monstres se promènent plus lentement que le joueur ne marche.
const GROUP_WALK_SPEED := 70.0
## Durée de l'animation d'attaque ou de sort.
const ATTACK_TIME := 0.45
## Durée de vie d'un texte flottant, en secondes (il s'efface pendant les 0,4 dernières).
const FLOATING_LIFE := 1.0
## Celle du message d'un changement de phase, plus long à lire.
const PHASE_FLOATING_LIFE := 2.5
## Temps rattrapé au plus après une absence (fenêtre sans focus ou cachée), en secondes.
const MAX_CATCH_UP := 600.0

const COLOR_GRASS := Color("7aa35a")
const COLOR_BORDER := Color("6a8f4e")
const COLOR_WATER := Color("4f8fb8")
const COLOR_GRID := Color(0, 0, 0, 0.12)
const COLOR_HOVER_OK := Color(1, 1, 1, 0.35)
const COLOR_HOVER_KO := Color(0.9, 0.2, 0.2, 0.45)
const COLOR_PATH := Color(1.0, 0.92, 0.55, 0.85)
const COLOR_SHADOW := Color(0, 0, 0, 0.25)
const COLOR_REACHABLE := Color(0.35, 0.85, 0.35, 0.35)
const COLOR_RANGE := Color(0.3, 0.55, 1.0, 0.4)
## Cases que peut atteindre l'ennemi survolé (vert plus franc que celui du joueur, cerné).
const COLOR_ENEMY_REACH := Color(0.2, 0.8, 0.25, 0.42)
const COLOR_ENEMY_REACH_EDGE := Color(0.3, 0.95, 0.35, 0.9)
const COLOR_RANGE_HIDDEN := Color(0.3, 0.55, 1.0, 0.15)
const COLOR_ZONE := Color(1.0, 0.55, 0.15, 0.55)
const COLOR_PLACEMENT := Color(0.25, 0.5, 1.0, 0.9)
const COLOR_TEAM := [Color(0.25, 0.5, 1.0, 0.8), Color(0.9, 0.25, 0.2, 0.8)]
## Glyphes au sol sans élément, selon l'équipe de leur lanceur (alliée, ennemie) ; les autres
## prennent la couleur de leur élément (`glyph_colors`).
const COLOR_GLYPH := [Color(0.45, 0.75, 1.0, 0.3), Color(0.55, 0.95, 0.3, 0.34)]
const COLOR_GLYPH_EDGE := [Color(0.55, 0.8, 1.0, 0.8), Color(0.65, 0.95, 0.4, 0.8)]
const COLOR_TRAP := Color(0.35, 0.22, 0.12, 0.85)
## Mode tactique : cases claires et foncées en damier, obstacles qui bloquent la vue (blocs) ou
## seulement le passage (eau : un trou, plus clair qu'une étendue bleue), pions des deux camps.
const TACTICAL_BACKGROUND := Color("1d1914")
const TACTICAL_CELLS := [Color("8f8a78"), Color("7f7a69")]
const TACTICAL_BLOCK := Color("4a4038")
const TACTICAL_HOLE := Color("0d0b09")
## Myrmidon : eau gelée (glace praticable).
const TACTICAL_ICE := Color(0.78, 0.92, 1.0, 0.85)
const TACTICAL_HOLE_WALLS := [Color("5a4e42"), Color("463c32")]
const TACTICAL_EDGE := Color(0, 0, 0, 0.35)
const COLOR_TRAP_FLASH := Color(1.0, 0.45, 0.1, 0.6)
## Noms affichés des caractéristiques modifiées par un bonus ou un malus.
const CARAC_NAMES := {"force": "Force", "intelligence": "Intelligence", "perception": "Perception", "agilite": "Agilité",
	"pa": "PA", "pm": "PM", "portee": "Portée", "dommages": "Dommages", "critique": "% Critique", "resistance": "Rés.",
	"degats_infliges": "% dégâts infligés", "retrait_pa": "Retrait PA", "retrait_pm": "Retrait PM", "reduction_degats": "Réduction de dégâts",
	"reduction_distance": "% dégâts reçus à distance en moins"}
## Noms des états nommés (`Spell.NAMED_STATES`).
const STATE_NAMES := {"insoignable": "Insoignable", "manipulation_temps": "Manipulation du temps", "exorcisme": "Exorcisme", "inblocable": "Inblocable",
	"invisible": "Invisible", "ombres": "Monde des ombres", "retour_ombres": "Retour impossible", "aspire": "Aspiré",
	"provoque": "Provoqué", "assomme": "Assommé", "garde": "Gardé", "carapace_de_glace": "Carapace de glace", "commandement": "Tu ne bougeras point", "inamovible": "Inamovible",
	"enchaine": "Enchaîné"}
## Ombre : teinte d'une image rémanente, opacité d'un invisible vu par son camp ; filtre du Monde des ombres pour qui
## s'y trouve, sur la carte seulement (sol assombri, décor teinté), pas sur les combattants ni les sorts.
const IMAGE_TINT := Color(0.75, 0.95, 1.4, 0.7)
const IMAGE_GLOW := Color(0.45, 0.85, 1.0)
## Paladin : aura dorée, balises et arcs électriques.
const AURA_COLOR := Color(1.0, 0.85, 0.35)
const ARC_COLOR := Color(0.55, 0.85, 1.0)
const INVISIBLE_TINT := Color(1, 1, 1, 0.35)
const SHADOW_GROUND := Color(0.1, 0.16, 0.45, 0.14)
const SHADOW_SCENERY := Color(0.88, 0.94, 1.1)
const NO_CELL := Vector2i(-99999, -99999)
## Marge en haut de l'écran (pixels) : une bulle de dialogue ne monte pas plus haut.
const DIALOGUE_TOP := 6.0
## Garde-fou de la lecture des événements (voir `_watch_playback`), en secondes.
const STALL_LIMIT := 1.0
## Pause (secondes) entre le dernier événement d'un combat et sa fin, victoire ou défaite : on voit
## la dernière perte de vie (et plus tard l'animation de mort, à caler dans `combat_end_delay`).
const COMBAT_END_DELAY := 1.0
## Actions que le joueur peut prévoir pendant une animation de son tour (voir `_plan`).
const PLANNED_LIMIT := 5
const COLOR_PLANNED := Color(1.0, 0.85, 0.3, 0.55)
## Écart (secondes) entre deux textes flottants qui apparaissent au même endroit en même temps.
const FLOATING_STAGGER := 0.2
## Place de chaque membre d'un groupe de monstres sur sa case (pixels depuis le centre), selon la
## taille du groupe ; le premier est le meneur, devant.
const GROUP_SPOTS := [
	[Vector2(0, 0)],
	[Vector2(12, 5), Vector2(-16, -5)],
	[Vector2(0, 8), Vector2(-26, -5), Vector2(24, -6)],
	[Vector2(-14, 9), Vector2(16, 8), Vector2(-28, -5), Vector2(26, -6)],
]

## Messages affichés pour les refus du noyau.
var _refusals := {
	Protocol.REASON_NOT_ENOUGH_PA: "Pas assez de PA",
	Protocol.REASON_NOT_ENOUGH_HP: "Pas assez de PV pour payer le prix du sang",
	Protocol.REASON_HP_TOO_HIGH: "Trop de PV pour ce sort",
	Protocol.REASON_NOT_ENOUGH_PM: "Pas assez de PM",
	Protocol.REASON_OUT_OF_RANGE: "Hors de portée",
	Protocol.REASON_NO_LINE_OF_SIGHT: "Pas de ligne de vue",
	Protocol.REASON_NOT_IN_LINE: "Lancer en ligne uniquement",
	Protocol.REASON_SPELL_LIMIT: "Déjà lancé ce tour-ci",
	Protocol.REASON_SPELL_COOLDOWN: "Sort en recharge",
	Protocol.REASON_OCCUPIED: "Case occupée",
	Protocol.REASON_BLOCKED: "Case bloquée",
	Protocol.REASON_NOT_PLACEMENT_CELL: "Choisissez un cercle bleu",
	Protocol.REASON_NO_COMBINATION: "Il faut 3 états élémentaires (Composition) pour créer un sort",
	Protocol.REASON_ALREADY_MANIPULATED: "Cette cible est déjà sous une horloge (Manipulation du temps)",
	Protocol.REASON_INVALID_COMPOSITION: "Choisissez une combinaison d'états",
	Protocol.REASON_TOO_MANY_SERVANTS: "Déjà tous vos serviteurs",
	Protocol.REASON_NOT_SERVANT: "Visez un de vos serviteurs",
	Protocol.REASON_NO_EMBERS: "Aucune case embrasée dans la zone",
	Protocol.REASON_NO_BEACON: "Visez une de vos balises (libre pour un échange)",
	Protocol.REASON_NO_HERESY: "Visez un ennemi qui a de l'Hérésie",
	Protocol.REASON_NOT_TAMABLE: "Ce monstre ne s'apprivoise pas",
	Protocol.REASON_NOT_LAST: "Apprivoisez seulement le dernier ennemi debout",
	Protocol.REASON_TOO_HEALTHY: "Trop vaillant : moins d'un quart de ses PV d'abord",
	Protocol.REASON_BREEDER_TIER: "Il faut un palier d'éleveur plus haut pour cette monture",
	Protocol.REASON_CHAINED: "Enchaîné : trop loin du piège",
	Protocol.REASON_NO_TRAP: "Aucune Mine à faire sauter",
}
## Messages affichés pour les objets qu'on ne peut pas équiper.
var _equip_refusals := {
	Protocol.REASON_REQUIREMENTS: "Conditions non remplies.",
	Protocol.REASON_REPUTATION_TOO_LOW: "Il faut %d de réputation dans une classe pour en commencer une autre." % Character.NEW_CLASS_REPUTATION,
	Protocol.REASON_ALREADY_WORN: "Vous portez déjà un exemplaire de cet objet.",
	Protocol.REASON_NOT_EQUIPPABLE: "Cet objet ne va pas à cet emplacement.",
}
## Messages affichés pour les voyages refusés (les autres refus : « Le voyage est impossible. »).
var _travel_refusals := {
	Protocol.REASON_NOT_ENOUGH_ECUS: "Pas assez de brumes pour ce voyage.",
	Protocol.REASON_PASSAGE_UNKNOWN: "Pierre de Passage pas encore découverte : allez-y à pied et touchez-la.",
}

## Messages des refus de groupe et des combats rejoints (les autres : « Impossible pour l'instant. »).
var _party_refusals := {
	Protocol.REASON_COMBAT_STARTED: "Ce combat a déjà commencé : on ne peut le rejoindre que pendant le placement.",
	Protocol.REASON_COMBAT_FULL: "Plus de place dans ce combat.",
	Protocol.REASON_NOT_IN_PARTY: "Ce combat n'est pas celui de votre groupe.",
	Protocol.REASON_PARTY_FULL: "Le groupe est complet (8 joueurs).",
	Protocol.REASON_ALREADY_IN_PARTY: "Ce joueur est déjà dans un groupe.",
	Protocol.REASON_NO_INVITATION: "Cette invitation n'est plus valable.",
	Protocol.REASON_UNKNOWN_ENTITY: "Ce joueur ou ce combat n'est plus là.",
	Protocol.REASON_INVENTORY_OVERLOADED: CombatHud.OVERLOAD_TEXT,
	Protocol.REASON_COMBAT_LOCKED: "Ce combat est fermé.",
	Protocol.REASON_NO_SPECTATORS: "Ce combat n'accepte pas de spectateurs.",
	Protocol.REASON_NOT_FIGHT_LEADER: "Seul celui qui a engagé le combat peut le fermer.",
	Protocol.REASON_WATCHING: "Vous regardez un combat : quittez-le d'abord.",
}
## Membre du groupe suivi (id), ou "" : le joueur part là où il marche et change de carte avec lui.
var follow_id := ""
## Pas du joueur suivi arrivé pendant une lecture : [marche, action à l'arrivée], envoyé ensuite.
var _follow_pending: Array = []
## Copie locale de l'état du jeu (lectures seulement) ; les commandes passent par `connection`.
var world: ClientState
## Connexion au jeu (locale en solo, distante plus tard : GDD § 16.5).
var connection: GameConnection
## Le monde quand il tourne dans ce processus (connexion locale), pour les tests et les outils
## seulement ; `null` en ligne. Après l'avoir modifié, appeler `refresh_state`.
var server: World:
	get:
		return (connection as LocalConnection).world if connection is LocalConnection else null
var mode: Mode = Mode.EXPLORATION
## Vue simplifiée en combat (GDD § 14.3), retenue d'un combat à l'autre dans `Options`.
var tactical: bool:
	get:
		return Options.tactical
	set(value):
		Options.tactical = value
		Options.save_options()
		queue_redraw()
## Carte affichée. Elle peut être en retard sur `world.map` pendant une marche vers le bord :
## le noyau a déjà changé de carte, l'écran pas encore.
var _map: GameMap
## Sort sélectionné par le joueur en combat (id), ou "".
var selected_spell := ""
## Ordre de jeu (ids) et combattant dont c'est le tour.
var turn_order: Array[String] = []
var current_turn := ""
## Secondes restantes du placement ou du tour en cours, en ligne (0 : pas de limite).
var turn_time_left := 0.0

## Ce qui est affiché : id → { pos: Vector2 (grille), kind, team, name, hp, max_hp, pa, pm, alive, count }
## (et pour un groupe en exploration, `members` : ses monstres).
var _actors: Dictionary = {}
## Apparence de chaque espèce de monstre (voir `_monster_look`).
var _monster_looks: Dictionary = {}
var _hovered := NO_CELL
var _preview: Array[Vector2i] = []
var _placement: Array[Vector2i] = []
var _reachable: Dictionary = {}
var _range_visible: Array[Vector2i] = []
var _range_hidden: Array[Vector2i] = []
## Cases que peut atteindre l'ennemi survolé en combat (voir `Combat.movement_zone`).
var _enemy_reach: Array[Vector2i] = []
## Prévisualisation du sort choisi sur la case survolée (voir `Combat.spell_preview`).
var _spell_preview: Dictionary = {}
## Demi-cases du bord, déjà découpées au rectangle de la carte.
var _border_polygons: Array[PackedVector2Array] = []

# Lecture des événements
var _queue: Array[Dictionary] = []
var _playing := false
var _stall_time := 0.0
var _wait := 0.0
## La pause de fin de combat (COMBAT_END_DELAY) est passée : EVT_COMBAT_ENDED peut s'appliquer.
var _end_delay_done := false
var _walk_actor := ""
var _walk_path: Array[Vector2i] = []
## Vitesse de la marche en cours (WALK_SPEED, ou plus vite pour une course).
var _walk_speed := WALK_SPEED
## Groupes de monstres en promenade et autres joueurs en marche (indépendamment de la file
## d'événements) : id → cases restantes.
var _group_walks: Dictionary = {}
var _pending_click := NO_CELL
## Connexion distante : que faire de la réponse de chaque commande envoyée, dans l'ordre.
var _reply_handlers: Array[Callable] = []
## Actions prévues pendant son tour en combat, envoyées une à une dès que la lecture des événements
## est finie (commandes du noyau : sort, déplacement, fin du tour).
var _planned: Array[Dictionary] = []
## Temps écoulé (respiration des personnages).
var _time := 0.0
## Récolte en cours du joueur : { fin, duree, pos (où il se tenait) } ; la barre disparaît s'il bouge.
var _harvest_bar: Dictionary = {}
## Commande à envoyer quand la marche en cours se termine (attaque d'un groupe, changement de carte).
var _arrival_command: Dictionary = {}
## Textes flottants : { text, color, pos (Vector2 grille), age, life } (`life` : durée de vie).
var _floating: Array[Dictionary] = []
## Glyphes visibles : id → { cases: Array[Vector2i], equipe, sort, lanceur, element }.
var _glyphs: Dictionary = {}
## Pièges de l'équipe du joueur (les autres sont invisibles) : id → { case, sort, lanceur }.
var _traps: Dictionary = {}
## Explosion d'un piège en cours d'affichage : { cases, age }, ou {}.
var _trap_flash: Dictionary = {}
## Ombre : images rémanentes (id → { case, lanceur, ombres }), ombres projetées dehors par un sort lancé depuis le
## Monde des ombres ({ pos, age }), et filtre posé sur la carte pour qui est dans les ombres.
var _images: Dictionary = {}
## Démoniste : embrasement des cases par dimension ([normal, ombres] : case → niveau, 4 : calcinée).
var _embers: Array[Dictionary] = [{}, {}]
## Paladin : auras (id → { lanceur, taille }), qui suivent leur lanceur, et balises (id → { case, lanceur, equipe, ombres, porteur }).
var _auras: Dictionary = {}
var _beacons: Dictionary = {}
## Myrmidon : terrain changé pour le combat (case → « demoli » ou « gel » ; Arcaniste : `Combat.ICE_WALL`).
var _terrain: Dictionary = {}
var _projections: Array[Dictionary] = []
## Pierre de Passage tout juste découverte (id), pour annoncer en une fois qu'elle devient aussi le
## point de résurrection.
var _discovered_passage := ""

# Dialogue en cours avec un PNJ : { nom, repliques, index, case }, ou {}.
var _dialogue: Dictionary = {}
var _bubble: PanelContainer
var _bubble_accept: Button
var _bubble_name: Label
var _bubble_text: Label
## Cases de sortie praticables de la carte, par direction (voir `GameMap.exit_cells`).
var _exit_cells: Dictionary = {}
## Instant de l'image précédente (µs), pour rattraper le temps réel (voir `_real_delta`).
var _last_tick_usec := -1


func setup(p_connection: GameConnection) -> void:
	connection = p_connection
	world = connection.state
	if _bubble == null:
		_build_bubble()
	_load_map(world.map)
	if world.combat != null:
		_load_combat_from_state()  # Revenu en plein combat (reconnexion).
	else:
		_load_exploration_actors()


## Recharge la copie de l'état (après une modification directe du monde, tests et outils).
func refresh_state() -> void:
	if connection is LocalConnection:
		(connection as LocalConnection).refresh()


func current_map() -> GameMap:
	return _map


func _load_map(map: GameMap) -> void:
	_map = map
	Art.palette = map.palette
	_close_dialogue()
	var rect := _map.screen_rect()
	var rect_polygon := PackedVector2Array([rect.position, Vector2(rect.end.x, rect.position.y), rect.end, Vector2(rect.position.x, rect.end.y)])
	_border_polygons.clear()
	for cell in _map.border_cells():
		_border_polygons.append_array(Geometry2D.intersect_polygons(IsoGrid.diamond(IsoGrid.cell_to_screen(cell)), rect_polygon))
	_exit_cells = _map.exit_cells()
	queue_redraw()


func is_busy() -> bool:
	return _playing


func is_player_turn() -> bool:
	return can_plan() and not _playing


## C'est le tour du joueur à l'écran (ou d'un de ses serviteurs) : il peut choisir un sort et prévoir ses actions, même
## pendant l'animation des précédentes (elles partiront dans l'ordre, voir `_plan`).
func can_plan() -> bool:
	return mode == Mode.COMBAT and current_turn == acting_id()


## Combattant que le joueur fait agir : lui, ou son serviteur dont c'est le tour (Démoniste).
func acting_id() -> String:
	var playing := world.combat.get_fighter(current_turn) if world.combat != null else null
	return current_turn if playing != null and playing.master == world.player_id else world.player_id


## Actions prévues (copie), pour l'interface et les tests.
func planned_actions() -> Array[Dictionary]:
	return _planned.duplicate()


func is_placement() -> bool:
	return mode == Mode.COMBAT and not _placement.is_empty()


## Valeurs affichées d'un acteur (copie), ou `{}`.
func actor(actor_id: String) -> Dictionary:
	return _actors.get(actor_id, {}).duplicate()


## Combattant du joueur dans le noyau (pour les sorts), ou `null` hors combat.
func player_fighter() -> Fighter:
	if world.combat == null:
		return null
	return world.combat.get_fighter(acting_id())


# --- Actions demandées par l'interface ---------------------------------------------------------

func select_spell(spell_id: String) -> void:
	if not can_plan():
		return
	selected_spell = "" if selected_spell == spell_id else spell_id
	_refresh_overlays()


## Lance un sort de composition des états (`Spell.state_choices`) avec la combinaison `states`
## (« flamme+flamme+givre ») choisie dans la grille : sur la case du joueur, tout de suite ou après
## l'animation en cours.
func cast_composition(spell_id: String, states: String) -> void:
	if not can_plan() or player_fighter() == null:
		return
	_cast_on_self({"type": Protocol.CMD_CAST, "entite": world.player_id, "sort": spell_id, "etats": states})


## Lance un sort sur soi (clic droit sur le sort dans la barre). Le noyau refuse, avec son message,
## un sort qui ne peut pas viser la case du lanceur.
func cast_on_self(spell_id: String) -> void:
	var fighter := player_fighter()
	if not can_plan() or fighter == null or fighter.get_spell(spell_id) == null:
		return
	_cast_on_self({"type": Protocol.CMD_CAST, "entite": world.player_id, "sort": spell_id})


## Envoie un sort sur la case du joueur, tout de suite ou après l'animation en cours.
func _cast_on_self(command: Dictionary) -> void:
	selected_spell = ""
	if _playing:
		_plan(command)  # Case visée à l'envoi : le joueur a pu se déplacer d'ici là.
	else:
		command["cible"] = player_fighter().cell
		_send(command)
	_refresh_overlays()


## S'asseoir ou se relever (exploration seulement).
func toggle_sit() -> void:
	if mode == Mode.EXPLORATION:
		send_command({"type": Protocol.CMD_SIT, "entite": world.player_id, "assis": not world.sitting})


## Mode héros (GDD § 4.6) : contrôler ce héros de l'équipe, en exploration (le monde le fait
## apparaître) ou pendant le placement (pour le placer).
func control_hero(hero_id: String) -> void:
	if mode == Mode.EXPLORATION:
		send_command({"type": Protocol.CMD_SWITCH_HERO, "entite": world.player_id, "heros": hero_id})
	elif is_placement() and hero_id != world.player_id:
		_take_control(hero_id)


func is_hero(actor_id: String) -> bool:
	return world.heroes.any(func(hero: Dictionary) -> bool: return hero["id"] == actor_id)


func _take_control(hero_id: String) -> void:
	connection.control(hero_id)
	if mode == Mode.EXPLORATION:
		_load_exploration_actors()
	character_changed.emit()
	combat_state_changed.emit()
	queue_redraw()


func request_start_fight() -> void:
	if is_placement() and not _playing and not world.spectating:
		_send({"type": Protocol.CMD_READY, "entite": world.player_id})


## Repère de quête montré aux membres du groupe : envoyé même pendant une marche ou un combat.
func share_pin(pin: Dictionary) -> void:
	if world.party.get("membres", []).is_empty():
		return
	_request({"type": Protocol.CMD_PARTY_PIN, "entite": world.player_id, "repere": pin},
		func(events: Array[Dictionary]) -> void:
			for event in events:
				_apply_world_change(event))


## Spectateur : ne plus regarder le combat.
func stop_watching() -> void:
	if world.spectating:
		send_command({"type": Protocol.CMD_STOP_WATCHING, "entite": world.player_id})


## Verrous de son combat (celui qui l'a engagé) : `ferme`, `spectateurs` (voir `CMD_COMBAT_LOCK`).
func set_combat_lock(locked: bool, spectators: bool) -> void:
	if mode == Mode.COMBAT and not world.spectating:
		send_command({"type": Protocol.CMD_COMBAT_LOCK, "entite": world.player_id, "ferme": locked, "spectateurs": spectators})


## Suit ce membre du groupe, ou arrête de le suivre s'il l'était déjà.
func toggle_follow(member_id: String) -> void:
	if follow_id == member_id:
		stop_follow()
		return
	var member := world.party_member(member_id)
	if member.is_empty() or member_id == world.player_id:
		return
	follow_id = member_id
	notice.emit("Vous suivez %s." % member["nom"])
	follow_changed.emit()


func stop_follow() -> void:
	if follow_id.is_empty():
		return
	var member := world.party_member(follow_id)
	follow_id = ""
	_follow_pending = []
	notice.emit("Vous ne suivez plus %s." % member.get("nom", "ce joueur"))
	follow_changed.emit()


## Un pas du joueur suivi (sur la carte du joueur) : on part au même endroit, ou par la même sortie.
func _follow(event: Dictionary) -> void:
	if follow_id.is_empty() or str(event.get("entite", "")) != follow_id or str(event.get("carte", "")) != world.map.id:
		return
	var walk := {"type": Protocol.CMD_MOVE, "entite": world.player_id}
	if event["type"] == Protocol.EVT_MOVED and not event["chemin"].is_empty():
		walk["cible"] = event["chemin"][-1]
		_follow_step(walk, {})
	elif event["type"] == Protocol.EVT_PLAYER_LEFT and event.has("case"):
		walk["cible"] = event["case"]
		var through := walk.duplicate()
		if event.get("porte", false):
			through["porte"] = true
		else:
			through["sortie"] = event["sortie"]
		_follow_step(walk, through)


func _follow_step(walk: Dictionary, arrival: Dictionary) -> void:
	if mode != Mode.EXPLORATION or world.spectating:
		return
	if not _playing:
		if connection.asynchronous:
			_playing = true
		_request(walk, _on_walk_reply.bind(arrival, NO_CELL))
	elif _can_interrupt_walk():
		var stop: Vector2i = _walk_path[0]
		walk["interrompre_a"] = stop
		_request(walk, _on_walk_reply.bind(arrival, stop))
	else:
		_follow_pending = [walk, arrival]


func request_end_turn() -> void:
	if is_player_turn():
		selected_spell = ""
		_send({"type": Protocol.CMD_END_TURN, "entite": world.player_id})
	elif can_plan() and _playing:
		selected_spell = ""
		_plan({"type": Protocol.CMD_END_TURN, "entite": world.player_id})
		_refresh_overlays()


# --- Entrées -----------------------------------------------------------------------------------

func _unhandled_input(event: InputEvent) -> void:
	if world == null:
		return
	if event is InputEventMouseMotion:
		_set_hovered(_cell_at(get_local_mouse_position()))
	elif event is InputEventMouseButton:
		var button := event as InputEventMouseButton
		if not button.pressed:
			return
		var cell := _cell_at(get_local_mouse_position())
		if button.button_index == MOUSE_BUTTON_LEFT:
			if not _dialogue.is_empty():
				_next_dialogue_line()
			else:
				_on_click(cell)
		elif button.button_index == MOUSE_BUTTON_RIGHT and selected_spell != "":
			selected_spell = ""
			_refresh_overlays()
		elif button.button_index == MOUSE_BUTTON_RIGHT and not _planned.is_empty():
			_planned.clear()
			combat_message.emit("Actions prévues annulées")
			queue_redraw()


## Case sous le point ; au-dessus de la carte, celle de la ressource (arbre…) qui y dépasse, la plus
## en avant, pour pouvoir la récolter en cliquant sur son dessin.
func _cell_at(point: Vector2) -> Vector2i:
	var cell := IsoGrid.screen_to_cell(point)
	if _map.is_inside(cell) or mode != Mode.EXPLORATION:
		return cell
	var found := cell
	for node: Vector2i in _map.resource_nodes:
		if Art.image_rect(_resource_image(node), IsoGrid.cell_to_screen(node)).has_point(point) and (found == cell or IsoGrid.depth(node) > IsoGrid.depth(found)):
			found = node
	return found


func _on_click(cell: Vector2i) -> void:
	if mode == Mode.EXPLORATION:
		if not _playing:
			_explore(cell)
		elif _can_interrupt_walk():
			_explore(cell, _walk_path[0])
		else:
			_pending_click = cell
		return
	if not _map.is_inside(cell) or world.spectating:
		return
	if _playing:
		# Pendant l'animation de son tour : l'action est gardée pour plus tard.
		if can_plan() and selected_spell != "":
			var planned_spell := selected_spell
			selected_spell = ""
			_plan({"type": Protocol.CMD_CAST, "entite": world.player_id, "sort": planned_spell, "cible": cell})
			_refresh_overlays()
		elif can_plan():
			_plan({"type": Protocol.CMD_MOVE, "entite": world.player_id, "cible": cell})
		return
	if is_placement():
		var fighter := world.combat.fighter_at(cell) if world.combat != null else null
		if fighter != null and is_hero(fighter.id):
			control_hero(fighter.id)  # Mode héros : choisir le héros à placer.
		else:
			_send({"type": Protocol.CMD_PLACE, "entite": world.player_id, "cible": cell})
	elif is_player_turn():
		if selected_spell != "":
			var spell_id := selected_spell
			selected_spell = ""
			_send({"type": Protocol.CMD_CAST, "entite": world.player_id, "sort": spell_id, "cible": cell})
		elif _reachable.has(cell):
			_send({"type": Protocol.CMD_MOVE, "entite": world.player_id, "cible": cell})


## Garde une action du joueur pour la fin de la lecture des événements (sorts enchaînés). Le noyau
## la juge à son envoi : un sort devenu impossible est refusé avec son message. Rien après une fin
## du tour.
func _plan(command: Dictionary) -> void:
	_for_servant(command)
	if _planned.size() >= PLANNED_LIMIT:
		combat_message.emit("Trop d'actions prévues")
		return
	if not _planned.is_empty() and _planned.back()["type"] == Protocol.CMD_END_TURN:
		return
	_planned.append(command)
	queue_redraw()


## Commandes d'exploration pour un clic sur `cell` : la marche (ou la discussion avec un PNJ), puis
## éventuellement l'action à faire en arrivant (attaquer un groupe, changer de carte). Cette action
## n'est envoyée qu'à l'arrivée, pour que la marche reste interruptible jusqu'au bout.
func _exploration_commands(cell: Vector2i, from: Vector2i) -> Array[Dictionary]:
	if _map.resource_nodes.has(cell):
		return _harvest_commands(cell, from)
	if _map.obstacles.get(cell, "") in GameMap.FURNITURE:
		return _approach_commands(cell, from, {"type": Protocol.CMD_USE, "entite": world.player_id, "case": cell})
	if _map.doors.has(cell):
		var through: Array[Dictionary] = [
			{"type": Protocol.CMD_MOVE, "entite": world.player_id, "cible": cell},
			{"type": Protocol.CMD_MOVE, "entite": world.player_id, "cible": cell, "porte": true},
		]
		return through
	var npc := _map.npc_at(cell)
	var group := world.group_at(cell)
	var exit := _exit_at(cell)
	var commands: Array[Dictionary] = []
	if not npc.is_empty():
		commands.append({"type": Protocol.CMD_TALK, "entite": world.player_id, "pnj": npc["id"]})
		return commands
	var target := cell
	if not group.is_empty() and world.character.inventory.is_overloaded():
		notice.emit(CombatHud.OVERLOAD_TEXT)
		return commands
	if not group.is_empty():
		target = group["case"]
	elif not exit.is_empty():
		target = exit["case"]
	commands.append({"type": Protocol.CMD_MOVE, "entite": world.player_id, "cible": target})
	if not group.is_empty():
		commands.append({"type": Protocol.CMD_ENGAGE, "entite": world.player_id, "groupe": group["id"]})
	elif not exit.is_empty():
		commands.append({"type": Protocol.CMD_MOVE, "entite": world.player_id, "cible": target, "sortie": exit["direction"]})
	return commands


## Récolte : marcher jusqu'à une case qui touche la ressource (ou rester sur place), puis récolter.
## Si la récolte est impossible (ressource épuisée…), un message l'explique.
func _harvest_commands(cell: Vector2i, from: Vector2i) -> Array[Dictionary]:
	var refusal := world.harvest_refusal(cell)
	if not refusal.is_empty():
		notice.emit(_harvest_refusal_text(refusal, cell))
		var none: Array[Dictionary] = []
		return none
	return _approach_commands(cell, from, {"type": Protocol.CMD_HARVEST, "entite": world.player_id, "case": cell})


## Marcher jusqu'à une case qui touche `cell` (ou rester sur place si on y est), puis `action`.
func _approach_commands(cell: Vector2i, from: Vector2i, action: Dictionary) -> Array[Dictionary]:
	var commands: Array[Dictionary] = []
	var target := from
	if not GameMap.is_adjacent(from, cell):
		var path := _map.approach_path(from, cell)
		if path.is_empty():
			notice.emit("Impossible d'y accéder.")
			return commands
		target = path[-1]
	commands.append({"type": Protocol.CMD_MOVE, "entite": world.player_id, "cible": target})
	commands.append(action)
	return commands


func _harvest_refusal_text(reason: String, cell: Vector2i) -> String:
	var node := world.resource_node(cell)
	if reason == Protocol.REASON_DEPLETED:
		return "%s : déjà récolté, ça repousse." % node.get("nom", "Ressource")
	if reason == Protocol.REASON_HARVEST_TAKEN:
		return "Quelqu'un est déjà en train de la récolter."
	if reason == Protocol.REASON_INVENTORY_FULL:
		return "Inventaire plein."
	return "Impossible d'y accéder."


## Clic en exploration. Pendant une marche, `stop` est la case où le joueur termine son pas : il
## repart de là vers la nouvelle cible, et le reste de l'ancien trajet (avec le dialogue, le combat
## ou le changement de carte qui l'attendait) est abandonné.
func _explore(cell: Vector2i, stop := NO_CELL) -> void:
	# Multijoueur : les épées d'un combat (le rejoindre) et les autres joueurs (les inviter).
	var fight := world.fight_at(cell)
	if not fight.is_empty():
		# Le combat de son groupe pendant le placement : on le rejoint ; sinon on le regarde.
		var type := Protocol.CMD_WATCH_COMBAT
		if fight["placement"] and not fight.get("ferme", false):
			for member_id: String in fight["joueurs"]:
				if world.is_party_member(member_id):
					type = Protocol.CMD_JOIN_COMBAT
		_send({"type": type, "entite": world.player_id, "groupe": fight["groupe"]})
		return
	var other := world.player_at(cell)
	if not other.is_empty():
		player_clicked.emit(other["id"], other["nom"])
		return
	stop_follow()  # Un clic pour marcher : on ne suit plus personne.
	var commands := _exploration_commands(cell, stop if stop != NO_CELL else world.position_of(world.player_id))
	if commands.is_empty():
		return
	var arrival: Dictionary = commands[1] if commands.size() > 1 else {}
	var walk := commands[0]
	if stop != NO_CELL:
		walk["interrompre_a"] = stop
	elif connection.asynchronous:
		_playing = true  # Rien d'autre ne part avant la réponse.
	_request(walk, _on_walk_reply.bind(arrival, stop))


## Réponse du serveur au premier pas d'un clic en exploration (voir `_explore`).
func _on_walk_reply(events: Array[Dictionary], arrival: Dictionary, stop: Vector2i) -> void:
	if events.is_empty():
		_reply_failed(stop)
		return
	if events[0]["type"] == Protocol.EVT_REFUSED:
		if arrival.is_empty() or events[0]["raison"] != Protocol.REASON_ALREADY_THERE:
			_reply_failed(stop)
			return  # Destination impossible : on garde l'éventuelle marche en cours.
		_request(arrival, _on_walk_reply.bind({}, stop))  # Déjà sur place : on agit tout de suite.
		return
	_arrival_command = arrival
	_preview.clear()
	if stop == NO_CELL:
		_queue.append_array(events)
		_playing = true
		_play_next()
		return
	_walk_path.clear()
	_walk_path.append(stop)
	_queue = events
	_pending_click = NO_CELL


## Un clic sans suite (refusé) : sans marche en cours, la lecture s'arrête.
func _reply_failed(stop: Vector2i) -> void:
	if stop == NO_CELL and connection.asynchronous and _queue.is_empty() and _walk_actor == "":
		_playing = false


## Envoie une commande ; `handler` reçoit ses événements, tout de suite (connexion locale) ou à
## l'arrivée de la réponse du serveur (connexion distante, voir `_take_replies`).
func _request(command: Dictionary, handler: Callable) -> void:
	var events := connection.send(command)
	if connection.asynchronous:
		_reply_handlers.append(handler)
	else:
		handler.call(events)


## Réponses arrivées du serveur, dans l'ordre des commandes.
func _take_replies() -> void:
	for reply: Array[Dictionary] in connection.take_replies():
		if _reply_handlers.is_empty():
			push_error("Réponse du serveur sans commande en attente.")
			continue
		var handler: Callable = _reply_handlers.pop_front()
		handler.call(reply)


## Vrai si le joueur est en train de marcher en exploration et que rien d'autre n'attend derrière
## sa marche (sinon un dialogue tout au plus) : il peut alors changer de destination en chemin.
func _can_interrupt_walk() -> bool:
	if mode != Mode.EXPLORATION or _walk_actor != world.player_id or _walk_path.is_empty():
		return false
	if world.in_combat() or world.map != _map:
		return false
	for event in _queue:
		if event["type"] not in [Protocol.EVT_DIALOGUE, Protocol.EVT_SHOP, Protocol.EVT_QUEST_OFFER, Protocol.EVT_QUESTS]:
			return false
	return true


## Sortie de carte visée par un clic sur `cell` : { direction, case } ou {}. Un clic sur une case
## du bord ou sur la demi-case juste derrière fait changer de carte.
func _exit_at(cell: Vector2i) -> Dictionary:
	if _map.is_inside(cell):
		var directions := _map.exit_directions(cell)
		if not directions.is_empty() and _map.is_walkable(cell):
			return {"direction": directions[0], "case": cell}
		return {}
	var row := cell.x + cell.y
	var half_column := cell.x - cell.y
	var direction := ""
	if row <= 0:
		direction = "haut"
	elif row >= _map.rows:
		direction = "bas"
	elif half_column <= 0:
		direction = "gauche"
	elif half_column >= 2 * _map.columns:
		direction = "droite"
	if direction.is_empty() or not _map.exits.has(direction):
		return {}
	var target := _map.arrival_cell(GameMap.OPPOSITE_DIRECTION[direction], cell)
	if direction not in _map.exit_directions(target):
		return {}
	return {"direction": direction, "case": target}


## Envoie une commande au noyau et rejoue les événements (pour l'interface : fiche, etc.).
func send_command(command: Dictionary) -> void:
	if not _playing:
		_send(command)


func _send(command: Dictionary) -> void:
	_for_servant(command)
	_preview.clear()
	var was_playing := _playing
	_playing = true
	_request(command, func(events: Array[Dictionary]) -> void:
		_queue.append_array(events)
		var idle := _walk_actor == "" and _wait <= 0.0  # Rien en cours de lecture (réponse distante).
		if not was_playing or connection.asynchronous and idle:
			_play_next())


## Une action de combat pendant le tour d'un serviteur du joueur le fait agir, lui.
func _for_servant(command: Dictionary) -> void:
	if command["type"] in [Protocol.CMD_MOVE, Protocol.CMD_CAST, Protocol.CMD_END_TURN] and mode == Mode.COMBAT and acting_id() != world.player_id:
		command["serviteur"] = acting_id()


## Rang d'ancienneté de l'élite du groupe sur cette case (0 s'il n'y en a pas), en exploration.
func hovered_cell() -> Vector2i:
	return _hovered


func elite_rank_at(cell: Vector2i) -> int:
	if mode != Mode.EXPLORATION:
		return 0
	for actor_id: String in _actors:
		var data: Dictionary = _actors[actor_id]
		if data["alive"] and actor_id != world.player_id and Vector2i(data["pos"].round()) == cell:
			return world.elite_rank(world.group(actor_id))
	return 0


func _set_hovered(cell: Vector2i) -> void:
	if cell == _hovered:
		return
	_hovered = cell
	_update_preview()
	hovered_cell_changed.emit(cell, _describe(cell))


func _describe(cell: Vector2i) -> String:
	if mode == Mode.EXPLORATION:
		var fight := world.fight_at(cell)
		if not fight.is_empty():
			var names: PackedStringArray = []
			for member_id: String in fight["joueurs"]:
				names.append(_party_member_name(member_id))
			var joinable: bool = fight["placement"] and not fight.get("ferme", false)
			var hint := "Placement : cliquer pour le rejoindre (groupe) ou le regarder" if joinable else "En cours : cliquer pour le regarder"
			if not fight.get("spectateurs", true):
				hint = "Placement : cliquer pour le rejoindre (groupe)" if joinable else "Fermé aux spectateurs"
			return "Combat de %s%s\n%s" % [", ".join(names), " (fermé)" if fight.get("ferme", false) else "", hint]
		var exit := _exit_at(cell)
		if not exit.is_empty():
			return "Vers : %s" % world.neighbor_name(exit["direction"])
		if _map.doors.has(cell):
			return "Porte : %s (cliquer pour entrer)" % world.map_name(_map.doors[cell])
		var furniture: String = _map.obstacles.get(cell, "")
		if furniture == "coffre":
			return "Coffre (cliquer pour l'ouvrir)"
		if furniture == "enclume":
			return "Enclume (cliquer pour forger)"
		if furniture == "lit":
			return "Lit (cliquer pour dormir : PV au maximum)"
		if furniture == GameMap.TRAVEL_STONE:
			return "Pierre de Passage (cliquer pour voyager)"
		var npc := _map.npc_at(cell)
		if not npc.is_empty():
			var action: String = "commercer" if npc.get("marchand", false) else "parler"
			return "%s (cliquer pour %s)" % [npc["nom"], action]
		var node: Dictionary = world.resource_node(cell) if world.map == _map else {}
		if not node.is_empty():
			var job: Dictionary = world.data.jobs.get(node["metier"], {})
			var state: String = "déjà récolté, repousse bientôt" if world.is_depleted(cell) else "cliquer pour récolter"
			return "%s — %s, palier %d (%s)" % [node["nom"], job.get("nom", "?"), int(node.get("niveau", 1)), state]
	if not _map.is_inside(cell):
		return ""
	var ground := ground_description(cell) if mode == Mode.COMBAT else ""
	for actor_id: String in _actors:
		var data: Dictionary = _actors[actor_id]
		if data["alive"] and Vector2i(data["pos"].round()) == cell and actor_id != world.player_id:
			if mode == Mode.COMBAT:
				return "%s — %d / %d PV%s" % [data["name"], data["hp"], data["max_hp"], "\n" + ground if ground != "" else ""]
			if data.has("palier"):  # Un autre joueur.
				return "%s\n%s, %s %s\n%s" % [data["name"], data["palier"],
					world.data.races.get(data["race"], {}).get("nom", data["race"]), world.data.voies.get(data["kind"], {}).get("nom", data["kind"]),
					"Membre du groupe" if world.is_party_member(actor_id) else "Cliquer pour l'inviter dans le groupe"]
			var members: Array = data.get("members", [data["kind"]])
			var text := group_lines(members, world.data) + "\n" + threat_line(members.map(world.data.monster_tier), world.character)
			var rank := world.elite_rank(world.group(actor_id))
			if rank > 0:
				text += "\nButin : +%d %%" % roundi(rank * World.ELITE_LOOT_BONUS_PER_RANK * 100.0)
			return text
	if ground != "":
		return ground
	var walkable: bool = (_map.is_walkable_in_combat(cell) or _terrain.has(cell)) and _terrain.get(cell) != Combat.ICE_WALL if mode == Mode.COMBAT else _map.is_walkable(cell)
	return "case (%d, %d)%s" % [cell.x, cell.y, "" if walkable else " — bloquée"]


## Glyphes et pièges visibles sur la case : nom du sort, qui l'a lancé et dans quel camp (une ligne
## chacun ; "" s'il n'y en a pas). Les pièges ennemis restent invisibles.
## Nom d'un joueur : de la carte, du groupe, ou son id.
func _party_member_name(member_id: String) -> String:
	if member_id == world.player_id:
		return world.player_name
	for member: Dictionary in world.party.get("membres", []):
		if member["id"] == member_id:
			return member["nom"]
	return member_id.trim_prefix("j:")


func ground_description(cell: Vector2i) -> String:
	var lines: PackedStringArray = []
	for glyph_id: int in _glyphs:
		var glyph: Dictionary = _glyphs[glyph_id]
		if cell in glyph["cases"]:
			var turns := ""
			if world.combat != null:
				for state: Dictionary in world.combat.glyphs:
					if state["id"] == glyph_id:
						turns = ", encore %d tour%s" % [state["tours"], "s" if int(state["tours"]) > 1 else ""]
			lines.append("Glyphe %s : %s, lancée par %s%s" % [_camp_word(int(glyph["equipe"]), true), glyph["sort"],
				_actor_name(glyph["lanceur"]), turns])
	for trap: Dictionary in _traps.values():
		if cell in trap["declencheurs"]:
			lines.append("Piège %s : %s, posé par %s" % [_camp_word(int(trap["equipe"])), trap["sort"], _actor_name(trap["lanceur"])])
	var level := int(_embers[int(viewer_in_shadow())].get(cell, 0))
	if level > 0:
		lines.append("Case calcinée" if level == Combat.CALCINED else "Case embrasée (niveau %d)" % level)
	return "\n".join(lines)


func _camp_word(team: int, feminine := false) -> String:
	if team == Fighter.TEAM_PLAYERS:
		return "alliée" if feminine else "allié"
	return "ennemie" if feminine else "ennemi"


func _actor_name(actor_id: String) -> String:
	return str(_actors[actor_id]["name"]) if _actors.has(actor_id) else "?"


# --- Historique de combat --------------------------------------------------------------------------

const LOG_GREY := "a89c86"
const LOG_SPELL := "ffe9a0"
const LOG_BONUS := "8cd9ff"
const LOG_MALUS := "d99cff"
const LOG_DEATH := "ff6a5a"


## Ligne d'historique d'un événement de combat, en BBCode ("" : rien à noter). Dégâts, soins,
## boucliers et poisons prennent la couleur de leur élément.
func _log_line(event: Dictionary) -> String:
	var type: String = event["type"]
	var who := _actor_name(str(event.get("entite", "")))
	match type:
		Protocol.EVT_FIGHT_BEGINS:
			return "[b]Le combat commence ![/b]"
		Protocol.EVT_TURN_STARTED:
			return "[color=#%s]— Tour de %s —[/color]" % [LOG_GREY, who]
		Protocol.EVT_SUMMONED:
			return "%s invoque [color=#%s]%s[/color]" % [_actor_name(event["combattant"]["maitre"]), LOG_SPELL, event["combattant"]["nom"]]
		Protocol.EVT_SPELL_CAST:
			var spell: Spell = world.data.spells.get(event["sort"])
			var spell_name: String = spell.display_name if spell != null else str(event["sort"])
			return "%s lance [color=#%s]%s[/color]%s" % [who, LOG_SPELL, spell_name,
				" — [color=#ff9a3c]coup critique ![/color]" if event.get("critique", false) else ""]
		Protocol.EVT_DAMAGE:
			var element: String = event.get("element", "")
			var text := "%s perd %s" % [who, _colored("%d PV" % event["valeur"], element)]
			if not element.is_empty():
				text += " " + _colored("(%s)" % SpellsWindow.ELEMENT_LABELS.get(element, element), element)
			if int(event.get("absorbe", 0)) > 0:
				text += ", %d absorbés par le bouclier" % event["absorbe"]
			if event.get("source", "") == "poison":
				text += " — poison"
			elif event.get("source", "") == "choc":
				text += " — choc contre un obstacle"
			elif event.get("source", "") == "epines":
				text += " — épines"
			return text
		Protocol.EVT_HEAL:
			return "%s récupère %s" % [who, _colored("%d PV" % event["valeur"], event.get("element", ""))]
		Protocol.EVT_STATUS:
			if event["effet"] == Spell.EFFECT_SHIELD:
				return "%s gagne %s" % [who, _colored("%d de bouclier" % event["valeur"], event.get("element", ""))]
			if event["effet"] in [Spell.EFFECT_GAIN_PA, "gain_pm"]:
				return "%s gagne [color=#%s]%d %s[/color]" % [who, LOG_BONUS, event["valeur"], "PA" if event["effet"] == Spell.EFFECT_GAIN_PA else "PM"]
			if event["effet"] == "devastation":
				return "%s perd [color=#%s]%d PV max[/color] (dégâts dévastateurs)" % [who, LOG_MALUS, event["valeur"]]
			if event["effet"] == "tacle":
				return "%s est taclé : [color=#%s]-%d PM[/color]" % [who, LOG_MALUS, event["valeur"]]
			if event["effet"] == "esquive":
				return "%s esquive [color=#%s]%d %s[/color]" % [who, LOG_BONUS, event["valeur"], str(event["carac"]).to_upper()]
			return "%s perd [color=#%s]%d PM[/color] au prochain tour" % [who, LOG_MALUS, event["valeur"]]
		Protocol.EVT_STATES:
			if event.has("retires"):
				return "%s : [color=#%s]%d état%s retiré%s[/color]" % [who, LOG_SPELL, event["retires"],
					"s" if int(event["retires"]) > 1 else "", "s" if int(event["retires"]) > 1 else ""]
			if not event.has("nouveau"):
				return ""
			var state: Dictionary = event["nouveau"]
			var color: String = LOG_BONUS if state["type"] == Spell.EFFECT_BONUS else LOG_MALUS
			if state["type"] == Spell.EFFECT_POISON:
				color = _element_hex(state["element"])
			var origin := " (%s)" % state["sort"] if str(state.get("sort", "")) != "" else ""
			return "%s : [color=#%s]%s[/color]%s" % [who, color, state_text(state), origin]
		Protocol.EVT_PUSHED:
			return "%s est déplacé de force" % who
		Protocol.EVT_CHARGED:
			return "%s charge%s" % [who, " jusqu'au contact !" if event["contact"] else ", mais s'arrête avant le contact"]
		Protocol.EVT_ELEMENT_STATES:
			if event.get("composition", false):
				var colored: PackedStringArray = []
				for element: String in event["etats"]:
					colored.append(_colored(SpellsWindow.ELEMENT_LABELS.get(element, element), element))
				return "%s compose ses états : %s" % [who, " · ".join(colored)]
			return "%s prend l'état %s (%s)" % [who, _colored(SpellsWindow.ELEMENT_LABELS.get(event["element"], event["element"]),
				event["element"]), element_states_text(event["etats"])]
		Protocol.EVT_SPELL_CREATED:
			var created: Spell = world.data.spells.get(event["sort"])
			var text := "%s crée le sort [color=#%s]%s[/color]" % [who, LOG_SPELL, created.display_name if created != null else event["sort"]]
			var removed: Spell = world.data.spells.get(str(event.get("ancien", "")))
			if removed != null:
				text += ", qui remplace %s" % removed.display_name
			return text
		Protocol.EVT_TELEPORTED:
			if event.has("heure"):
				return "%s est envoyé à [color=#%s]%d h[/color]" % [who, _element_hex("impie"), event["heure"]]
			if event.get("retour", false):
				return "%s revient à une case de son passé" % who
			if event.get("echange", false):
				return "%s échange sa place" % who
			return "%s se téléporte" % who
		Protocol.EVT_GLYPH:
			return "%s pose la glyphe [color=#%s]%s[/color] (%d tours)" % [_actor_name(event["lanceur"]), LOG_SPELL,
				event["sort"], event["tours"]]
		Protocol.EVT_TRAP:
			if event.get("revele", false):
				return "Piège ennemi révélé : [color=#%s]%s[/color]" % [LOG_SPELL, event["sort"]]
			if event["equipe"] != Fighter.TEAM_PLAYERS:
				return ""  # Un piège ennemi reste secret.
			return "%s pose le piège [color=#%s]%s[/color]" % [_actor_name(event["lanceur"]), LOG_SPELL, event["sort"]]
		Protocol.EVT_TRAP_TRIGGERED:
			return "%s déclenche le piège [color=#%s]%s[/color] !" % [who, LOG_SPELL, event["sort"]]
		Protocol.EVT_PHASE:
			return "[color=#ff73d9]%s[/color]" % event["message"]
		Protocol.EVT_TAMED:
			return "%s tente d'apprivoiser %s (%d %%) : %s" % [who, _actor_name(event["cible"]), event["chance"],
				"[color=#7fd36a]réussi ! Une monture sauvage vous suit.[/color]" if event["reussi"] else "raté."]
		Protocol.EVT_DIED:
			return "[color=#%s]%s est vaincu.[/color]" % [LOG_DEATH, who]
		Protocol.EVT_COMBAT_ENDED:
			return "[b]%s[/b]" % ("Victoire !" if event["vainqueur"] == Fighter.TEAM_PLAYERS else "Défaite…")
	return ""


## Couleur d'un élément (celle de la fenêtre des sorts), ou `fallback` sans élément (choc).
static func element_color(element: String, fallback := Color.WHITE) -> Color:
	return SpellsWindow.ELEMENT_COLORS.get(element, fallback)


static func _element_hex(element: String) -> String:
	return element_color(element).to_html(false)


static func _colored(text: String, element: String) -> String:
	return "[color=#%s]%s[/color]" % [_element_hex(element), text]


## Dégâts et soins que ferait le sort choisi sur la case survolée : id → { degats, soin, element }.
func spell_preview() -> Dictionary:
	return _spell_preview


func _update_preview() -> void:
	_preview.clear()
	_spell_preview = {}
	var fighter := player_fighter()
	_enemy_reach = _enemy_reach_at(_hovered, fighter)
	if selected_spell != "" and fighter != null and can_plan() and _hovered in _range_visible:
		var spell: Spell = fighter.get_spell(selected_spell)
		if spell != null:
			_spell_preview = world.combat.spell_preview(fighter, spell, _hovered)
	if _playing or not _map.is_inside(_hovered):
		queue_redraw()
		return
	if mode == Mode.EXPLORATION:
		var exit := _exit_at(_hovered)
		var target: Vector2i = exit["case"] if not exit.is_empty() else _hovered
		_preview = _map.find_path(world.position_of(world.player_id), target)
	elif is_player_turn() and selected_spell == "" and _reachable.has(_hovered):
		_preview = _reachable[_hovered]
	queue_redraw()


## Cases que peut atteindre l'ennemi sur `cell` (vide si aucun ennemi, pendant la lecture ou quand
## un sort est choisi : la portée du sort seule pour viser).
func _enemy_reach_at(cell: Vector2i, player: Fighter) -> Array[Vector2i]:
	if mode != Mode.COMBAT or world.combat == null or _playing or player == null or selected_spell != "":
		return []
	var enemy := world.combat.fighter_at(cell)
	if enemy == null or enemy.team == player.team:
		return []
	return world.combat.movement_zone(enemy)


func enemy_reach() -> Array[Vector2i]:
	return _enemy_reach


# --- Lecture des événements --------------------------------------------------------------------

func _process(delta: float) -> void:
	advance(_real_delta(delta))


## Temps réel écoulé depuis l'image précédente. Godot plafonne le `delta` d'une image (~0,13 s) et
## le navigateur ralentit ou suspend le jeu quand sa fenêtre perd le focus ou est cachée : sans ce
## rattrapage, le monde (marches, combats, repousse, régénération) s'arrêtait avec lui. Au retour,
## le temps perdu est rattrapé (au plus MAX_CATCH_UP secondes). Le menu pause, lui, arrête le temps.
func _real_delta(delta: float) -> float:
	var now := Time.get_ticks_usec()
	var elapsed := delta
	if _last_tick_usec != -1:
		elapsed = clampf((now - _last_tick_usec) / 1000000.0, delta, MAX_CATCH_UP)
	_last_tick_usec = now
	return elapsed


func _notification(what: int) -> void:
	if what == NOTIFICATION_UNPAUSED:
		_last_tick_usec = -1  # Le temps passé dans le menu pause ne compte pas.


## Fait avancer le monde et l'affichage de `delta` secondes.
func advance(delta: float) -> void:
	# Le temps passe pour le monde : les ressources récoltées repoussent.
	if world != null:
		var pushed := connection.update(delta)
		var fight := false
		var harvested := false  # Fin d'une récolte : ses événements se jouent comme ceux d'une commande.
		for event in pushed:
			fight = fight or _is_fight_event(event)  # Décidé avant de jouer : le combat peut finir en route.
			harvested = harvested or event["type"] == Protocol.EVT_HARVESTED and event["entite"] == world.player_id \
				or event["type"] == Protocol.EVT_REFUSED and event["commande"] == Protocol.CMD_HARVEST
		for event in pushed:
			var own := Protocol.scope_of(event) != Protocol.SCOPE_MAP
			if (fight and own or harvested and (own or event.get("entite") == world.player_id)) and event["type"] not in Protocol.SELF_APPLIED_EVENTS:
				_queue_pushed(event)
			else:
				_apply_world_change(event)
		if connection.asynchronous:
			_take_replies()
	_time += delta
	turn_time_left = maxf(0.0, turn_time_left - delta)
	for data: Dictionary in _actors.values():
		if data.get("attaque", 0.0) > 0.0:
			data["attaque"] = maxf(0.0, data["attaque"] - delta)
	var kept: Array[Dictionary] = []
	for text in _floating:
		text["age"] += delta
		if text["age"] < text["life"]:
			kept.append(text)
	_floating = kept
	for projection in _projections.duplicate():
		projection["age"] += delta
		if projection["age"] > 1.5:
			_projections.erase(projection)
	if not _trap_flash.is_empty():
		_trap_flash["age"] += delta
		if _trap_flash["age"] > 0.6:
			_trap_flash = {}
	for group_id: String in _group_walks.keys():
		# Les autres joueurs (équipe 0) marchent à leur pas, les groupes flânent.
		if not _actors.has(group_id) or _step_along(_actors[group_id], _group_walks[group_id], delta,
				WALK_SPEED if _actors[group_id]["team"] == 0 else GROUP_WALK_SPEED):
			_group_walks.erase(group_id)
	if _walk_actor != "" and (not _actors.has(_walk_actor) or _walk_path.is_empty()):
		push_error("Marche sans chemin (%s) : on passe à l'événement suivant." % _walk_actor)
		_walk_actor = ""
		_play_next()
	if _walk_actor != "":
		_advance_walk(delta)
	elif _wait > 0.0:
		_wait -= delta
		if _wait <= 0.0:
			_play_next()
	_watch_playback(delta)
	queue_redraw()  # Les personnages respirent, même à l'arrêt.


## Garde-fou : la lecture des événements ne doit jamais rester « en cours » sans rien attendre
## (ni marche, ni délai). Si c'est le cas (une erreur l'a interrompue en route),
## elle repart au bout de STALL_LIMIT secondes, avec un message dans la console du navigateur.
func _watch_playback(delta: float) -> void:
	if _playing and _walk_actor == "" and _wait <= 0.0 and _reply_handlers.is_empty():
		_stall_time += delta
		if _stall_time >= STALL_LIMIT:
			push_error("Lecture des événements bloquée (%d en attente) : reprise." % _queue.size())
			_stall_time = 0.0
			_play_next()
	else:
		_stall_time = 0.0


## Événement d'un combat arrivé sans commande de ce joueur (actions des autres joueurs du groupe,
## temps du tour écoulé, fin du combat) : il se lit dans la file, comme ceux de ses commandes.
func _is_fight_event(event: Dictionary) -> bool:
	if Protocol.scope_of(event) == Protocol.SCOPE_MAP or event["type"] in Protocol.SELF_APPLIED_EVENTS:
		return false
	return mode == Mode.COMBAT or event["type"] == Protocol.EVT_COMBAT_STARTED


func _queue_pushed(event: Dictionary) -> void:
	_queue.append(event)
	if not _playing:
		_playing = true
		_play_next()
	elif _walk_actor == "" and _wait <= 0.0 and _reply_handlers.is_empty():
		_play_next()


## Combat en cours d'après la copie de l'état (retour dans un combat après une reconnexion).
func _load_combat_from_state() -> void:
	var start := {"combattants": [], "placement": []}
	for fighter in world.combat.fighters:
		start["combattants"].append(fighter.to_dict())
		start["combattants"][-1]["pv"] = fighter.hp
		start["combattants"][-1]["pm"] = fighter.pm
		start["combattants"][-1]["pa"] = fighter.pa
	if world.combat.state == Combat.State.PLACEMENT:
		start["placement"] = world.combat.placement_cells.duplicate()
	_load_combat_actors(start)
	for fighter in world.combat.fighters:
		_actors[fighter.id]["alive"] = fighter.is_alive()
		_actors[fighter.id]["ombres"] = fighter.shadow
		_actors[fighter.id]["etats"] = fighter.states_snapshot()
	for image in world.combat.images:
		_images[image["id"]] = {"case": image["case"], "lanceur": (image["lanceur"] as Fighter).id, "ombres": image["ombres"]}
	for aura in world.combat.auras:
		_auras[aura["id"]] = {"lanceur": (aura["lanceur"] as Fighter).id, "taille": world.combat.aura_radius(aura)}
	for beacon in world.combat.beacons:
		_beacons[beacon["id"]] = {"case": beacon["case"], "lanceur": (beacon["lanceur"] as Fighter).id, "equipe": beacon["equipe"],
			"ombres": beacon["ombres"], "porteur": beacon["porteur"]}
	for side in 2:
		for cell: Vector2i in world.combat.embers[side]:
			_embers[side][cell] = world.combat.embers[side][cell]["niveau"]
	for cell: Vector2i in world.combat.terrain:
		_terrain[cell] = world.combat.terrain[cell]["etat"]
	if world.combat.state == Combat.State.FIGHTING:
		for fighter in world.combat.fighters:
			turn_order.append(fighter.id)
		current_turn = world.combat.current_fighter().id if world.combat.current_fighter() != null else ""


## Rejoue l'entrée en combat pour l'interface branchée après `setup` (retour en plein combat) : sans
## cela, la barre resterait en exploration.
func announce_combat() -> void:
	if mode == Mode.COMBAT:
		combat_started.emit()
		combat_state_changed.emit()


## Changements du monde qui ne viennent pas d'une commande (repousse, réapparition) : appliqués
## tout de suite, sans attendre la file d'événements.
func _apply_world_change(event: Dictionary) -> void:
	match event["type"]:
		Protocol.EVT_PARTY_INVITE:
			party_invited.emit(event)
		Protocol.EVT_PARTY_DECLINED:
			notice.emit("%s refuse votre invitation." % event["nom"])
		Protocol.EVT_CHAT:
			chat_received.emit(event)
		Protocol.EVT_RELATIONS:
			relations_changed.emit(event)
		Protocol.EVT_REPORTED:
			report_sent.emit(event)
		Protocol.EVT_EXCHANGE_REQUEST:
			exchange_requested.emit(event)
		Protocol.EVT_EXCHANGE:
			exchange_changed.emit(event)
		Protocol.EVT_EXCHANGE_CLOSED:
			exchange_closed.emit(event)
		Protocol.EVT_INVENTORY:
			inventory_changed.emit()  # Reçu d'un échange conclu par l'autre joueur.
		Protocol.EVT_CHARACTER:
			character_changed.emit()
		Protocol.EVT_PARTY:
			party_changed.emit()
			if not follow_id.is_empty() and world.party_member(follow_id).is_empty():
				stop_follow()  # Parti du groupe.
		Protocol.EVT_COMBAT_LOCK:
			if mode == Mode.COMBAT and world.combat != null and world.combat.map.id == event["carte"] and not world.spectating:
				combat_message.emit(("Combat fermé" if event["ferme"] else "Combat ouvert au groupe")
					+ ("" if event["spectateurs"] else ", sans spectateurs"))
	_follow(event)
	var shown: bool = mode == Mode.EXPLORATION and world.map == _map and event.get("carte", _map.id) == _map.id
	if shown:
		_apply_other_player(event)
	if event["type"] == Protocol.EVT_GROUP_RESPAWNED and mode == Mode.EXPLORATION and world.map == _map:
		_add_group_actor(event["groupe"])
	elif event["type"] == Protocol.EVT_GROUP_MOVED and mode == Mode.EXPLORATION and world.map == _map and _actors.has(event["groupe"]):
		var path: Array[Vector2i] = event["chemin"]
		_group_walks[event["groupe"]] = path.duplicate()
	queue_redraw()


## Ce que font les autres joueurs de la carte et les groupes qu'ils engagent (multijoueur).
func _apply_other_player(event: Dictionary) -> void:
	var actor_id: String = str(event.get("entite", ""))
	match event["type"]:
		Protocol.EVT_PLAYER_JOINED:
			if event["joueur"]["id"] != world.player_id:
				_add_player_actor(event["joueur"])
		Protocol.EVT_PLAYER_LEFT:
			if actor_id != world.player_id:
				_actors.erase(actor_id)
				_group_walks.erase(actor_id)
		Protocol.EVT_MOVED:
			if actor_id != world.player_id and _actors.has(actor_id):
				var path: Array[Vector2i] = event["chemin"]
				_actors[actor_id]["assis"] = false
				if not path.is_empty():
					_group_walks[actor_id] = path.duplicate()
		Protocol.EVT_SAT:
			if actor_id != world.player_id and _actors.has(actor_id):
				_actors[actor_id]["assis"] = event["assis"]
		Protocol.EVT_GROUP_ENGAGED:
			if actor_id != world.player_id:
				# Le groupe et le joueur disparaissent ; les épées du combat se dessinent (`world.fights`).
				_actors.erase(event["groupe"])
				_group_walks.erase(event["groupe"])
				_actors.erase(actor_id)
				_group_walks.erase(actor_id)
		Protocol.EVT_GROUP_RELEASED:
			_add_group_actor(event["groupe"])


## Vrai si le joueur porte une monture.
func _mounted() -> bool:
	return world.character != null and not world.character.inventory.equipped_entry(Mount.SLOT).is_empty()


## Vitesse d'un déplacement de `cells` cases : on court au-delà de RUN_CELLS (exploration et combat,
## joueur et monstres).
static func walk_speed(cells: int) -> float:
	return WALK_SPEED * RUN_FACTOR if cells > RUN_CELLS else WALK_SPEED


func _advance_walk(delta: float) -> void:
	if _step_along(_actors[_walk_actor], _walk_path, delta, _walk_speed):
		_walk_actor = ""
		_play_next()


## Avance un personnage le long de `path` (les cases atteintes en sont retirées) ; vrai à l'arrivée.
## Un long `delta` (temps rattrapé) fait franchir plusieurs cases d'un coup.
func _step_along(data: Dictionary, path: Array[Vector2i], delta: float, speed: float) -> bool:
	var step := speed * delta
	data["phase"] += delta * 14.0 * speed / WALK_SPEED
	while true:
		var current: Vector2 = data["pos"]
		var next := Vector2(path[0])
		var screen_delta := IsoGrid.grid_to_screen(next) - IsoGrid.grid_to_screen(current)
		var distance := screen_delta.length()
		if absf(screen_delta.x) > 0.5:
			data["facing"] = 1.0 if screen_delta.x > 0.0 else -1.0
		if absf(screen_delta.y) > 0.5:
			data["dos"] = screen_delta.y < 0.0
		if distance > 0.5:
			data["cap"] = Sprites.direction_of(screen_delta)
		if distance > step:
			data["pos"] = current.lerp(next, step / distance)
			return false
		step -= distance
		data["pos"] = next
		path.remove_at(0)
		if path.is_empty():
			return true
	return true


## Durée de la pause avant la fin du combat. Une animation de mort s'y ajoutera : la pause
## couvrira alors au moins sa durée.
func combat_end_delay() -> float:
	return COMBAT_END_DELAY


func _play_next() -> void:
	while not _queue.is_empty():
		# Avant la fin du combat, une pause, même pendant le tour du joueur (son coup final compris).
		if _queue[0]["type"] == Protocol.EVT_COMBAT_ENDED and not _end_delay_done:
			_end_delay_done = true
			_wait = combat_end_delay()
			if _wait > 0.0:
				return
		var duration := _apply(_queue.pop_front())
		if duration < 0.0:
			return  # Marche en cours.
		# Pendant son tour, le joueur n'attend pas la fin des textes et des animations de ses sorts :
		# ils continuent pendant qu'il joue (seules ses marches se lisent jusqu'au bout).
		if duration > 0.0 and not (mode == Mode.COMBAT and current_turn == world.player_id):
			_wait = duration
			return
	_playing = false
	if not _arrival_command.is_empty():
		var command := _arrival_command
		_arrival_command = {}
		_send(command)
		return
	if not _follow_pending.is_empty():
		var pending := _follow_pending
		_follow_pending = []
		_follow_step(pending[0], pending[1])
		return
	_refresh_overlays()
	if not _planned.is_empty():
		if is_player_turn():
			var command: Dictionary = _planned.pop_front()
			if command["type"] == Protocol.CMD_CAST and not command.has("cible"):
				command["cible"] = player_fighter().cell
			_send(command)
			return
		_planned.clear()
	if _pending_click != NO_CELL:
		var cell := _pending_click
		_pending_click = NO_CELL
		_on_click(cell)


## Applique un événement à l'affichage ; renvoie la durée d'attente avant le suivant
## (négative pendant une marche).
func _apply(event: Dictionary) -> float:
	var type: String = event["type"]
	if mode == Mode.COMBAT:
		var line := _log_line(event)
		if not line.is_empty():
			combat_logged.emit(line)
	if type == Protocol.EVT_MOVED:
		var actor_id: String = event["entite"]
		if event.has("pm") and _actors.has(actor_id):
			_actors[actor_id]["pm"] = event["pm"]
		var path: Array[Vector2i] = event["chemin"]
		if not _actors.has(actor_id) or path.is_empty():
			return 0.0
		_walk_actor = actor_id
		_walk_path = path.duplicate()
		_walk_speed = walk_speed(path.size()) * ((100 + world.data.passive_value(world.character, "vitesse_marche")) / 100.0
			if actor_id == world.player_id and mode != Mode.COMBAT and world.data != null else 1.0)  # Grandes enjambées (Géant).
		if actor_id == world.player_id and mode != Mode.COMBAT and path.size() > RUN_CELLS and _mounted():
			_walk_speed *= RUN_FACTOR_MOUNT / RUN_FACTOR
		combat_state_changed.emit()
		return -1.0
	if type in [Protocol.EVT_PARTY, Protocol.EVT_PARTY_INVITE, Protocol.EVT_PARTY_DECLINED, Protocol.EVT_CHAT,
			Protocol.EVT_RELATIONS, Protocol.EVT_REPORTED, Protocol.EVT_EXCHANGE_REQUEST, Protocol.EVT_EXCHANGE,
			Protocol.EVT_EXCHANGE_CLOSED]:
		_apply_world_change(event)  # Réponse à sa propre commande (invitation acceptée, message écrit…).
		return 0.0
	if type == Protocol.EVT_DIALOGUE:
		_open_dialogue(event)
		return 0.0
	if type == Protocol.EVT_HERO_CHANGED:
		_take_control(event["heros"])
		return 0.0
	if type == Protocol.EVT_SHOP:
		shop_opened.emit(event)
		return 0.0
	if type == Protocol.EVT_QUEST_OFFER:
		_close_dialogue()
		quest_offered.emit(event)
		return 0.0
	if type == Protocol.EVT_QUESTS:
		quests_changed.emit(event["journal"])
		progress_changed.emit()
		queue_redraw()  # Les marques des PNJ changent.
		return 0.0
	if type == Protocol.EVT_QUEST_PROGRESS:
		notice.emit(event["texte"])
		return 0.0
	if type == Protocol.EVT_QUEST_DONE:
		if _actors.has(world.player_id):
			_add_floating("Quête terminée !", Color(1, 0.85, 0.3), _actors[world.player_id]["pos"] + Vector2(0, -0.6), PHASE_FLOATING_LIFE)
		notice.emit("Quête terminée : %s — %s" % [event["nom"], QuestsWindow.rewards_text({"reputation": event["reputation"], "ecus": event["ecus"],
			"objets": event["objets"]})])
		quest_done.emit(event)
		return 0.6
	if type == Protocol.EVT_TRADE:
		trade_result.emit(event)
		return 0.0
	if type == Protocol.EVT_ANVIL:
		anvil_opened.emit(event)
		return 0.0
	if type in [Protocol.EVT_CRAFTED, Protocol.EVT_INFUSED]:
		craft_result.emit(event)
		return 0.0
	if type == Protocol.EVT_HARVEST_STARTED:
		var player: Dictionary = _actors[world.player_id]
		var toward: float = IsoGrid.cell_to_screen(event["case"]).x - IsoGrid.grid_to_screen(player["pos"]).x
		if absf(toward) > 0.5:
			player["facing"] = signf(toward)
		_harvest_bar = {"fin": _time + float(event["duree"]), "duree": float(event["duree"]), "pos": player["pos"]}
		return 0.0
	if type == Protocol.EVT_HARVESTED:
		var player: Dictionary = _actors[world.player_id]
		_harvest_bar = {}
		if event.get("rare", false):
			_add_floating("Rare ! +1 %s" % event["nom"], Color(1.0, 0.82, 0.3), player["pos"])
		else:
			_add_floating("+%d %s" % [event["quantite"], event["nom"]], Color(0.6, 0.95, 0.5), player["pos"])
		queue_redraw()
		return 0.6
	if type == Protocol.EVT_CHEST:
		chest_changed.emit(event)
		return 0.0
	if type == Protocol.EVT_PADDOCK:
		paddock_changed.emit(event)
		return 0.0
	if type == Protocol.EVT_TRAVEL_MENU:
		travel_opened.emit(event)
		return 0.0
	if type == Protocol.EVT_PASSAGE_DISCOVERED:
		_discovered_passage = event["passage"]
		if _actors.has(world.player_id):
			_add_floating("Pierre découverte !", Color(0.55, 0.8, 1.0), _actors[world.player_id]["pos"])
		notice.emit("Pierre de Passage découverte : %s ! Vous pourrez y revenir en voyage." % event["nom"])
		progress_changed.emit()
		return 0.0
	if type == Protocol.EVT_RESPAWN_POINT:
		if _discovered_passage == event["passage"]:
			notice.emit("Pierre de Passage découverte : %s ! C'est votre nouveau point de résurrection." % event["nom"])
		else:
			notice.emit("Nouveau point de résurrection : %s." % event["nom"])
		_discovered_passage = ""
		progress_changed.emit()
		return 0.0
	if type == Protocol.EVT_SAT:
		if _actors.has(world.player_id):
			_actors[world.player_id]["assis"] = event["assis"]
		sitting_changed.emit(event["assis"])
		return 0.0
	if type == Protocol.EVT_RESTED:
		if int(event["gain"]) > 0:
			_add_floating("+%d PV" % event["gain"], Color(0.45, 1, 0.45), _actors[world.player_id]["pos"])
		notice.emit("Une bonne nuit de sommeil : %d / %d PV." % [event["pv"], event["pv_max"]])
		return 0.6
	if type == Protocol.EVT_JOB:
		for reached: int in event["paliers"]:
			_add_floating("%s : %s !" % [event["nom"], Character.tier_name(reached)], Color(1, 0.85, 0.3), _actors[world.player_id]["pos"] + Vector2(0, -0.6))
			notice.emit("%s : vous voilà %s !" % [event["nom"], Character.tier_name(reached)])
		return 0.0
	if type == Protocol.EVT_MAP_CHANGED:
		_load_map(world.map)
		_load_exploration_actors()
		_actors[world.player_id]["pos"] = Vector2(event["position"])
		map_changed.emit()
		if int(event.get("prix", 0)) > 0:
			notice.emit("Voyage payé : %d brumes." % event["prix"])
		return 0.15
	if type == Protocol.EVT_TELEPORTED:
		_actors[event["entite"]]["pos"] = Vector2(event["case"])
		return 0.25
	if type == Protocol.EVT_DIMENSION:
		_actors[event["entite"]]["ombres"] = event["ombres"]
		_actors[event["entite"]]["pos"] = Vector2(event["case"])
		_add_floating("Monde des ombres" if event["ombres"] else "Sort des ombres", Color(0.75, 0.78, 0.9), Vector2(event["case"]))
		combat_state_changed.emit()
		return 0.35
	if type == Protocol.EVT_SUMMONED:
		_add_fighter_actor(event["combattant"])
		turn_order.assign(event["ordre"])
		combat_state_changed.emit()
		return 0.35
	if type == Protocol.EVT_TERRAIN:
		if str(event["etat"]).is_empty():
			_terrain.erase(event["case"])
		else:
			_terrain[event["case"]] = event["etat"]
		return 0.0
	if type == Protocol.EVT_EMBERS:
		for ember: Dictionary in event["braises"]:
			if int(ember["niveau"]) > 0:
				_embers[int(event["ombres"])][ember["case"]] = int(ember["niveau"])
			else:
				_embers[int(event["ombres"])].erase(ember["case"])
		return 0.0
	if type == Protocol.EVT_AURA:
		_auras[event["id"]] = {"lanceur": event["lanceur"], "taille": event["taille"]}
		return 0.2
	if type == Protocol.EVT_BEACON:
		_beacons[event["id"]] = {"case": event["case"], "lanceur": event["lanceur"], "equipe": event["equipe"], "ombres": event["ombres"],
			"porteur": event["porteur"]}
		return 0.2
	if type in [Protocol.EVT_AURA_ENDED, Protocol.EVT_BEACON_ENDED]:
		_auras.erase(event["id"])
		_beacons.erase(event["id"])
		return 0.0
	if type == Protocol.EVT_IMAGE:
		_images[event["id"]] = {"case": event["case"], "lanceur": event["lanceur"], "ombres": event["ombres"]}
		return 0.2
	if type == Protocol.EVT_IMAGE_ENDED:
		_images.erase(event["id"])
		if event["explose"]:
			_trap_flash = {"cases": event["cases"], "age": 0.0}
		return 0.3 if event["explose"] else 0.0
	if type == Protocol.EVT_STATUS:
		var affected: Dictionary = _actors[event["entite"]]
		affected["pa"] = event["pa"]
		affected["pm"] = event["pm"]
		var label := "+%d PA" % event["valeur"] if event["effet"] == Spell.EFFECT_GAIN_PA else "+%d PM" % event["valeur"] if event["effet"] == "gain_pm" \
			else "-%d PM" % event["valeur"]
		var color := Color(0.55, 0.8, 1.0)
		if event["effet"] == Spell.EFFECT_SHIELD:
			affected["bouclier"] = event["bouclier"]
			label = "+%d bouclier" % event["valeur"]
			color = element_color(event.get("element", ""), Color(1.0, 0.88, 0.45))
		elif event["effet"] == "devastation":
			affected["max_hp"] = event["pv_max"]
			label = "-%d PV max" % event["valeur"]
		elif event["effet"] == "tacle":
			label = "Taclé ! -%d PM" % event["valeur"]
		elif event["effet"] == "esquive":
			label = "Esquive %d %s" % [event["valeur"], str(event["carac"]).to_upper()]
		_add_floating(label, color, affected["pos"])
		combat_state_changed.emit()
		return 0.25
	if type == Protocol.EVT_REPUTATION:
		return 0.0
	if type == Protocol.EVT_REPUTATION_TIER:
		if _actors.has(world.player_id):
			_add_floating("%s !" % event["nom"], Color(1, 0.85, 0.3), _actors[world.player_id]["pos"])
		tier_reached.emit(event["nom"])
		return 0.6
	if type == Protocol.EVT_CLASS_SWITCHED:
		if mode != Mode.COMBAT:
			_load_exploration_actors()  # Le personnage change d'apparence avec sa classe.
		return 0.0
	if type == Protocol.EVT_CHARACTER:
		character_changed.emit()
		return 0.0
	if type == Protocol.EVT_INVENTORY:
		inventory_changed.emit()
		return 0.0
	if type == Protocol.EVT_REFUSED:
		if event["commande"] == Protocol.CMD_HARVEST:
			_harvest_bar = {}
		if event["commande"] == Protocol.CMD_BUY or event["commande"] == Protocol.CMD_SELL:
			trade_result.emit(event)
		if event["commande"] in [Protocol.CMD_FORGE, Protocol.CMD_INFUSE]:
			craft_result.emit(event)
		if event["commande"] == Protocol.CMD_DEPOSIT or event["commande"] == Protocol.CMD_WITHDRAW:
			chest_refused.emit(event)
		if event["commande"] == Protocol.CMD_PADDOCK:
			paddock_refused.emit(event)
		if event["commande"] == Protocol.CMD_PLOT and event["raison"] == Protocol.REASON_INVALID_COMMAND:
			notice.emit("Rien à fumer ici : il faut une ressource posée qui pousse encore, et du fumier.")
		if event["commande"] == Protocol.CMD_USE:
			notice.emit("Impossible d'utiliser ce meuble d'ici.")
		if event["commande"] == Protocol.CMD_ADMIN:
			notice.emit("Mot de passe incorrect." if event["raison"] == Protocol.REASON_NOT_ADMIN else "Commande admin impossible.")
		if event["commande"] == Protocol.CMD_EQUIP and _equip_refusals.has(event["raison"]):
			notice.emit(_equip_refusals[event["raison"]])
		if event["commande"] == Protocol.CMD_TALK and event["raison"] == Protocol.REASON_NOT_ENOUGH_ECUS:
			notice.emit("Pas assez de brumes pour cette chasse.")
		if event["commande"] == Protocol.CMD_TRAVEL:
			notice.emit(_travel_refusals.get(event["raison"], "Le voyage est impossible."))
		if event["commande"] in [Protocol.CMD_JOIN_COMBAT, Protocol.CMD_PARTY_INVITE, Protocol.CMD_PARTY_ANSWER, Protocol.CMD_PARTY_LEAVE,
				Protocol.CMD_WATCH_COMBAT, Protocol.CMD_COMBAT_LOCK]:
			notice.emit(_party_refusals.get(event["raison"], "Impossible pour l'instant."))
		if event.get("raison") == Protocol.REASON_QUEST_ITEM:
			notice.emit("Un objet de quête ne se jette ni ne se vend.")
		if event.get("raison") == Protocol.REASON_INVENTORY_OVERLOADED:
			notice.emit(CombatHud.OVERLOAD_TEXT)
		if event["commande"] == Protocol.CMD_CHAT:
			chat_refused.emit(event)
		if event["commande"] == Protocol.CMD_RELATIONS:
			notice.emit("Votre liste est pleine (%d noms)." % Relations.MAX_ENTRIES if event["raison"] == Protocol.REASON_LIST_FULL
				else "Pseudo invalide.")
		if event["commande"] == Protocol.CMD_EXCHANGE:
			exchange_refused.emit(event)
		elif event["raison"] == Protocol.REASON_IN_EXCHANGE:
			notice.emit("Terminez d'abord votre échange (ou annulez-le).")
		if event["commande"] == Protocol.CMD_REPORT:
			notice.emit("Vous avez déjà signalé ce joueur il y a peu." if event["raison"] == Protocol.REASON_ALREADY_REPORTED
				else "Ce joueur est introuvable : signalement impossible.")
		if event["commande"] == Protocol.CMD_HARVEST:
			notice.emit(_harvest_refusal_text(event["raison"], NO_CELL))
		if mode == Mode.COMBAT and _refusals.has(event["raison"]):
			combat_message.emit(_refusals[event["raison"]])
		return 0.0
	if type == Protocol.EVT_COMBAT_STARTED:
		_close_dialogue()
		_planned.clear()
		_glyphs.clear()
		_traps.clear()
		_images.clear()
		_embers = [{}, {}]
		_auras.clear()
		_beacons.clear()
		_terrain = {}
		_trap_flash = {}
		_load_combat_actors(event)
		turn_time_left = world.combat.time_left() if world.combat != null else 0.0
		combat_started.emit()
		return 0.3
	if type == Protocol.EVT_PLACED:
		_actors[event["entite"]]["pos"] = Vector2(event["case"])
		return 0.0
	if type == Protocol.EVT_WATCH_STARTED:
		_close_dialogue()
		_follow_pending = []
		_glyphs.clear()
		_traps.clear()
		if world.combat != null:
			_load_combat_from_state()
			turn_time_left = world.combat.time_left()
			announce_combat()
			combat_message.emit("Vous regardez le combat.")
		return 0.3
	if type == Protocol.EVT_WATCH_ENDED:
		mode = Mode.EXPLORATION
		_terrain = {}  # Myrmidon : décor démoli ou gelé rendu tel quel après le combat.
		selected_spell = ""
		turn_order.clear()
		_placement.clear()
		_load_exploration_actors()
		exploration_resumed.emit()
		notice.emit("Le combat est fini." if event["fini"] else "Vous ne regardez plus le combat.")
		return 0.0
	if type == Protocol.EVT_FIGHTER_JOINED:
		var joined: Dictionary = event["combattant"]
		if not _actors.has(joined["id"]):
			_add_fighter_actor(joined)
			combat_message.emit("%s rejoint le combat." % joined["nom"])
		_actors[joined["id"]]["pos"] = Vector2(joined["case"])
		combat_state_changed.emit()
		return 0.0
	if type == Protocol.EVT_READY:
		if event["entite"] != world.player_id:
			combat_message.emit("%s est prêt." % _actor_name(event["entite"]))
		else:
			combat_message.emit("Prêt : en attente des autres joueurs…")
		return 0.0
	if type == Protocol.EVT_FIGHTER_AWAY:
		combat_message.emit(("%s est déconnecté : ses tours passent." if event["absent"] else "%s est de retour.") % _actor_name(event["entite"]))
		return 0.0
	if type == Protocol.EVT_FIGHT_BEGINS:
		_placement.clear()
		turn_time_left = 0.0
		turn_order.assign(event["ordre"])
		combat_message.emit("Le combat commence !")
		return 0.4
	if type == Protocol.EVT_TURN_STARTED:
		current_turn = event["entite"]
		if current_turn != world.player_id and is_hero(current_turn):
			_take_control(current_turn)  # Mode héros : le joueur joue chacun de ses héros à son tour.
		turn_time_left = float(event.get("duree", 0.0))
		if current_turn != acting_id():
			_planned.clear()  # Mort pendant son tour : rien ne part au tour suivant.
		var playing: Dictionary = _actors[current_turn]
		playing["pa"] = event["pa"]
		playing["pm"] = event["pm"]
		playing["bouclier"] = 0  # Le bouclier tombe au début de son tour.
		combat_state_changed.emit()
		if current_turn == acting_id():
			combat_message.emit("À vous de jouer !" if current_turn == world.player_id else "À votre serviteur : %s" % _actor_name(current_turn))
			return 0.0
		return 0.35
	if type == Protocol.EVT_SPELL_CAST:
		var caster: Dictionary = _actors[event["entite"]]
		caster["pa"] = event["pa"]
		combat_state_changed.emit()
		caster["attaque"] = ATTACK_TIME
		if bool(event.get("ombres", false)) != viewer_in_shadow():
			_projections.append({"pos": Vector2(event.get("case", caster["pos"])), "age": 0.0})  # Vu de l'autre dimension : son ombre projetée.
			return 0.35
		# La case d'un piège ennemi reste secrète.
		if not event.get("cache", false) or caster["team"] == Fighter.TEAM_PLAYERS:
			_face_toward(caster, Vector2(event["cible"]))
		if int(event.get("arcs", 0)) > 0:
			_add_floating("Renforcé par %d arc%s" % [event["arcs"], "s" if int(event["arcs"]) > 1 else ""], ARC_COLOR, caster["pos"] + Vector2(0, -0.5))
		var spell: Spell = world.data.spells.get(event["sort"])
		if spell != null:
			_add_floating(spell.display_name, Color(1, 0.95, 0.7), caster["pos"])
		if event.get("critique", false):
			_add_floating("Coup critique !", Color(1.0, 0.6, 0.15), caster["pos"] + Vector2(0, -0.5))
		return 0.35
	if type == Protocol.EVT_STATES:
		var bearer: Dictionary = _actors[event["entite"]]
		bearer["pa"] = event["pa"]
		bearer["pm"] = event["pm"]
		bearer["etats"] = event["etats"]
		if event.has("retires"):
			_add_floating("États retirés", Color(1.0, 0.92, 0.6), bearer["pos"])
		if event.has("nouveau"):
			var label := state_text(event["nouveau"])
			var good: bool = event["nouveau"]["type"] == Spell.EFFECT_BONUS
			var color := Color(0.55, 0.85, 1.0) if good else Color(0.85, 0.6, 1.0)
			if event["nouveau"]["type"] == Spell.EFFECT_POISON:
				color = element_color(event["nouveau"]["element"], color)
			_add_floating(label, color, bearer["pos"])
		combat_state_changed.emit()
		return 0.25 if event.has("nouveau") or event.has("retires") else 0.0
	if type == Protocol.EVT_PUSHED:
		_actors[event["entite"]]["pos"] = Vector2(event["case"])
		return 0.25
	if type == Protocol.EVT_CHARGED:
		var charger: Dictionary = _actors[event["entite"]]
		charger["pos"] = Vector2(event["case"])
		_add_floating("Charge !", Color(1.0, 0.85, 0.45), charger["pos"] + Vector2(0, -0.5))
		combat_state_changed.emit()
		return 0.3
	if type == Protocol.EVT_ELEMENT_STATES:
		var bearer: Dictionary = _actors[event["entite"]]
		bearer["etats_elementaires"] = event["etats"]
		if event.has("element"):
			_add_floating(SpellsWindow.ELEMENT_LABELS.get(event["element"], event["element"]),
				element_color(event["element"]), bearer["pos"] + Vector2(0, -0.3))
		else:
			_add_floating(element_states_text(event["etats"]), Color(0.8, 0.68, 1.0), bearer["pos"] + Vector2(0, -0.3))
		combat_state_changed.emit()
		return 0.15
	if type == Protocol.EVT_SPELL_CREATED:
		var created: Spell = world.data.spells.get(event["sort"])
		if created != null:
			_add_floating("Sort créé : %s" % created.display_name, Color(0.8, 0.65, 1.0), _actors[event["entite"]]["pos"] + Vector2(0, -0.5))
		combat_state_changed.emit()
		return 0.3
	if type == Protocol.EVT_GLYPH:
		_glyphs[event["id"]] = {"cases": event["cases"], "equipe": event["equipe"], "sort": event["sort"],
			"lanceur": event["lanceur"], "element": event.get("element", ""), "ombres": event.get("ombres", false), "fumee": event.get("fumee", false)}
		if event.has("centre"):
			# Horloge : les heures se dessinent dessus.
			_glyphs[event["id"]]["centre"] = event["centre"]
			_glyphs[event["id"]]["midi"] = event["midi"]
		return 0.2
	if type == Protocol.EVT_GLYPH_ENDED:
		_glyphs.erase(event["id"])
		return 0.0
	if type == Protocol.EVT_TRAP:
		if event["equipe"] == Fighter.TEAM_PLAYERS or event.get("revele", false):
			_traps[event["id"]] = {"case": event["case"], "sort": event["sort"], "lanceur": event["lanceur"], "ombres": event.get("ombres", false),
				"equipe": event["equipe"], "declencheurs": event.get("declencheurs", [event["case"]])}
		return 0.0
	if type == Protocol.EVT_TRAP_ENDED:
		_traps.erase(event["id"])
		return 0.0
	if type == Protocol.EVT_TRAP_TRIGGERED:
		_traps.erase(event["id"])
		_trap_flash = {"cases": event["cases"], "age": 0.0}
		_add_floating("Piège : %s !" % event["sort"], Color(1.0, 0.55, 0.2), Vector2(event["case"]) + Vector2(0, -0.4))
		return 0.4
	if type == Protocol.EVT_PHASE:
		# Changement de phase d'un monstre : message de combat, et texte flottant qui dure assez pour
		# être lu.
		combat_message.emit(event["message"])
		_add_floating(event["message"], Color(1.0, 0.45, 0.85), _actors[event["entite"]]["pos"] + Vector2(0, -0.6),
			PHASE_FLOATING_LIFE)
		return 0.8
	if type == Protocol.EVT_DAMAGE:
		var target: Dictionary = _actors[event["entite"]]
		target["hp"] = event["pv"]
		target["bouclier"] = event.get("bouclier", 0)
		var text := "-%d" % event["valeur"]
		if int(event.get("absorbe", 0)) > 0:
			text += "  (%d absorbés)" % event["absorbe"]
		if event.get("source", "") == "poison":
			text += " (poison)"
		elif event.get("source", "") == "choc":
			text += " (choc)"
		elif event.get("source", "") == "epines":
			text += " (épines)"
		_add_floating(text, element_color(event.get("element", ""), Color(1, 0.35, 0.3)), target["pos"])
		combat_state_changed.emit()
		return 0.25
	if type == Protocol.EVT_HEAL:
		var healed: Dictionary = _actors[event["entite"]]
		healed["hp"] = event["pv"]
		_add_floating("+%d" % event["valeur"], element_color(event.get("element", ""), Color(0.45, 1, 0.45)), healed["pos"])
		combat_state_changed.emit()
		return 0.25
	if type == Protocol.EVT_DIED:
		_actors[event["entite"]]["alive"] = false
		return 0.3
	if type == Protocol.EVT_COMBAT_ENDED:
		current_turn = ""
		_planned.clear()
		_end_delay_done = false
		combat_ended.emit(event)  # Le récap s'affiche sans bloquer : l'exploration reprend aussitôt.
		return 0.0
	if type == Protocol.EVT_EXPLORATION:
		mode = Mode.EXPLORATION
		_terrain = {}  # Myrmidon : décor démoli ou gelé rendu tel quel après le combat.
		for hero: Dictionary in world.heroes:
			if hero["controle"] and hero["id"] != world.player_id:
				connection.control(hero["id"])  # Mode héros : retour au héros contrôlé hors combat.
				character_changed.emit()
		selected_spell = ""
		turn_order.clear()
		_load_exploration_actors()
		exploration_resumed.emit()
		if event.has("reveil"):
			notice.emit(wake_up_text(event["reveil"]))
	return 0.0


## Où l'on se réveille après une défaite (`reveil` de EVT_COMBAT_ENDED et EVT_EXPLORATION).
static func wake_up_text(wake_up: Dictionary) -> String:
	if str(wake_up.get("passage", "")).is_empty():
		return "Vous vous réveillez au point de départ, un peu groggy."
	return "Vous vous réveillez près de la Pierre de Passage « %s », un peu groggy." % wake_up["nom"]


## « +100 Force (2 tours) », « −2 PM (1 tour) », « Poison 5 Givre (3 tours) ».
## « Flamme · Flamme · Givre » (états élémentaires, du plus ancien au plus récent).
static func element_states_text(states: Array) -> String:
	var names: PackedStringArray = []
	for element: String in states:
		names.append(SpellsWindow.ELEMENT_LABELS.get(element, element))
	return " · ".join(names)


static func state_text(state: Dictionary) -> String:
	var turns := int(state["tours"])
	var duration := "%d tour%s" % [turns, "s" if turns > 1 else ""]
	if state["type"] == Spell.EFFECT_POISON:
		return "Poison %d %s (%s)" % [state["valeur"], SpellsWindow.ELEMENT_LABELS.get(state["element"], state["element"]), duration]
	if state["type"] == Spell.EFFECT_STATE:
		return "%s (%s)" % [STATE_NAMES.get(state.get("etat", ""), state.get("etat", "")), duration]
	if state["type"] == Spell.EFFECT_PULSE:
		return "Pulsion %d %s (dans %d tour%s)" % [state["valeur"], SpellsWindow.ELEMENT_LABELS.get(state["element"], state["element"]), state.get("delai", 2),
			"s" if int(state.get("delai", 2)) > 1 else ""]
	if state["type"] == Combat.SECONDS:
		return "Secondes volées ×%d (%s)" % [state["valeur"], duration]
	if state["type"] == Fighter.RAGE:
		return "Rancune ×%d (+%d %% de dégâts)" % [state["valeur"], Fighter.RAGE_BONUS * int(state["valeur"])]
	if state["type"] in [Spell.EFFECT_ARMOR, Spell.EFFECT_FROSTBITE]:
		return "%s ×%d (%s)" % ["Blindage" if state["type"] == Spell.EFFECT_ARMOR else "Gelures", state["valeur"], duration]
	if state["type"] in [Spell.EFFECT_HERESY, Combat.FAITH]:
		return "%s ×%d" % ["Hérésie" if state["type"] == Spell.EFFECT_HERESY else "Foi", state["valeur"]]
	if state["type"] == Spell.EFFECT_STATE and state.get("etat") == Spell.STATE_PROVOKED:
		return "Provoqué : −%d %% de dégâts contre les autres (%s)" % [state["valeur"], duration]
	if state["type"] == Spell.EFFECT_SHADOW_WEAPON:
		return "Arme d'obscurité %d %s (à son prochain tour)" % [state["valeur"], SpellsWindow.ELEMENT_LABELS.get(state["element"], state["element"])]
	var carac: String = CARAC_NAMES.get(state["carac"], state["carac"])
	if state["carac"] == "resistance":
		carac = "Rés. %s %%" % SpellsWindow.ELEMENT_LABELS.get(state["element"], state["element"])
	return "%s%d %s (%s)" % ["+" if state["type"] == Spell.EFFECT_BONUS else "−", state["valeur"], carac, duration]


## Un texte au même endroit qu'un autre tout juste apparu attend son tour (âge négatif), pour ne pas
## s'y superposer : les sorts enchaînés affichent tout à la fois.
func _add_floating(text: String, color: Color, grid_pos: Vector2, life := FLOATING_LIFE) -> void:
	# Plusieurs textes sur une même case : décalés dans le temps, et chacun une ligne plus haut (3 au plus)
	# que ceux encore affichés, pour ne pas se superposer.
	var delay := 0.0
	var row := 0
	for other in _floating:
		if (other["pos"] as Vector2).distance_to(grid_pos) < 0.3 and other["age"] < other["life"]:
			row = mini(maxi(row, other["row"] + 1), 3)
			if other["age"] < FLOATING_STAGGER:
				delay = maxf(delay, FLOATING_STAGGER - other["age"])
	_floating.append({"text": text, "color": color, "pos": grid_pos, "age": -delay, "life": life, "row": row})


func _load_exploration_actors() -> void:
	_actors.clear()
	_group_walks.clear()
	_actors[world.player_id] = _new_actor(Vector2(world.position_of(world.player_id)), world.player_voie, 0, world.player_name, 1, 1)
	_actors[world.player_id]["race"] = world.character.race_id
	for group: Dictionary in world.groups():
		_add_group_actor(group)
	for other: Dictionary in world.other_players():
		_add_player_actor(other)


## Un autre joueur de la carte (multijoueur) : { id, nom, race, voie, palier, case, assis }.
func _add_player_actor(other: Dictionary) -> void:
	var data := _new_actor(Vector2(other["case"]), other["voie"], 0, other["nom"], 1, 1)
	data["race"] = other["race"]
	data["assis"] = other.get("assis", false)
	data["palier"] = other.get("palier", "")
	_actors[other["id"]] = data


func _add_group_actor(group: Dictionary) -> void:
	var monster_ids: Array = group["monstres"]
	var data := _new_actor(Vector2(group["case"]), monster_ids[0], 1, group_label(monster_ids, world.data), 1, 1)
	data["count"] = monster_ids.size()
	data["members"] = monster_ids.duplicate()
	_actors[group["id"]] = data


## Bulle d'un groupe : chaque monstre sur sa ligne, son palier devant (« P1 Loup des collines »).
static func group_lines(monster_ids: Array, data: GameData) -> String:
	var lines: PackedStringArray = []
	for monster_id: String in monster_ids:
		var monster: Dictionary = data.monsters.get(monster_id, {}) if data != null else {}
		lines.append("P%d %s%s" % [int(monster.get("palier", 1)), monster.get("nom", monster_id), " (élite)" if monster.get("elite", false) else ""])
	return "\n".join(lines)


## Menace d'un combat contre ces paliers de monstres pour le personnage (GDD § 4.5) : « Menace :
## faible (gains × 0,5) ».
static func threat_line(monster_tiers: Array, character: Character) -> String:
	var factor := Progression.difficulty(monster_tiers, [Progression.player_tier(character.reputation())])
	return "Menace : %s (gains × %s)" % [Progression.threat_name(factor), CombatHud.difficulty_text(factor)]


## Nom affiché d'un groupe : « Loup des collines », ou « Groupe : 2 × Rat des galeries, Grouilleur ».
static func group_label(monster_ids: Array, data: GameData) -> String:
	var counts := {}
	for monster_id: String in monster_ids:
		counts[monster_id] = int(counts.get(monster_id, 0)) + 1
	var parts: PackedStringArray = []
	for monster_id: String in counts:
		var monster_name: String = data.monsters[monster_id]["nom"] if data != null and data.monsters.has(monster_id) else monster_id
		parts.append(monster_name if counts[monster_id] == 1 else "%d × %s" % [counts[monster_id], monster_name])
	if monster_ids.size() == 1:
		return parts[0]
	return "Groupe : %s" % ", ".join(parts)


func _load_combat_actors(event: Dictionary) -> void:
	mode = Mode.COMBAT
	_actors.clear()
	_group_walks.clear()
	for snapshot: Dictionary in event["combattants"]:
		_add_fighter_actor(snapshot)
	_placement.assign(event["placement"])
	current_turn = ""
	turn_order.clear()


## Un combattant (comme `Fighter.to_dict`).
func _add_fighter_actor(snapshot: Dictionary) -> void:
	var data := _new_actor(Vector2(snapshot["case"]), snapshot["type"], snapshot["equipe"], snapshot["nom"], snapshot["pv"], snapshot["pv_max"])
	data["pa"] = snapshot["pa"]
	data["pm"] = snapshot["pm"]
	data["race"] = snapshot.get("race", "")
	_actors[snapshot["id"]] = data


func _new_actor(pos: Vector2, kind: String, team: int, actor_name: String, hp: int, max_hp: int) -> Dictionary:
	return {"pos": pos, "kind": kind, "team": team, "name": actor_name, "hp": hp, "max_hp": max_hp,
		"pa": 0, "pm": 0, "alive": true, "count": 1, "facing": 1.0, "phase": 0.0, "race": ""}


## Tourne un personnage vers une case (pour attaquer, lancer un sort…).
func _face_toward(data: Dictionary, target: Vector2) -> void:
	var delta := IsoGrid.grid_to_screen(target) - IsoGrid.grid_to_screen(data["pos"])
	if absf(delta.x) > 0.5:
		data["facing"] = signf(delta.x)
	if absf(delta.y) > 0.5:
		data["dos"] = delta.y < 0.0
	if delta.length() > 0.5:
		data["cap"] = Sprites.direction_of(delta)


## Recalcule les zones affichées en combat (déplacement, portée du sort).
func _refresh_overlays() -> void:
	_reachable.clear()
	_range_visible.clear()
	_range_hidden.clear()
	var fighter := player_fighter()
	if can_plan() and fighter != null:
		var spell: Spell = fighter.get_spell(selected_spell)
		if spell != null:
			var spell_range := world.combat.spell_range(fighter, spell)
			_range_visible.assign(spell_range["visibles"])
			_range_hidden.assign(spell_range["masquees"])
		else:
			_reachable = world.combat.reachable_cells(fighter)
	combat_state_changed.emit()
	_update_preview()


# --- Dessin ------------------------------------------------------------------------------------

func _draw() -> void:
	if world == null:
		return
	var map := _map
	var tactical_view := mode == Mode.COMBAT and tactical
	var shadow := viewer_in_shadow()
	Art.shadow = shadow  # Décor du Monde des ombres presque en noir et blanc, assombri, puis teinté de bleu.
	if tactical_view:
		_draw_tactical_ground(map)
	else:
		_draw_ground(map)
	Art.shadow = false
	if shadow:
		draw_rect(map.screen_rect(), SHADOW_GROUND)

	if mode == Mode.COMBAT:
		_draw_ground_marks()
		_draw_placement_markers()
		_draw_cells(_reachable.keys(), COLOR_REACHABLE)
		_draw_cells(_range_hidden, COLOR_RANGE_HIDDEN)
		_draw_cells(_range_visible, COLOR_RANGE)
		_draw_cells(_enemy_reach, COLOR_ENEMY_REACH)
		_draw_polygons(_enemy_reach.map(func(cell: Vector2i) -> PackedVector2Array: return _scaled_diamond(IsoGrid.cell_to_screen(cell), 0.86)), [],
			[COLOR_ENEMY_REACH_EDGE], 1.5, true)
		var fighter := player_fighter()
		if selected_spell != "" and _hovered in _range_visible and fighter != null:
			var spell: Spell = fighter.get_spell(selected_spell)
			if spell != null:
				_draw_cells(world.combat.spell_zone(fighter, spell, _hovered).filter(func(c: Vector2i) -> bool: return map.is_inside(c)), COLOR_ZONE)
				for entry: Dictionary in _spell_preview.values():
					if entry.has("arrivee"):
						var arrival := _scaled_diamond(IsoGrid.cell_to_screen(entry["arrivee"]), 0.8)
						arrival.append(arrival[0])
						draw_polyline(arrival, element_color("impie"), 3.0)
		for command in _planned:
			if command.has("cible"):
				draw_colored_polygon(_scaled_diamond(IsoGrid.cell_to_screen(command["cible"]), 0.6), COLOR_PLANNED)
	else:
		_draw_exit_halos()
		_draw_passage_halos(map)
	_draw_polygons(_preview.map(func(cell: Vector2i) -> PackedVector2Array: return _scaled_diamond(IsoGrid.cell_to_screen(cell), 0.35)), [COLOR_PATH])
	if map.is_inside(_hovered):
		var walkable: bool = (map.is_walkable_in_combat(_hovered) or _terrain.has(_hovered)) and _terrain.get(_hovered) != Combat.ICE_WALL if mode == Mode.COMBAT else map.is_walkable(_hovered)
		var color := COLOR_HOVER_OK if walkable else COLOR_HOVER_KO
		draw_colored_polygon(IsoGrid.diamond(IsoGrid.cell_to_screen(_hovered)), color)

	# Objets en relief et personnages, du fond vers l'avant.
	var drawables: Array = []
	if tactical_view:
		_draw_tactical_pieces(map)
		_draw_spell_preview(44.0 if Options.tactical_pawns else 90.0)
		_draw_floating_texts()
		return
	for cell: Vector2i in map.obstacles:
		if (map.obstacles[cell] not in GameMap.FLAT_OBSTACLES or map.resource_nodes.has(cell)) and not _terrain.has(cell):  # Coin de pêche compris.
			drawables.append([IsoGrid.depth(Vector2(cell)), "obstacle", cell])
	for actor_id: String in _actors:
		var data: Dictionary = _actors[actor_id]
		if data["alive"] and (mode != Mode.COMBAT or is_seen(data)):
			drawables.append([IsoGrid.depth(data["pos"]) + 0.01, "acteur", actor_id])
	for image: Dictionary in _images.values() if mode == Mode.COMBAT else []:
		if image["ombres"] == viewer_in_shadow() and _actors.has(image["lanceur"]):
			drawables.append([IsoGrid.depth(Vector2(image["case"])) + 0.005, "image", image])
	if mode == Mode.EXPLORATION:
		for npc in map.npcs:
			drawables.append([IsoGrid.depth(Vector2(npc["case"])) + 0.01, "pnj", npc])
	for decor: Dictionary in map.decors:
		# Un bâtiment passe derrière ce qui se tient devant ses faces visibles.
		var footprint: Array = Art.manifest()["images"].get(decor["image"], {}).get("emprise", [1, 1])
		drawables.append([IsoGrid.depth(Vector2(decor["case"])) - (minf(float(footprint[0]), float(footprint[1])) - 1.0), "decor", decor])
	drawables.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])
	for drawable: Array in drawables:
		Art.shadow = shadow and drawable[1] in ["decor", "obstacle"]
		if drawable[1] == "acteur":
			_draw_actor(drawable[2])
		elif drawable[1] == "image":
			var caster: Dictionary = _actors[drawable[2]["lanceur"]]
			_draw_figure(drawable[2]["lanceur"], _look_of(drawable[2]["lanceur"], caster), caster["kind"], IsoGrid.cell_to_screen(drawable[2]["case"]),
				caster["facing"], false, 0.0, {}, IMAGE_TINT)
		elif drawable[1] == "pnj":
			_draw_npc(drawable[2])
		elif drawable[1] == "decor":
			Art.draw(self, drawable[2]["image"], IsoGrid.cell_to_screen(drawable[2]["case"]), {}, false, _scenery_tint())
		else:
			_draw_obstacle(drawable[2], map.obstacles[drawable[2]])
	Art.shadow = false
	if mode == Mode.EXPLORATION:
		_draw_exit_arrows(map)
		_draw_door_marks(map)
		if world.map == _map:
			for fight: Dictionary in world.fights():
				_draw_fight_swords(fight)  # Par-dessus le décor : jamais cachées derrière un arbre.
	_draw_spell_preview(90.0)
	_draw_harvest_bar()
	_draw_floating_texts()


## Barre de la récolte en cours, au-dessus du joueur, tant qu'il n'a pas bougé.
## Ombre : le joueur (le héros qu'il joue) est-il dans le Monde des ombres ? Le combat se voit depuis sa dimension.
func viewer_in_shadow() -> bool:
	return mode == Mode.COMBAT and bool(_actors.get(world.player_id, {}).get("ombres", false))


## Un combattant se voit-il depuis la dimension du joueur ? Un invisible de l'autre camp ne se voit pas.
func is_seen(actor: Dictionary) -> bool:
	return actor.get("ombres", false) == viewer_in_shadow() and not _unseen_invisible(actor)


## Invisible de l'autre camp que le joueur : ni vu, ni lueur dans les ombres.
func _unseen_invisible(actor: Dictionary) -> bool:
	return _has_named_state(actor, Spell.STATE_INVISIBLE) and actor["team"] != _actors.get(world.player_id, {}).get("team", Fighter.TEAM_PLAYERS)


static func _has_named_state(actor: Dictionary, state_name: String) -> bool:
	return actor.get("etats", []).any(func(state: Dictionary) -> bool: return state.get("etat") == state_name)


func _draw_harvest_bar() -> void:
	var player: Dictionary = _actors.get(world.player_id, {})
	if _harvest_bar.is_empty() or mode != Mode.EXPLORATION or player.get("pos") != _harvest_bar["pos"] or _time >= _harvest_bar["fin"]:
		return
	var bar := Rect2(IsoGrid.grid_to_screen(player["pos"]) + Vector2(-25, -110), Vector2(50, 6))
	draw_rect(bar, Color(0, 0, 0, 0.7))
	draw_rect(Rect2(bar.position, Vector2(bar.size.x * (1.0 - (_harvest_bar["fin"] - _time) / _harvest_bar["duree"]), bar.size.y)),
		Color(0.6, 0.95, 0.5))
	queue_redraw()


func _draw_floating_texts() -> void:
	var font := ThemeDB.fallback_font
	for text in _floating:
		if text["age"] < 0.0:
			continue  # Pas encore apparu (voir `_add_floating`).
		# Centré au-dessus de la case, assez large pour un long message (changement de phase).
		var width := maxf(200.0, font.get_string_size(text["text"], HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x + 8.0)
		# Monte pendant une seconde, puis reste en place (texte qui dure plus longtemps).
		var text_pos := IsoGrid.grid_to_screen(text["pos"]) + Vector2(-width / 2.0, -60 - 22 * text["row"] - 30 * minf(text["age"], FLOATING_LIFE))
		# Recalé pour rester entier entre les bandes (combattant au bord de la carte).
		var text_width := font.get_string_size(text["text"], HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x + 8.0
		var text_box := Rect2(text_pos + Vector2((width - text_width) / 2.0, -16.0), Vector2(text_width, 22.0))
		text_pos += _fit_on_screen(text_box).position - text_box.position
		var color: Color = text["color"]
		color.a = 1.0 - maxf(0.0, text["age"] - (text["life"] - 0.4)) / 0.4
		draw_string_outline(font, text_pos, text["text"], HORIZONTAL_ALIGNMENT_CENTER, width, 16, 4, Color(0, 0, 0, color.a))
		draw_string(font, text_pos, text["text"], HORIZONTAL_ALIGNMENT_CENTER, width, 16, color)


## Au-dessus de chaque combattant que toucherait le sort choisi : ses dégâts (« -12 à 18 ») et soins
## (« +5 à 8 ») prévus, à la couleur de l'élément, sur une étiquette sombre. `height` : hauteur
## au-dessus des pieds (personnages ou pions).
func _draw_spell_preview(height: float) -> void:
	var font := ThemeDB.fallback_font
	for actor_id: String in _spell_preview:
		if not _actors.has(actor_id):
			continue
		var lines := preview_lines(_spell_preview[actor_id])
		var spot := IsoGrid.grid_to_screen(_actors[actor_id]["pos"]) + Vector2(0, -height)
		# La pile d'étiquettes reste entière à l'écran : descendue si elle dépasse en haut.
		var stack := Rect2(spot + Vector2(0, -16.0 - 22.0 * (lines.size() - 1)), Vector2(0, 22.0 * lines.size()))
		spot.y += _fit_on_screen(stack).position.y - stack.position.y
		for i in range(lines.size() - 1, -1, -1):
			var text: String = lines[i][0]
			var width := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x
			var box := _fit_on_screen(Rect2(spot + Vector2(-width / 2.0 - 5.0, -16.0), Vector2(width + 10.0, 20.0)))
			draw_rect(box, UiTheme.TOOLTIP_FILL)
			draw_rect(box, Color(lines[i][1], 0.9), false, 1.5)
			draw_string_outline(font, box.position + Vector2(5, 15), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, 4, Color.BLACK)
			draw_string(font, box.position + Vector2(5, 15), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, lines[i][1])
			spot.y -= 22.0


## `box` (en coordonnées de la carte) décalée pour tenir dans la partie visible du jeu, entre les
## bandes et au-dessus de la barre (`ScreenLayout.visible_rect`).
func _fit_on_screen(box: Rect2) -> Rect2:
	var to_screen := get_global_transform_with_canvas()
	var area := to_screen.affine_inverse() * ScreenLayout.visible_rect(get_viewport_rect().size)
	return ScreenLayout.fit_inside(box, area)


## Lignes d'une prévisualisation (`Combat.spell_preview`) : [texte, couleur], dégâts puis soins.
static func preview_lines(entry: Dictionary) -> Array:
	var lines := []
	var element: String = entry.get("element", "")
	if entry.has("degats"):
		lines.append([_range_text("-", entry["degats"]), element_color(element, Color(1, 0.35, 0.3))])
	if entry.has("soin"):
		lines.append([_range_text("+", entry["soin"]), element_color(element, Color(0.45, 1, 0.45)) if not entry.has("degats") else Color(0.45, 1, 0.45)])
	if entry.has("heure"):
		lines.append(["vers %d h" % entry["heure"], element_color("impie")])
	return lines


## « -12 à 18 », ou « -12 » si le minimum et le maximum sont égaux.
static func _range_text(sign_text: String, values: Array) -> String:
	if int(values[0]) == int(values[1]):
		return "%s%d" % [sign_text, values[0]]
	return "%s%d à %d" % [sign_text, values[0], values[1]]


## Mode tactique : fond uni, cases à plat en damier, eau en trous, sans décor ni touffes.
func _draw_tactical_ground(map: GameMap) -> void:
	draw_rect(map.screen_rect(), TACTICAL_BACKGROUND)
	var cells: Array = []
	var colors: Array = []
	var holes: Array = [[], []]  # Trous (sans liseré : une rivière fait une seule tranchée) : polygones, couleurs.
	for cell: Vector2i in map.cells():
		var diamond := IsoGrid.diamond(IsoGrid.cell_to_screen(cell))
		if not map.obstacles.has(cell) or _terrain.has(cell):
			cells.append(diamond)
			colors.append(TACTICAL_ICE if _terrain.get(cell) in ["gel", Combat.ICE_WALL] else TACTICAL_CELLS[posmod(cell.x + cell.y, 2)])
		elif map.obstacles[cell] in Combat.SEE_THROUGH_OBSTACLES:
			_add_hole(map, cell, diamond, holes)
	_draw_polygons(cells, colors, [TACTICAL_EDGE])
	_draw_polygons(holes[0], holes[1])


## Trou du mode tactique (à la place de l'eau), ajouté à `holes` (polygones, couleurs) : un fond noir, et la paroi du fond
## (bords haut-gauche et haut-droite) éclairée là où la case voisine n'est pas un trou, comme une tranchée vue d'au-dessus.
func _add_hole(map: GameMap, cell: Vector2i, diamond: PackedVector2Array, holes: Array) -> void:
	holes[0].append(diamond)
	holes[1].append(TACTICAL_HOLE)
	# Haut, droite, bas, gauche ; le fond est un losange plus petit, un peu plus bas.
	var center := (diamond[0] + diamond[2]) / 2.0
	var bottom: Array[Vector2] = []
	for corner in diamond:
		bottom.append(center + (corner - center) * 0.72 + Vector2(0, 3))
	# Voisine du bord haut-gauche : (x − 1, y) ; du bord haut-droite : (x, y − 1).
	if not _is_hole(map, cell + Vector2i(-1, 0)):
		holes[0].append(PackedVector2Array([diamond[3], diamond[0], bottom[0], bottom[3]]))
		holes[1].append(TACTICAL_HOLE_WALLS[0])
	if not _is_hole(map, cell + Vector2i(0, -1)):
		holes[0].append(PackedVector2Array([diamond[0], diamond[1], bottom[1], bottom[0]]))
		holes[1].append(TACTICAL_HOLE_WALLS[1])


func _is_hole(map: GameMap, cell: Vector2i) -> bool:
	return map.obstacles.get(cell, "") in Combat.SEE_THROUGH_OBSTACLES


## Mode tactique : obstacles qui bloquent la vue en blocs bas, combattants dessinés comme hors mode
## tactique ou, selon `Options.tactical_pawns`, en pions (couleur du camp, initiale, barre de PV), du
## fond vers l'avant.
func _draw_tactical_pieces(map: GameMap) -> void:
	var drawables: Array = []
	for cell: Vector2i in map.obstacles:
		if map.obstacles[cell] not in Combat.SEE_THROUGH_OBSTACLES and not _terrain.has(cell):
			drawables.append([IsoGrid.depth(Vector2(cell)), "", cell])
	for cell: Vector2i in _terrain:  # Arcaniste : mur de glace en bloc bas.
		if _terrain[cell] == Combat.ICE_WALL:
			drawables.append([IsoGrid.depth(Vector2(cell)), "", cell])
	for actor_id: String in _actors:
		if _actors[actor_id]["alive"]:
			drawables.append([IsoGrid.depth(_actors[actor_id]["pos"]) + 0.01, actor_id, NO_CELL])
	drawables.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])
	var font := ThemeDB.fallback_font
	for drawable: Array in drawables:
		if drawable[1] == "":
			_draw_block(IsoGrid.cell_to_screen(drawable[2]), 14, TACTICAL_BLOCK)
			continue
		if not Options.tactical_pawns:
			_draw_actor(drawable[1])
			continue
		var data: Dictionary = _actors[drawable[1]]
		var base := IsoGrid.grid_to_screen(data["pos"])
		var color: Color = COLOR_TEAM[clampi(data["team"], 0, 1)]
		color.a = 1.0
		if drawable[1] == current_turn:
			draw_colored_polygon(_ellipse(base, 22, 11), Color(1, 1, 1, 0.35))
		draw_colored_polygon(_ellipse(base, 15, 7.5), color.darkened(0.45))
		var head := base + Vector2(0, -16)
		draw_circle(head, 12, color)
		draw_arc(head, 12, 0, TAU, 24, Color(0, 0, 0, 0.7), 2.0)
		var initial := str(data.get("name", "?")).left(1).to_upper()
		draw_string(font, head + Vector2(-12, 6), initial, HORIZONTAL_ALIGNMENT_CENTER, 24, 16, Color.WHITE)
		var ratio := clampf(float(data["hp"]) / maxf(1.0, data["max_hp"]), 0.0, 1.0)
		var bar := Rect2(base + Vector2(-15, -36), Vector2(30, 4))
		draw_rect(bar, Color(0, 0, 0, 0.7))
		draw_rect(Rect2(bar.position, Vector2(bar.size.x * ratio, bar.size.y)), Color(0.3, 0.85, 0.3) if ratio > 0.3 else Color(0.9, 0.3, 0.2))


## Couleurs d'une glyphe (fond, liseré) : celles de l'élément de ses effets, sinon de l'équipe de
## son lanceur.
static func glyph_colors(glyph: Dictionary) -> Array[Color]:
	if glyph.get("fumee", false):  # Écran de fumée du Rôdeur.
		return [Color(0.55, 0.55, 0.55, 0.55), Color(0.8, 0.8, 0.8, 0.8)]
	var element: String = glyph.get("element", "")
	if element.is_empty():
		var team := clampi(int(glyph["equipe"]), 0, 1)
		return [COLOR_GLYPH[team], COLOR_GLYPH_EDGE[team]]
	var color := element_color(element)
	return [Color(color, 0.32), Color(color, 0.85)]


## Glyphes (cases teintées et liserés), pièges de l'équipe du joueur, explosion d'un piège.
func _draw_ground_marks() -> void:
	if viewer_in_shadow():  # Lueurs des cases occupées dehors, sans savoir qui est qui.
		for actor: Dictionary in _actors.values():
			if actor["alive"] and not actor.get("ombres", false) and not _unseen_invisible(actor):  # Un invisible adverse n'en a pas.
				draw_colored_polygon(_ellipse(IsoGrid.grid_to_screen(actor["pos"]), 24, 12), Color(1.0, 1.0, 1.0, 0.55 + 0.15 * sin(_time * 2.0)))
	var stacks := {}  # Images rémanentes : case électrique qui pulse, nombre d'images empilées.
	for image: Dictionary in _images.values():
		if image["ombres"] == viewer_in_shadow():
			stacks[image["case"]] = stacks.get(image["case"], 0) + 1
	_draw_polygons(stacks.keys().map(func(cell: Vector2i) -> PackedVector2Array: return _scaled_diamond(IsoGrid.cell_to_screen(cell), 0.85)),
		[Color(IMAGE_GLOW, 0.3 + 0.12 * sin(_time * 5.0))], [IMAGE_GLOW], 2.0, true)
	for cell: Vector2i in stacks:
		if stacks[cell] > 1:
			var spot := IsoGrid.cell_to_screen(cell) + Vector2(14, 12)
			draw_string_outline(ThemeDB.fallback_font, spot, "×%d" % stacks[cell], HORIZONTAL_ALIGNMENT_LEFT, -1, 14, 4, Color.BLACK)
			draw_string(ThemeDB.fallback_font, spot, "×%d" % stacks[cell], HORIZONTAL_ALIGNMENT_LEFT, -1, 14, IMAGE_GLOW)
	for cell: Vector2i in _terrain:  # Myrmidon : eau gelée (glace claire) ; arbre ou rocher démoli (souche ou gravats).
		var center := IsoGrid.cell_to_screen(cell)
		if _terrain[cell] == Combat.ICE_WALL:  # Arcaniste : mur de glace, bloc de glace bleutée.
			_draw_block(center, 26, Color(0.7, 0.88, 1.0, 0.85))
		elif _terrain[cell] == "gel":
			var ice := _scaled_diamond(center, 0.96)
			draw_colored_polygon(ice, TACTICAL_ICE)
			ice.append(ice[0])
			draw_polyline(ice, Color(0.95, 1.0, 1.0, 0.9), 2.0)
		else:
			draw_colored_polygon(_ellipse(center, 14, 7), Color("5a3e26") if _map.obstacles.get(cell) == "arbre" else Color("7a7068"))
			draw_colored_polygon(_ellipse(center + Vector2(0, -3), 10, 5), Color("8a6a44") if _map.obstacles.get(cell) == "arbre" else Color("9a928a"))
	var embers: Dictionary = _embers[int(viewer_in_shadow())]  # Embrasement : orange de plus en plus vif, puis gris fumant.
	_draw_polygons(embers.keys().map(func(cell: Vector2i) -> PackedVector2Array: return _scaled_diamond(IsoGrid.cell_to_screen(cell), 0.9)),
		embers.keys().map(func(cell: Vector2i) -> Color: return Color(0.1, 0.08, 0.08, 0.95) if embers[cell] == Combat.CALCINED \
			else Color(1.0, 0.5 - 0.12 * embers[cell], 0.0, 0.5 + 0.15 * embers[cell] + 0.05 * sin(_time * 4.0 + cell.x))),
		embers.values().map(func(level: int) -> Color: return Color(0.5, 0.45, 0.42) if level == Combat.CALCINED else Color(1.0, 0.85, 0.3, 0.8)), 2.0)
	_draw_paladin_marks()
	for projection in _projections:
		draw_colored_polygon(_ellipse(IsoGrid.grid_to_screen(projection["pos"]), 16, 8), Color(0, 0, 0, 0.6 * (1.0 - projection["age"] / 1.5)))
	for glyph: Dictionary in _glyphs.values():
		if glyph.get("ombres", false) != viewer_in_shadow():
			continue
		var colors := glyph_colors(glyph)
		_draw_polygons(glyph["cases"].map(func(cell: Vector2i) -> PackedVector2Array: return _scaled_diamond(IsoGrid.cell_to_screen(cell), 0.92)),
			[colors[0]], [colors[1]], 2.0)
		if glyph.has("centre"):
			_draw_clock_hours(glyph["centre"], glyph["midi"], glyph["cases"])
	for trap: Dictionary in _traps.values():
		if trap.get("ombres", false) != viewer_in_shadow():
			continue
		for trigger: Vector2i in trap["declencheurs"]:
			var center := IsoGrid.cell_to_screen(trigger)
			for i in 5:
				var angle := TAU * i / 5.0
				var tip := center + Vector2(cos(angle) * 11.0, sin(angle) * 5.5)
				draw_line(center, tip, COLOR_TRAP if int(trap["equipe"]) == Fighter.TEAM_PLAYERS else COLOR_TRAP_FLASH, 2.0)
			draw_colored_polygon(_ellipse(center, 4, 2), COLOR_TRAP)
	if not _trap_flash.is_empty():
		var flash := COLOR_TRAP_FLASH
		flash.a *= 1.0 - _trap_flash["age"] / 0.6
		_draw_cells(_trap_flash["cases"], flash)


## Paladin : liseré doré des auras autour de leur lanceur (qu'elles suivent), balises et arcs qui crépitent entre elles.
func _draw_paladin_marks() -> void:
	for aura: Dictionary in _auras.values():
		var owner: Dictionary = _actors.get(aura["lanceur"], {})
		if owner.is_empty() or not owner["alive"] or owner.get("ombres", false) != viewer_in_shadow():
			continue
		_draw_polygons(Spell.circle_cells(Vector2i(owner["pos"].round()), int(aura["taille"])).map(
			func(cell: Vector2i) -> PackedVector2Array: return _scaled_diamond(IsoGrid.cell_to_screen(cell), 0.9)),
			[Color(AURA_COLOR, 0.3 + 0.06 * sin(_time * 2.0))], [Color(AURA_COLOR, 0.9)], 2.0)
	var points: Array = []
	for beacon_id: int in _beacons:
		var beacon: Dictionary = _beacons[beacon_id]
		var carrier: Dictionary = _actors.get(beacon["porteur"], {})
		var cell: Vector2i = Vector2i(carrier["pos"].round()) if not carrier.is_empty() else beacon["case"]
		points.append(beacon.merged({"id": beacon_id, "case": cell, "ombres": carrier.get("ombres", false) if not carrier.is_empty() else beacon["ombres"]}, true))
	for point: Dictionary in points:
		if point["ombres"] != viewer_in_shadow():
			continue
		var foot := IsoGrid.cell_to_screen(point["case"])
		if point["porteur"] == "":  # Balise : un piquet bleu.
			draw_line(foot, foot + Vector2(0, -26), Color(0.85, 0.88, 0.95), 3.0)
			draw_circle(foot + Vector2(0, -27), 4.5, ARC_COLOR)
			draw_colored_polygon(_ellipse(foot, 8, 4), Color(0.2, 0.25, 0.35, 0.7))
		else:
			draw_arc(foot + Vector2(0, -60), 7.0, 0.0, TAU, 16, ARC_COLOR, 2.0)
	for arc: Dictionary in Combat.link_beacons(points, current_map()):
		if arc["ombres"] != viewer_in_shadow():
			continue
		var from := IsoGrid.cell_to_screen(arc["a"]["case"]) + Vector2(0, -27)
		var to := IsoGrid.cell_to_screen(arc["b"]["case"]) + Vector2(0, -27)
		var zigzag: PackedVector2Array = [from]
		for i in range(1, 8):
			var normal := (to - from).orthogonal().normalized() * 5.0 * sin(_time * 18.0 + i * 2.1)
			zigzag.append(from.lerp(to, i / 8.0) + normal)
		zigzag.append(to)
		draw_polyline(zigzag, Color(ARC_COLOR, 0.35), 6.0)
		draw_polyline(zigzag, Color(1, 1, 1, 0.9), 2.0)


## Heures d'une horloge (Chronomancien), écrites droites sur chaque case du cadran.
func _draw_clock_hours(center: Vector2i, noon: Vector2i, cells: Array) -> void:
	var font := ThemeDB.fallback_font
	for hour in range(1, 13):
		var cell := Combat.clock_cell(center, noon, hour)
		if cell not in cells:
			continue
		var text_pos := IsoGrid.cell_to_screen(cell) + Vector2(-16, 5)
		draw_string_outline(font, text_pos, str(hour), HORIZONTAL_ALIGNMENT_CENTER, 32, 13, 4, Color(0.1, 0.05, 0.15))
		draw_string(font, text_pos, str(hour), HORIZONTAL_ALIGNMENT_CENTER, 32, 13, Color(1.0, 0.95, 0.8))


## Cases de placement : des cercles bleus (pour ne pas les confondre avec l'eau).
func _draw_placement_markers() -> void:
	for cell in _placement:
		var center := IsoGrid.cell_to_screen(cell)
		draw_colored_polygon(_ellipse(center, 15, 7.5), Color(COLOR_PLACEMENT, 0.3))
		var ring := _ellipse(center, 15, 7.5)
		ring.append(ring[0])
		draw_polyline(ring, COLOR_PLACEMENT, 2.5)


func _draw_cells(cells: Array, color: Color) -> void:
	_draw_polygons(cells.map(func(cell: Vector2i) -> PackedVector2Array: return IsoGrid.diamond(IsoGrid.cell_to_screen(cell))), [color])


## Polygones convexes en un seul tracé, de couleur `colors` (une par polygone, ou une pour tous ; aucune : sans fond), et leurs
## contours de couleur `edge_colors` (de même ; aucune : sans contour). Godot web ne réutilise jamais les numéros des tampons
## WebGL, et chaque polygone ou contour tracé en prend à chaque image : un tracé par case les épuisait au bout d'une heure de
## jeu environ (« Invalid array length » dans _glGenBuffers, jeu gelé).
func _draw_polygons(polygons: Array, colors: Array, edge_colors: Array = [], width := -1.0, antialiased := false) -> void:
	var points := PackedVector2Array()
	var indices := PackedInt32Array()
	var fill := PackedColorArray()
	var edges := PackedVector2Array()
	var edge_fill := PackedColorArray()
	for p in polygons.size():
		var polygon: PackedVector2Array = polygons[p]
		for i in range(2, polygon.size()):
			indices.append_array([points.size(), points.size() + i - 1, points.size() + i])
		for i in polygon.size():
			edges.append_array([polygon[i], polygon[(i + 1) % polygon.size()]])
			if not colors.is_empty():
				fill.append(colors[p % colors.size()])
			if not edge_colors.is_empty():
				edge_fill.append(edge_colors[p % edge_colors.size()])
		points.append_array(polygon)
	if not indices.is_empty() and not fill.is_empty():
		RenderingServer.canvas_item_add_triangle_array(get_canvas_item(), indices, points, fill)
	if not edges.is_empty() and not edge_fill.is_empty():
		draw_multiline_colors(edges, edge_fill, width, antialiased)


func _draw_ground(map: GameMap) -> void:
	var indoor := map.floor_kind == "parquet"
	var room: Dictionary = Art.manifest().get("interieurs", {}).get(map.id, {})
	if not room.is_empty():  # Intérieur en pixel art : la pièce entière, ses meubles posés par `_draw_obstacle`.
		draw_rect(map.screen_rect(), Color("1a140f"))
		draw_texture(Art.png(room["image"]), Vector2(room["coin"][0], room["coin"][1]))
		return
	# Un fond uni (herbe ou plancher) : pas de liseré entre les cases.
	draw_rect(map.screen_rect(), Art.color("bois") if indoor else Art.color("herbe"))
	# Herbe en pixel art (tuiles de 64 px de large, art/sol/herbe_<palette>.png), tirée par case.
	var grass := Art.png("sol/herbe_%s.png" % (map.palette if map.palette != "" else "brumerive")) if not indoor else null
	if grass != null:
		var tile := Vector2(64, grass.get_height())
		for cell: Vector2i in map.cells():
			draw_texture_rect_region(grass, Rect2(IsoGrid.cell_to_screen(cell) - tile / 2, tile), Rect2(Vector2(posmod((cell.x * 73856093) ^ (cell.y * 19349663), grass.get_width() / 64) * 64, 0), tile))
	_draw_polygons(_border_polygons, [Color("2b2118") if indoor else Color(0, 0, 0, 0.12)])
	var water: Array[Vector2i] = []
	for cell: Vector2i in map.cells():
		var center := IsoGrid.cell_to_screen(cell)
		if map.obstacles.get(cell) == "eau":
			water.append(cell)
		if indoor:
			Art.draw(self, "parquet", center)
	if not indoor:
		# Taches, touffes, fleurs et cailloux : toujours aux mêmes endroits, décalés des cases.
		for cell: Vector2i in map.cells():
			var pick := posmod(cell.x * 31 + cell.y * 17, 23)
			var offset := Vector2(posmod(cell.x * 13 + cell.y * 7, 21) - 10, posmod(cell.x * 5 + cell.y * 11, 9) - 4)
			var spot := IsoGrid.cell_to_screen(cell) + offset
			if pick < 5 and grass == null:
				Art.draw(self, "tache_claire" if pick % 2 == 0 else "tache_sombre", spot)
			elif pick < 9 and not map.ground.has(cell):
				Art.draw(self, Art.substitute("touffes"), spot)
			elif (pick == 11 or pick == 17) and map.is_walkable(cell) and not map.ground.has(cell):
				Art.draw(self, Art.substitute("fleurs" if pick == 11 else "cailloux"), spot)
	else:
		for cell: Vector2i in map.doors:
			Art.draw(self, "paillasson", IsoGrid.cell_to_screen(cell))
	# Chemins et eau : d'abord les bords, puis l'intérieur (les bords ne restent qu'au contour).
	for cell: Vector2i in map.ground:
		Art.draw(self, "chemin_bord", IsoGrid.cell_to_screen(cell))
	var path := Art.png("sol/chemin_%s.png" % (map.palette if map.palette != "" else "brumerive")) if grass != null else null
	for cell: Vector2i in map.ground:  # Terre battue en pixel art là où l'herbe l'est aussi, sinon le dessin uni.
		if path == null:
			Art.draw(self, "chemin", IsoGrid.cell_to_screen(cell))
		else:
			var tile := Vector2(64, path.get_height())
			draw_texture_rect_region(path, Rect2(IsoGrid.cell_to_screen(cell) - tile / 2, tile), Rect2(Vector2(posmod((cell.x * 19349663) ^ (cell.y * 83492791), path.get_width() / 64) * 64, 0), tile))
	for cell in water:
		Art.draw(self, "eau_rive", IsoGrid.cell_to_screen(cell))
	for cell in water:
		Art.draw(self, "eau", IsoGrid.cell_to_screen(cell))
	# La grille n'apparaît qu'en combat, comme dans Dofus.
	if mode == Mode.COMBAT or indoor:
		_draw_polygons(map.cells().map(func(cell: Vector2i) -> PackedVector2Array: return IsoGrid.diamond(IsoGrid.cell_to_screen(cell))), [], [COLOR_GRID])


func _draw_obstacle(cell: Vector2i, kind: String) -> void:
	var base := IsoGrid.cell_to_screen(cell)
	if kind in GameMap.HIDDEN_OBSTACLES:
		return
	if _map.resource_nodes.has(cell):
		_draw_resource(cell, base)
		return
	var room: Dictionary = Art.manifest().get("interieurs", {}).get(_map.id, {})
	if not room.is_empty() and kind in ["mur", "coffre", "lit"]:  # Murs dans l'image de la pièce ; meubles détourés.
		for piece: Dictionary in room["meubles"].get("%d,%d" % [cell.x, cell.y], []):
			draw_texture(Art.png(piece["image"]), Vector2(piece["coin"][0], piece["coin"][1]))
		return
	if kind == "mur" and _map.floor_kind == "parquet":
		# Dans une maison, les murs du devant sont bas, pour voir l'intérieur.
		var front := not _map.is_walkable(cell + Vector2i(1, 0)) and not _map.is_walkable(cell + Vector2i(0, 1))
		Art.draw(self, "mur_maison_bas" if front else "mur_maison", base, {}, false, _scenery_tint())
		return
	if Art.has_image(kind):
		Art.draw(self, kind, base, {}, false, _scenery_tint())
		return
	var variants: Array = Art.manifest().get("decor", {}).get(kind, [])
	if not variants.is_empty():
		Art.draw(self, Art.substitute(variants[posmod(cell.x * 5 + cell.y * 3, variants.size())]), base, {}, false, _fade_if_hiding(cell))
		return
	_draw_block(base, 20, Color.MAGENTA)  # Pas de dessin pour ce type : bien visible pour le corriger.


## Ressource récoltable (arbre, rocher à minerai, champ, plante, coin de pêche), ou ce qu'il en reste en
## attendant la repousse.
func _draw_resource(cell: Vector2i, base: Vector2) -> void:
	Art.draw(self, _resource_image(cell), base, {}, false, _fade_if_hiding(cell))


func _resource_image(cell: Vector2i) -> String:
	var manifest := Art.manifest()
	var image: String = manifest.get("ressources", {}).get(_map.resource_nodes.get(cell, ""), "rocher")
	if world.map == _map and world.is_depleted(cell):
		var depleted: Dictionary = manifest.get("epuisees", {})  # d'abord propre à l'image (souche de chaque arbre), sinon à l'apparence
		image = depleted.get(image, depleted.get(world.resource_node(cell).get("apparence", "rocher"), "minerai_vide"))
	return image


## Un arbre (ou une ressource) devient transparent quand un personnage se tient juste derrière.
func _fade_if_hiding(cell: Vector2i) -> Color:
	var base := IsoGrid.cell_to_screen(cell)
	for data: Dictionary in _actors.values():
		if not data["alive"]:
			continue
		var feet := IsoGrid.grid_to_screen(data["pos"])
		var reach := 36.0 if data.get("members", []).size() < 2 else 62.0  # Un groupe s'étale sur sa case.
		if IsoGrid.depth(data["pos"]) < IsoGrid.depth(Vector2(cell)) and absf(feet.x - base.x) < reach and feet.y > base.y - 100.0:
			return _scenery_tint() * Color(1, 1, 1, 0.45)
	return _scenery_tint()


## Teinte du décor : assombri dans le Monde des ombres.
func _scenery_tint() -> Color:
	return SHADOW_SCENERY if viewer_in_shadow() else Color.WHITE


## Bloc isométrique de hauteur `height` posé sur la case : faces gauche, droite et dessus.
func _draw_block(base: Vector2, height: float, color: Color) -> void:
	var ground := IsoGrid.diamond(base)  # haut, droite, bas, gauche
	var up := Vector2(0, -height)
	draw_colored_polygon(PackedVector2Array([ground[3], ground[2], ground[2] + up, ground[3] + up]), color.darkened(0.25))
	draw_colored_polygon(PackedVector2Array([ground[2], ground[1], ground[1] + up, ground[2] + up]), color.darkened(0.4))
	draw_colored_polygon(PackedVector2Array([ground[0] + up, ground[1] + up, ground[2] + up, ground[3] + up]), color)


func _draw_actor(actor_id: String) -> void:
	var data: Dictionary = _actors[actor_id]
	var base := IsoGrid.grid_to_screen(data["pos"])
	var walking := actor_id == _walk_actor or _group_walks.has(actor_id)
	var phase: float = data["phase"]
	var facing: float = data["facing"]
	if mode == Mode.COMBAT:
		var ring := _ellipse(base, 18, 9)
		ring.append(ring[0])
		draw_polyline(ring, COLOR_TEAM[clampi(data["team"], 0, 1)], 3.0)
		if actor_id == current_turn:
			draw_colored_polygon(_ellipse(base, 18, 9), Color(1, 1, 1, 0.25))
	var members: Array = data.get("members", [])
	if mode == Mode.EXPLORATION and members.size() > 1:
		# Tout le groupe est visible, serré sur sa case : les plus éloignés d'abord.
		var spots: Array = GROUP_SPOTS[mini(members.size(), GROUP_SPOTS.size()) - 1]
		var order: Array[int] = []
		for i in mini(members.size(), spots.size()):
			order.append(i)
		order.sort_custom(func(a: int, b: int) -> bool: return spots[a].y < spots[b].y)
		for i in order:
			var member_id := "%s_%d" % [actor_id, i]
			var member_facing := facing if i == 0 or walking else (1.0 if posmod(hash(member_id), 2) == 0 else -1.0)
			_draw_figure(member_id, _monster_look(members[i]), members[i], base + spots[i], member_facing, walking, phase + i * 1.3, data)
	else:
		_draw_figure(actor_id, _look_of(actor_id, data), data["kind"], base, facing, walking, phase, data,
			INVISIBLE_TINT if _has_named_state(data, Spell.STATE_INVISIBLE) else Color.WHITE)
	if actor_id == world.player_id and mode != Mode.COMBAT and _mounted():
		# Sur sa monture : une petite icône à ses pieds, en attendant les dessins du cavalier monté.
		draw_texture_rect(InventoryWindow.item_icon(Paddock.TAMED_MOUNT), Rect2(base + Vector2(10, -14), Vector2(18, 18)), false)
	if mode == Mode.COMBAT and data.get("etats", []).any(func(state: Dictionary) -> bool: return state["type"] == Spell.EFFECT_SHADOW_WEAPON):
		# Arme d'obscurité accrochée à son ombre : une lame noire au-dessus de sa tête.
		draw_colored_polygon(PackedVector2Array([base + Vector2(0, -112), base + Vector2(5, -98), base + Vector2(0, -92), base + Vector2(-5, -98)]),
			Color(0.08, 0.08, 0.12))
		draw_polyline(PackedVector2Array([base + Vector2(0, -112), base + Vector2(5, -98), base + Vector2(0, -92), base + Vector2(-5, -98),
			base + Vector2(0, -112)]), Color(0.79, 0.8, 0.84), 1.2)
	if mode == Mode.COMBAT:
		var ratio := clampf(float(data["hp"]) / maxf(1.0, data["max_hp"]), 0.0, 1.0)
		# Au-dessus de la tête : juste au-dessus du sprite d'un monstre en pixel art.
		var look := _look_of(actor_id, data)
		var top := -80.0
		if look.has("planche") and not look.has("rig"):
			top = -Sprites.height(look["planche"]) * float(look.get("echelle", 1.0)) - 10.0
		var bar := Rect2(base + Vector2(-17, top), Vector2(34, 5))
		draw_rect(bar, Color(0, 0, 0, 0.6))
		draw_rect(Rect2(bar.position, Vector2(bar.size.x * ratio, bar.size.y)), Color(0.3, 0.85, 0.3) if ratio > 0.3 else Color(0.9, 0.3, 0.2))


## Dessine un personnage ou un monstre, les pieds en `base`.
func _draw_figure(seed_id: String, look: Dictionary, kind: String, base: Vector2, facing: float, walking: bool, phase: float, data: Dictionary,
		tint := Color.WHITE) -> void:
	var offset := float(posmod(hash(seed_id), 100))
	if look.get("elite", false):
		_draw_elite_aura(base, offset)
	var progress := 1.0 - float(data.get("attaque", 0.0)) / ATTACK_TIME if data.get("attaque", 0.0) > 0.0 else -1.0
	if look.has("rig"):
		Rig.draw(self, look, base, {"facing": facing, "dos": data.get("dos", false), "cap": data.get("cap", -1), "marche": walking, "phase": phase,
			"temps": _time + offset * 0.1, "attaque": progress, "assis": data.get("assis", false)}, tint)
	elif look.has("planche"):
		# Course et attaque de la planche (ampa) ; une planche d'images fixes les répète, avec le petit saut du déplacement.
		var hop := -absf(sin(phase)) * 2.0 if walking else sin(_time * 2.0 + offset) * 0.4
		Sprites.draw_pose(self, look, base + Vector2(0, hop), {"facing": facing, "dos": data.get("dos", false), "cap": data.get("cap", -1),
			"marche": walking, "phase": phase, "attaque": progress if Sprites.has_strike(look["planche"]) else -1.0}, look.get("teinte", Color.WHITE) * tint)
	elif look.has("image"):
		var hop := -absf(sin(phase)) * 2.0 if walking else sin(_time * 2.0 + offset) * 0.4
		Art.draw(self, look["image"], base + Vector2(0, hop), look.get("couleurs", {}), facing < 0.0, look.get("teinte", Color.WHITE) * tint, look["echelle"])
	else:
		# Pas de dessin pour ce personnage : l'ancienne silhouette.
		var swing := sin(phase) * 3.0 if walking else 0.0
		var body := base + Vector2(0, -absf(sin(phase)) * 2.5 if walking else 0.0)
		if kind.contains("loup"):
			Figures.wolf(self, base, body, facing, swing)
		elif kind.contains("gobelin"):
			Figures.goblin(self, base, body, facing, swing)
		else:
			Figures.blob(self, base, body)


## Halo doré sous les pieds d'un monstre élite, qui pulse doucement.
func _draw_elite_aura(base: Vector2, offset: float) -> void:
	var pulse := 0.5 + 0.5 * sin(_time * 3.0 + offset)
	draw_colored_polygon(_ellipse(base, 24, 12), Color(1.0, 0.78, 0.25, 0.18 + 0.12 * pulse))
	var ring := _ellipse(base, 24, 12)
	ring.append(ring[0])
	draw_polyline(ring, Color(1.0, 0.82, 0.3, 0.55 + 0.3 * pulse), 2.0)


## Épées croisées d'un combat d'autres joueurs (dorées pendant le placement : on peut le rejoindre).
func _draw_fight_swords(fight: Dictionary) -> void:
	var base := IsoGrid.cell_to_screen(fight["case"])
	var color := Color(1.0, 0.82, 0.3) if fight["placement"] else Color(0.75, 0.75, 0.8)
	draw_colored_polygon(_ellipse(base, 16.0, 7.0), Color(0, 0, 0, 0.25))
	for outline in [true, false]:  # Contour sombre d'abord : lisibles sur l'herbe comme sur les arbres.
		for side in [-1.0, 1.0]:
			var tip := base + Vector2(20.0 * side, -48.0)
			var hilt := base + Vector2(-12.0 * side, -8.0)
			draw_line(hilt, tip, Color(0.1, 0.07, 0.04) if outline else color, 7.0 if outline else 4.0, true)
			var across := (tip - hilt).orthogonal().normalized() * 7.0
			var guard := hilt.lerp(tip, 0.18)
			draw_line(guard - across, guard + across, Color(0.1, 0.07, 0.04) if outline else Color(0.55, 0.36, 0.18),
				7.0 if outline else 4.0, true)


func _draw_npc(npc: Dictionary) -> void:
	var base := IsoGrid.cell_to_screen(npc["case"])
	var npc_id: String = npc["id"]
	var spec: Dictionary = Art.manifest().get("pnj", {}).get(npc_id, {})
	if spec.has("rig"):
		# Le PNJ regarde le joueur.
		var player: Dictionary = _actors.get(world.player_id, {})
		var delta: Vector2 = Vector2(-1, 1) if player.is_empty() else IsoGrid.grid_to_screen(player["pos"]) - base
		Rig.draw(self, Rig.npc_look(spec), base, {"facing": signf(delta.x) if delta.x != 0.0 else -1.0,
			"cap": Sprites.direction_of(delta), "temps": _time + float(posmod(hash(npc_id), 100)) * 0.1})
	elif npc_id.contains("gobelin"):
		Figures.goblin(self, base, base, -1.0, 0.0)
	else:
		Figures.humanoid(self, base, base, -1.0, 0.0, Color("6b7d3a"), Color("e8c09a"), Color("c9a64a"), "chapeau")
	_draw_npc_mark(base, world.quest_book.marker(npc_id) if world.map == _map else "")


## Au-dessus d'un PNJ : « ! » jaune (quête à prendre), « ? » jaune (à rendre, ou objectif à remplir
## en lui parlant), « ? » gris (quête en cours), sinon une petite bulle « … » (il a quelque chose à dire).
func _draw_npc_mark(base: Vector2, quest_mark: String) -> void:
	var font := ThemeDB.fallback_font
	if quest_mark.is_empty():
		var mark := base + Vector2(14, -76)
		draw_circle(mark, 8, Color(1, 1, 1, 0.9))
		draw_arc(mark, 8, 0, TAU, 20, Color(0.23, 0.15, 0.09), 1.2)
		draw_string(font, mark + Vector2(-6, 4), "…", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.2, 0.2, 0.2))
		return
	var text := "!" if quest_mark == QuestBook.MARKER_AVAILABLE else "?"
	var color := Color(1.0, 0.82, 0.2) if quest_mark != QuestBook.MARKER_ACTIVE else Color(0.72, 0.72, 0.72)
	var bounce := sin(_time * 3.0) * 2.0 if quest_mark != QuestBook.MARKER_ACTIVE else 0.0
	var spot := base + Vector2(-10, -84 + bounce)
	draw_string_outline(font, spot, text, HORIZONTAL_ALIGNMENT_CENTER, 20, 28, 6, Color(0.2, 0.12, 0.05))
	draw_string(font, spot, text, HORIZONTAL_ALIGNMENT_CENTER, 20, 28, color)


## Apparence d'un acteur affiché (voir `_look_of`), {} s'il n'existe pas : pour les portraits.
func actor_look(actor_id: String) -> Dictionary:
	return _look_of(actor_id, _actors[actor_id]) if _actors.has(actor_id) else {}


## Apparence d'un acteur (joueur ou monstre) d'après `art.json`, gardée dans ses données :
## { rig, couleurs, arme } pour un personnage articulé (avec { planche } s'il est en pixel art, voir
## `Sprites`), { image } pour un monstre dessiné d'un bloc (avec { planche } s'il est en pixel art),
## {} s'il n'a pas de dessin.
func _look_of(actor_id: String, data: Dictionary) -> Dictionary:
	if data.has("look"):
		return data["look"]
	var manifest := Art.manifest()
	var look := {}
	var kind: String = data["kind"]
	if actor_id == world.player_id or manifest.get("tenues", {}).has(kind) and data["team"] == 0:
		look = Rig.player_look(data.get("race", "humain"), kind, world.data)
	else:
		look = _monster_look(kind)
	data["look"] = look
	return look


## Apparence d'un monstre d'après `art.json` (gardée pour les fois suivantes).
func _monster_look(kind: String) -> Dictionary:
	if _monster_looks.has(kind):
		return _monster_looks[kind]
	var spec: Dictionary = Art.manifest().get("monstres", {}).get(kind, {})
	var look := {}
	if spec.has("image"):
		look = {"image": spec["image"], "echelle": float(spec.get("echelle", 1.0)), "couleurs": spec.get("couleurs", {}),
			"teinte": Color(str(spec.get("teinte", "ffffff")))}
		# Monstre en pixel art : sa planche (`Sprites`) remplace le dessin, gardé pour le reste.
		if spec.has("planche") and Sprites.exists(spec["planche"]):
			look["planche"] = spec["planche"]
	elif spec.has("rig"):
		look = Rig.look(spec["rig"], spec.get("couleurs", {}), spec.get("arme", ""), spec.get("accessoires", []))
	if world != null and world.data != null and world.data.monsters.get(kind, {}).get("elite", false):
		look["elite"] = true
	_monster_looks[kind] = look
	return look


## Devant chaque porte d'un bâtiment où l'on peut entrer (hors intérieur, où le paillasson suffit) :
## un losange doré qui pulse doucement au sol et un double chevron « entrer ». Dessiné par-dessus
## le décor, pour rester visible au pied du bâtiment.
func _draw_door_marks(map: GameMap) -> void:
	if map.floor_kind == "parquet":
		return
	var pulse := 0.5 + 0.5 * sin(_time * 2.5)
	for cell: Vector2i in map.doors:
		var center := IsoGrid.cell_to_screen(cell)
		var diamond := _scaled_diamond(center, 0.78)
		draw_colored_polygon(diamond, Color(1.0, 0.82, 0.3, 0.16 + 0.12 * pulse))
		diamond.append(diamond[0])
		draw_polyline(diamond, Color(1.0, 0.85, 0.35, 0.65 + 0.3 * pulse), 2.0)
		for k in 2:
			var tip := center + Vector2(0, -3.0 - 5.0 * k - 2.0 * pulse)
			var chevron := PackedVector2Array([tip + Vector2(-7, 4), tip, tip + Vector2(7, 4)])
			draw_polyline(chevron, Color(0.25, 0.16, 0.05, 0.9), 4.0)
			draw_polyline(chevron, Color(1.0, 0.9, 0.5), 2.0)


## Sous chaque Pierre de Passage : un losange bleu qui pulse doucement au sol, comme celui des
## portes, mais dessiné sous la pierre (avec les halos de sortie) pour l'entourer sans la cacher.
func _draw_passage_halos(map: GameMap) -> void:
	var pulse := 0.5 + 0.5 * sin(_time * 2.5)
	for cell: Vector2i in map.obstacles:
		if map.obstacles[cell] != GameMap.TRAVEL_STONE:
			continue
		var center := IsoGrid.cell_to_screen(cell)
		draw_colored_polygon(_scaled_diamond(center, 1.15), Color(0.3, 0.6, 1.0, 0.1 + 0.08 * pulse))
		var diamond := _scaled_diamond(center, 0.9)
		draw_colored_polygon(diamond, Color(0.35, 0.65, 1.0, 0.2 + 0.14 * pulse))
		diamond.append(diamond[0])
		draw_polyline(diamond, Color(0.45, 0.75, 1.0, 0.65 + 0.3 * pulse), 2.0)


## Halo blanc léger, qui respire doucement, sur les cases praticables du bord qui mènent à la
## carte voisine : le joueur voit où cliquer pour changer de carte (dessiné sous les personnages).
func _draw_exit_halos() -> void:
	var pulse := 0.5 + 0.5 * sin(_time * 2.0)
	for direction: String in _exit_cells:
		_draw_polygons(_exit_cells[direction].map(func(cell: Vector2i) -> PackedVector2Array: return _scaled_diamond(IsoGrid.cell_to_screen(cell), 0.86)),
			[Color(1, 1, 1, 0.1 + 0.06 * pulse)], [Color(1, 1, 1, 0.35 + 0.15 * pulse)], 1.5)


## Flèche au bord de l'écran pour chaque sortie, en face de la case de sortie praticable la plus
## proche du milieu du bord (jamais devant une case bloquée).
func _draw_exit_arrows(map: GameMap) -> void:
	var rect := map.screen_rect()
	var center := rect.get_center()
	var forwards := {"haut": Vector2(0, -1), "bas": Vector2(0, 1), "gauche": Vector2(-1, 0), "droite": Vector2(1, 0)}
	for direction: String in _exit_cells:
		if not forwards.has(direction):
			continue
		var forward: Vector2 = forwards[direction]
		var along := Vector2(absf(forward.y), absf(forward.x))  # Axe du bord.
		var best := Vector2.ZERO
		var best_gap := INF
		for cell: Vector2i in _exit_cells[direction]:
			var spot := IsoGrid.cell_to_screen(cell)
			var gap := absf((spot - center).dot(along))
			if gap < best_gap:
				best_gap = gap
				best = spot
		var tip := Vector2(best.x, 10) if direction == "haut" else Vector2(best.x, rect.end.y - 10) if direction == "bas" \
			else Vector2(14, best.y) if direction == "gauche" else Vector2(rect.end.x - 14, best.y)
		var side := Vector2(-forward.y, forward.x)
		var points := PackedVector2Array([tip + forward * 9, tip - forward * 7 + side * 10, tip - forward * 7 - side * 10])
		draw_colored_polygon(points, Color(1, 0.85, 0.3, 0.9))
		points.append(points[0])
		draw_polyline(points, Color(0.3, 0.2, 0.05), 2.0)


# --- Bulle de dialogue -------------------------------------------------------------------------

func _build_bubble() -> void:
	_bubble = PanelContainer.new()
	_bubble.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var style := StyleBoxFlat.new()
	style.bg_color = Color(1, 0.98, 0.92, 0.96)
	style.border_color = Color(0.35, 0.25, 0.12)
	style.set_border_width_all(2)
	style.set_corner_radius_all(10)
	style.set_content_margin_all(10)
	_bubble.add_theme_stylebox_override("panel", style)
	var box := VBoxContainer.new()
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_bubble.add_child(box)
	_bubble_name = Label.new()
	_bubble_name.add_theme_color_override("font_color", Color(0.55, 0.3, 0.05))
	_bubble_name.add_theme_font_size_override("font_size", 15)
	_bubble_text = Label.new()
	_bubble_text.custom_minimum_size = Vector2(300, 0)
	_bubble_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_bubble_text.add_theme_color_override("font_color", Color(0.15, 0.12, 0.1))
	_bubble_text.add_theme_font_size_override("font_size", 15)
	var hint := Label.new()
	hint.text = "(cliquez pour continuer)"
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	hint.add_theme_color_override("font_color", Color(0.45, 0.4, 0.35))
	hint.add_theme_font_size_override("font_size", 12)
	for label: Label in [_bubble_name, _bubble_text, hint]:
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(label)
	# Explication proposée à la fin (forgerons) : un clic ailleurs la refuse.
	_bubble_accept = Button.new()
	_bubble_accept.text = "Oui, expliquez-moi"
	_bubble_accept.pressed.connect(func() -> void: _open_dialogue({"nom": _dialogue["nom"], "repliques": _dialogue["explication"], "case": _dialogue["case"]}))
	box.add_child(_bubble_accept)
	_bubble.visible = false
	add_child(_bubble)


func _open_dialogue(event: Dictionary) -> void:
	_dialogue = {"nom": event["nom"], "repliques": event["repliques"], "index": 0, "case": event["case"],
		"explication": event.get("explication", [])}
	_show_dialogue_line()


func _next_dialogue_line() -> void:
	_dialogue["index"] += 1
	if _dialogue["index"] >= _dialogue["repliques"].size():
		_close_dialogue()
	else:
		_show_dialogue_line()


func _show_dialogue_line() -> void:
	_bubble_name.text = _dialogue["nom"]
	_bubble_text.text = _dialogue["repliques"][_dialogue["index"]]
	_bubble_accept.visible = not _dialogue["explication"].is_empty() and _dialogue["index"] == _dialogue["repliques"].size() - 1
	_bubble.visible = true
	_bubble.reset_size()
	var bubble_size := _bubble.get_combined_minimum_size()
	var anchor := IsoGrid.cell_to_screen(_dialogue["case"]) + Vector2(0, -68)
	var top_left := anchor - Vector2(bubble_size.x / 2.0, bubble_size.y)
	var max_x := _map.screen_rect().size.x - bubble_size.x
	# Au-dessus du PNJ, sauf si la bulle sortirait par le haut de l'écran : alors sous ses pieds.
	var highest := (DIALOGUE_TOP - global_position.y) / global_scale.y
	if top_left.y < highest:
		top_left.y = IsoGrid.cell_to_screen(_dialogue["case"]).y + 18.0
	_bubble.position = Vector2(clampf(top_left.x, 0.0, maxf(max_x, 0.0)), top_left.y)


func _close_dialogue() -> void:
	_dialogue = {}
	if _bubble != null:
		_bubble.visible = false


func _scaled_diamond(center: Vector2, scale_factor: float) -> PackedVector2Array:
	var points := IsoGrid.diamond(Vector2.ZERO)
	for i in points.size():
		points[i] = center + points[i] * scale_factor
	return points


func _ellipse(center: Vector2, radius_x: float, radius_y: float) -> PackedVector2Array:
	return Figures.ellipse(center, radius_x, radius_y)
