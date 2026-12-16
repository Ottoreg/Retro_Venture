class_name World
extends RefCounted
## Point d'entrée du noyau de jeu. Le client envoie des commandes à `execute()`, qui les valide,
## met à jour l'état et renvoie les événements produits (voir `Protocol`).
##
## Le monde tient des cartes vivantes (`MapInstance`, partagées) et des joueurs connectés
## (`PlayerState`), chacun désigné par l'id de son personnage : le champ `entite` des commandes dit
## qui agit. En solo, un seul joueur (`PLAYER_ID`) et les raccourcis `character`, `map`, `combat`…
## gardent l'interface d'avant (façade solo). En multijoueur, ce même code tourne sur le serveur
## (GDD § 16.5) ; `recipients` dit à qui envoyer chaque événement.

## Id du personnage en solo (en ligne, chaque personnage a le sien).
const PLAYER_ID := "joueur"
const DEFAULT_VOIE := "guerrier"
const DEFAULT_NAME := "Aventurier"
## Régénération hors combat : un PV toutes les REGEN_SECONDS secondes.
const REGEN_SECONDS := 2.0
## Assis, la régénération va SIT_REGEN_FACTOR fois plus vite.
const SIT_REGEN_FACTOR := 3.0
## Quand un groupe devrait réapparaître sur la case du joueur, il attend encore un peu.
const RESPAWN_RETRY := 5.0
## Promenade des groupes de monstres : délai entre deux déplacements (secondes), nombre de pas au
## plus par déplacement, et distance maximale (en cases) de leur case d'origine.
const GROUP_WANDER_DELAY := [8.0, 20.0]
const GROUP_WANDER_STEPS := 3
const GROUP_WANDER_RANGE := 3
## Monstres élites : chaque espèce tente d'apparaître toutes les 5 à 6 minutes (temps de jeu
## global, quelle que soit la carte du joueur) tant qu'elle n'est pas déjà en vie quelque part. Elle
## gagne un rang d'ancienneté par ELITE_RANK_SECONDS sans être vaincue (10 au plus), chaque rang
## donnant +10 % de chances de butin au combat contre son groupe.
const ELITE_SPAWN_DELAY := [300.0, 360.0]
## Une minute par rang pour les tests (une heure prévue ensuite).
const ELITE_RANK_SECONDS := 60.0
const ELITE_MAX_RANK := 10
const ELITE_LOOT_BONUS_PER_RANK := 0.1
## Élevage (GDD § 10.3, valeurs provisoires) : monture sauvage reçue en apprivoisant ; réputation d'éleveur de base
## (× le facteur de difficulté du palier du monstre, comme la récolte).
const WILD_MOUNT := "monture_sauvage"
const TAME_REPUTATION := 25
## Au-delà de ce nombre de groupes sur la carte, l'élite prend la place d'un monstre d'un groupe.
const ELITE_MAX_GROUPS := 3
## Id des groupes créés pour une élite (ceux qui ne viennent pas de la carte).
const ELITE_GROUP_PREFIX := "elite_"
## Quantité maximale d'un même objet par achat ou vente.
const MAX_TRADE_QUANTITY := 100
## Phase de test : toutes les Pierres de Passage sont connues dès le début (les zones ne sont pas
## encore reliées à pied). À remettre à false quand elles le seront : il faudra alors toucher une
## pierre pour la découvrir (celle de la zone de départ de la race, et les `toujours_connue`, restent
## connues).
const ALL_PASSAGES_KNOWN := true
## Mot de passe du mode admin (tests : se donner objets, brumes, réputation, maîtrise, se téléporter).
const ADMIN_PASSWORD := "1234"
## Donjon (GDD § 12.3) : secondes pendant lesquelles l'instance attend un joueur déconnecté.
const DUNGEON_GRACE := 900.0
## Zone de chasse instanciée (GDD § 6.3) : brumes payées par chaque participant à l'entrée.
const HUNT_PRICE := 500
## Groupes de joueurs (GDD § 13) : 8 joueurs au plus.
const PARTY_MAX := 8
## Mode héros (GDD § 4.6) : 4 héros au plus contrôlés par un même joueur.
const HEROES_MAX := 4
## Placement en ligne (s), quand le temps des tours est limité (`turn_seconds`).
const PLACEMENT_SECONDS := 45.0

var data: GameData
## Toutes les pierres connues (voir `ALL_PASSAGES_KNOWN` ; les tests de découverte le coupent).
var all_passages_known := ALL_PASSAGES_KNOWN
## Durée d'un tour de joueur en combat (s), 0 : illimitée (solo). Le serveur la règle (GDD § 7.2 :
## 30 s en multi) ; le placement dure alors PLACEMENT_SECONDS.
var turn_seconds := 0.0
## Groupes de joueurs : id du chef → membres (ids, chef en premier).
var parties: Dictionary = {}
## Chat par canaux (jalon M3) : débit de chacun et journal des derniers messages.
var chat := Chat.new()
## Signalements faits depuis le dernier `take_reports` (le serveur les enregistre).
var _reports: Array[Dictionary] = []
## Échanges conclus depuis le dernier `take_exchanges` : [id, id] (le serveur sauvegarde les deux
## personnages ensemble).
var _exchanges: Array[Array] = []
## Joueurs absents dont le combat est fini : à sauvegarder puis retirer du monde (`take_departed`).
var _departed: Array[String] = []
## Chance d'une récolte rare (voir `Profession.RARE_CHANCE` ; les tests la fixent à 0 ou 1).
var rare_harvest_chance := Profession.RARE_CHANCE
## Joueurs connectés : id du personnage → PlayerState.
var players: Dictionary = {}
## Id du premier joueur, celui de la façade solo.
var player_id := PLAYER_ID
## Cartes vivantes, une par carte visitée : id de carte → MapInstance.
var instances: Dictionary = {}
## Chargement d'une carte par son id : Callable(id: String) -> GameMap (ou null).
var _map_loader: Callable
var _loaded_maps: Dictionary = {}
## Instances de donjon dont plus personne n'est connecté : propriétaire → instant de fermeture.
var _dungeon_closing: Dictionary = {}
## Tirages au hasard hors combat : jets des objets achetés ou fabriqués, récoltes, repousse.
var rng := RandomNumberGenerator.new()
## Temps de jeu écoulé, en secondes (avancé par `update`).
var clock := 0.0
## Horloge réelle (secondes Unix) des instances de métier, dont la pousse continue hors ligne (`Plots`) ; les tests la remplacent.
var wall_clock := func() -> float: return Time.get_unix_time_from_system()
var _combat_count := 0
## Toutes les cartes du jeu (où les élites peuvent apparaître) ; rempli par le client.
var map_ids: Array[String] = []
## Élites en vie : id du monstre élite → { carte, groupe }.
var _elites: Dictionary = {}
## Prochaine tentative d'apparition des élites absentes : id du monstre élite → instant.
var _elite_attempts: Dictionary = {}
## Boss déjà vaincus au moins une fois (id → true) : ils débloquent les groupes `apres_boss` des
## cartes (les variantes corrompues de leur zone).
var defeated_bosses: Dictionary = {}

# --- Façade solo : le premier joueur ----------------------------------------------------------

## Carte du joueur.
var map: GameMap:
	get:
		return _solo().map
## Personnage du joueur (niveau, caractéristiques…).
var character: Character:
	get:
		return _solo().character
## Raccourcis vers le personnage.
var player_voie: String:
	get:
		return character.voie_id
	set(value):
		character.voie_id = value
var player_name: String:
	get:
		return character.display_name
	set(value):
		character.display_name = value
## Combat en cours, ou `null` en exploration.
var combat: Combat:
	get:
		return _solo().combat
## Le joueur est assis (régénération plus rapide).
var sitting: bool:
	get:
		return _solo().sitting
	set(value):
		_solo().sitting = value
## Quêtes du joueur.
var quest_book: QuestBook:
	get:
		return _solo().quest_book
## Groupes et cases de la carte du joueur (pour les tests).
var _groups: Dictionary:
	get:
		return _solo().instance.groups
var _positions: Dictionary:
	get:
		return _solo().instance.positions
## Réapparitions en attente, par carte : id de carte → { id du groupe: instant }.
var _respawns: Dictionary:
	get:
		var timers := {}
		for map_id: String in instances:
			timers[map_id] = instances[map_id].respawns
		return timers


func _init(p_map: GameMap, p_data: GameData = null, p_map_loader: Callable = Callable(), p_character: Character = null,
		p_player_id := PLAYER_ID) -> void:
	data = p_data
	_map_loader = p_map_loader
	rng.randomize()
	player_id = p_player_id
	_loaded_maps[p_map.id] = p_map
	if p_player_id.is_empty():
		return  # Monde du serveur : les joueurs se connectent ensuite (`add_player`).
	add_player(p_character if p_character != null else Character.create(DEFAULT_NAME, "humain", DEFAULT_VOIE), p_player_id,
		p_map.id, p_map.spawn)


## Monde d'un serveur (GDD § 16.5) : aucun joueur au départ, pas de façade solo ; chaque joueur se
## connecte par `add_player` (sur une carte nommée) et chaque commande nomme son joueur (`entite`).
static func for_server(p_map: GameMap, p_data: GameData, p_map_loader: Callable) -> World:
	return World.new(p_map, p_data, p_map_loader, null, "")


## Connecte un personnage sous l'id `id`, sur la carte `map_id` (celle du premier joueur si vide), à
## la case `cell` (l'arrivée de la carte si elle n'est pas praticable). Renvoie son état, ou `null`
## si l'id est pris ou la carte introuvable.
func add_player(p_character: Character, id: String, map_id := "", cell := GameMap.NO_CELL) -> PlayerState:
	if players.has(id):
		return null
	var target := _load_map(map_id if not map_id.is_empty() else map.id)
	if target == null:
		return null
	var p := PlayerState.new(id, p_character)
	p.quest_book = QuestBook.new(self, p)
	players[id] = p
	_init_travel(p)
	_set_map(p, target, cell if target.is_walkable(cell) else target.spawn)
	return p


## Mode héros (GDD § 4.6) : ajoute un héros caché à l'équipe du joueur `leader_id`, sur sa case.
## Renvoie son état, ou `null` si l'équipe est complète (HEROES_MAX).
func add_hero(p_character: Character, leader_id := player_id) -> PlayerState:
	var leader: PlayerState = players.get(leader_id)
	if leader == null or leader.heroes.size() >= HEROES_MAX:
		return null
	if leader.heroes.is_empty():
		leader.heroes.append(leader.id)
	var number := 2
	while players.has("heros_%d" % number):
		number += 1
	var hero := add_player(p_character, "heros_%d" % number, leader.map.id, leader.cell)
	hero.hidden = true
	hero.instance.add_player(hero.id, hero.cell, false)
	hero.hero_receiver = leader.hero_receiver
	hero.heroes = leader.heroes
	leader.heroes.append(hero.id)
	return hero


## Autres héros de l'équipe de `p` (mode héros).
func _other_heroes(p: PlayerState) -> Array[PlayerState]:
	var others: Array[PlayerState] = []
	for hero_id in p.heroes:
		if hero_id != p.id:
			others.append(players[hero_id])
	return others


## Le joueur contrôle un autre héros de son équipe, qui apparaît sur sa case ; lui devient caché.
func _switch_hero(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var hero: PlayerState = players.get(command.get("heros", ""))
	if hero == null or hero == p or not p.heroes.has(hero.id) or not p.harvesting.is_empty():
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	p.hidden = true
	p.sitting = false
	p.instance.add_player(p.id, p.cell, false)
	hero.hidden = false
	hero.instance.add_player(hero.id, hero.cell)
	if player_id == p.id:
		player_id = hero.id  # Façade solo : le héros contrôlé.
	var events: Array[Dictionary] = [{"type": Protocol.EVT_HERO_CHANGED, "heros": hero.id, Protocol.FIELD_FOR: p.id}]
	return events


## Hors combat, les héros cachés suivent la carte et la case du héros contrôlé (mode héros).
func _sync_heroes() -> void:
	for p: PlayerState in players.values():
		if p.hidden or p.in_combat():
			continue
		for hero in _other_heroes(p):
			if hero.in_combat():
				continue
			if hero.instance != p.instance:
				_set_map(hero, p.map, p.cell)
				if data != null:
					hero.quest_book.refresh([] as Array[Dictionary])  # Objectifs « aller sur la carte ».
			hero.cell = p.cell


## Événements d'un héros caché : adressés à lui seul (son journal, son sac), pas au héros contrôlé.
static func _hero_events(hero: PlayerState, hero_events: Array[Dictionary], events: Array[Dictionary]) -> void:
	for event in hero_events:
		if Protocol.scope_of(event) != Protocol.SCOPE_MAP:
			event[Protocol.FIELD_FOR] = hero.id
	events.append_array(hero_events)


## Équipe de héros : une ligne par héros { id, nom, race, voie, controle, receveur }, dans l'ordre de l'équipe.
func _heroes_view(p: PlayerState) -> Array:
	return p.heroes.map(func(id: String) -> Dictionary: return {"id": id, "nom": players[id].character.display_name,
		"race": players[id].character.race_id, "voie": players[id].character.voie_id, "controle": not players[id].hidden,
		"receveur": id == p.hero_receiver})


## Déconnecte un joueur : il quitte sa carte et son combat, abandonné (le personnage reste tel
## qu'avant le combat, et le groupe redevient libre). Renvoie les événements pour les autres joueurs
## de la carte.
func remove_player(id: String) -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	var p: PlayerState = players.get(id)
	if p == null or id == player_id:
		return events
	_end_exchange(p, Exchange.CLOSED_LEFT, events)
	if p.watching != null:
		p.watching.spectators.erase(id)
		p.watching = null
	if p.combat != null:
		var mates := _team_of(p.combat)
		if not _present_mates(p).is_empty() and p.combat.state != Combat.State.FINISHED:
			# D'autres joueurs restent dans le combat : il continue sans lui (ses tours passent).
			var mate := _present_mates(p)[0]
			events.append_array(_tag_combat(p.combat.set_absent(id, true), mates, p))
			_quit_combat(p)
			if mate.combat.state == Combat.State.FINISHED:
				_end_combat(mate, events)
		else:
			# Plus personne de connecté : le combat est abandonné, les absents partent aussi.
			_release_spectators(p.combat, false, events)
			p.instance.fighting.erase(p.combat_group)
			_release_group(p.instance, p.combat_group, events)
			for member in mates:
				if member != p:
					member.combat = null
					member.combat_group = ""
					_departed.append(member.id)
			p.combat = null
			p.combat_group = ""
	_leave_party(p, events)
	_leave_instance(p, events)
	players.erase(id)
	if not p.dungeon.is_empty():
		_dungeon_closing[p.dungeon] = clock + DUNGEON_GRACE
	_departed.erase(id)
	if not p.away:  # Absent, il a déjà été annoncé parti (`disconnect_player`).
		events.append_array(presence_events(p, false))
	return events


## Un joueur se déconnecte (serveur). En plein combat avec d'autres joueurs connectés, il reste
## dans le monde, absent (ses tours passent) : il retrouve son combat s'il revient avant la fin
## (`reconnect`), sinon il part à la fin (`take_departed`). Sinon il est retiré (`remove_player`).
## Renvoie les événements pour les autres joueurs.
func disconnect_player(id: String) -> Array[Dictionary]:
	var p: PlayerState = players.get(id)
	if p == null:
		return [] as Array[Dictionary]
	if p.combat == null or p.combat.state == Combat.State.FINISHED or _present_mates(p).is_empty():
		return remove_player(id)
	p.away = true
	var events := _tag_combat(p.combat.set_absent(id, true), _team_of(p.combat), p)
	events.append_array(_party_events(p.party_leader))
	events.append_array(presence_events(p, false))
	if p.combat.state == Combat.State.FINISHED:
		_end_combat(p, events)
	return events


## Un joueur absent revient (serveur) : il retrouve son combat. Renvoie les événements pour les
## autres joueurs, ou rien s'il n'était pas absent.
func reconnect(id: String) -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	var p: PlayerState = players.get(id)
	if p == null or not p.away:
		return events
	p.away = false
	_departed.erase(id)
	if p.combat != null:
		events.append_array(_tag_combat(p.combat.set_absent(id, false), _team_of(p.combat), p))
	events.append_array(_party_events(p.party_leader))
	events.append_array(presence_events(p, true))
	return events


## Vrai si le joueur est absent (déconnecté pendant un combat de groupe).
func is_away(id: String) -> bool:
	return players.has(id) and (players[id] as PlayerState).away


## Joueurs absents dont le combat est fini, à sauvegarder puis retirer (`remove_player`) ; la liste
## est vidée.
func take_departed() -> Array[String]:
	var departed := _departed.duplicate()
	_departed.clear()
	return departed


## État d'un joueur connecté, ou `null`.
func player(id: String) -> PlayerState:
	return players.get(id)


func _solo() -> PlayerState:
	return players[player_id]


## Joueur qui envoie la commande (`entite`) ; le premier joueur si elle n'en nomme aucun de connu
## (en ligne, le serveur remplit `entite` d'après la session : il désigne toujours un joueur).
func _player_of(command: Dictionary) -> PlayerState:
	var entity_id: Variant = command.get("entite")
	if typeof(entity_id) == TYPE_STRING and players.has(entity_id):
		return players[entity_id]
	return players.get(player_id)  # `null` sur un serveur.


## Nom d'une carte d'après son id ("" si elle est introuvable).
func map_name(map_id: String) -> String:
	var found := _load_map(map_id)
	return found.display_name if found != null else ""


## Carte d'après son id, chargée au besoin (pour la carte du monde), ou `null` si elle est introuvable.
func map_by_id(map_id: String) -> GameMap:
	return _load_map(map_id)


## Nom de la carte voisine dans cette direction, ou "" s'il n'y en a pas.
func neighbor_name(direction: String) -> String:
	if not map.exits.has(direction):
		return ""
	var neighbor := _load_map(map.exits[direction])
	return neighbor.display_name if neighbor != null else ""


func has_entity(entity_id: String) -> bool:
	return _solo().instance.has_entity(entity_id)


func position_of(entity_id: String) -> Vector2i:
	return _solo().instance.position_of(entity_id)


## Groupes de monstres présents sur la carte.
func groups() -> Array:
	return _groups.values()


## Groupe de monstres de la carte actuelle, par son id ({} s'il n'y est pas).
func group(group_id: String) -> Dictionary:
	return _groups.get(group_id, {})


## Groupe de monstres sur la case, ou `{}`.
func group_at(cell: Vector2i) -> Dictionary:
	return _solo().instance.group_at(cell)


func in_combat() -> bool:
	return combat != null


func execute(command: Dictionary) -> Array[Dictionary]:
	Protocol.check_round_trip(command)
	var events := _execute(command)
	_sync_heroes()
	for event in events:
		Protocol.check_round_trip(event)
	return events


func _execute(command: Dictionary) -> Array[Dictionary]:
	var p := _player_of(command)
	if p == null or p.hidden and not p.in_combat():
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	if command.get("type") == Protocol.CMD_PARTY_PIN:
		return _party_pin(p, command)
	if command.get("type") == Protocol.CMD_CHAT:
		return _chat_message(p, command)
	if command.get("type") == Protocol.CMD_RELATIONS:
		return _relations_command(p, command)
	if command.get("type") == Protocol.CMD_REPORT:
		return _report(p, command)
	if command.get("type") == Protocol.CMD_EXCHANGE:
		return _exchange_command(p, command)
	if p.exchange != null and command.get("type") not in Protocol.EXCHANGE_ALLOWED:
		return _refused(command, Protocol.REASON_IN_EXCHANGE)
	if command.get("type") == Protocol.CMD_ARRANGE_SPELLS:  # En combat aussi : la barre ne change pas le kit.
		if not _is_player_command(p, command) or not p.character.arrange_spells(command.get("barre")):
			return _refused(command, Protocol.REASON_INVALID_COMMAND)
		return [_character_event(p)] as Array[Dictionary]
	if p.in_combat():
		if command.get("type") == Protocol.CMD_COMBAT_LOCK:
			return _combat_lock(p, command)
		var events := p.combat.execute(command)
		if command.get("type") == Protocol.CMD_READY:
			for hero in _other_heroes(p):  # Mode héros : « Prêt » pour toute l'équipe.
				if hero.combat == p.combat and p.combat.state == Combat.State.PLACEMENT:
					events.append_array(p.combat.execute({"type": Protocol.CMD_READY, "entite": hero.id}))
		if p.combat.state == Combat.State.FINISHED:
			_end_combat(p, events)
			p.quest_book.observe(events)
		return events
	if p.watching != null:
		if command.get("type") == Protocol.CMD_STOP_WATCHING:
			return _stop_watching(p, false)
		if command.get("type") not in [Protocol.CMD_PARTY_INVITE, Protocol.CMD_PARTY_ANSWER, Protocol.CMD_PARTY_LEAVE]:
			return _refused(command, Protocol.REASON_WATCHING)
	var events := _execute_exploration(p, command)
	_stand_up_if_leaving(p, events)
	p.quest_book.observe(events)
	return events


## Instantané de ce que voit le joueur `id`, pour la copie de l'état de son client
## (`ClientState`) : son personnage, sa carte et ce qui s'y trouve (groupes avec l'âge de leur élite,
## autres joueurs, ressources épuisées), son combat vu de son équipe. En ligne, le serveur l'envoie à
## l'entrée d'une carte et à la reconnexion (GDD § 16.5).
func snapshot(id := player_id, masked := false) -> Dictionary:
	var p: PlayerState = players[id]
	var groups: Array = []
	for group_state: Dictionary in p.instance.groups.values():
		if p.instance.fighting.get(group_state["id"], id) == id:  # Pas ceux que combat un autre joueur.
			groups.append(group_view(group_state))
	var others: Array = []
	for other_id: String in p.instance.player_ids():
		if other_id != id and not players[other_id].in_combat():  # En combat : caché de la carte.
			others.append(player_view(players[other_id]))
	var fights: Array = []
	for group_id: String in p.instance.fighting:
		var starter: PlayerState = players.get(p.instance.fighting[group_id])
		if starter != null and starter.combat != null and starter.combat != p.combat and starter.combat != p.watching:
			fights.append(_fight_view(p.instance, group_id, starter.combat))
	var fighter: Fighter = p.combat.get_fighter(id) if p.combat != null else null
	var shown: Combat = p.combat if p.combat != null else p.watching
	return {
		"type": Protocol.EVT_SNAPSHOT,
		"joueur": id,
		"personnage": p.character.to_dict(),
		"places": p.character.inventory.capacity,
		"assis": p.sitting,
		"carte": p.map.id,
		"position": p.cell,
		"groupes": groups,
		"joueurs": others,
		"combats": fights,
		"groupe_joueurs": _party_view(p.party_leader),
		"heros": _heroes_view(p),
		"relations": relations_view(p),
		"epuisees": p.instance.depleted.keys(),
		"parcelles": plots_view(p),
		"radio": radio_view(p),
		"admin": p.admin,
		"pierres_toutes_connues": all_passages_known,
		"combat": null if shown == null else shown.masked_snapshot(fighter.team if fighter != null else Fighter.TEAM_PLAYERS, fighter != null
			and fighter.shadow) if masked else shown.snapshot(fighter.team if fighter != null else Fighter.TEAM_PLAYERS),
		"spectateur": p.watching != null,
		"chef_combat": p.instance.fighting.get(p.combat_group, "") if p.combat != null else "",
	}


## Radio-mycélium (passif du Mycélien) : groupes de monstres des cartes voisines de sa zone (id → nombre), {} sans le passif.
@warning_ignore("integer_division")
func radio_view(p: PlayerState) -> Dictionary:
	var view := {}
	var here := _map_coordinates(p.map.id)
	if here.is_empty() or data.passive_value(p.character, "radio_mycelium") <= 0:
		return view
	for step: int in 9:
		var map_id := "%s_%d_%d" % [here[0], here[1].x + step % 3 - 1, here[1].y + step / 3 - 1]
		if map_id in map_ids and map_id != p.map.id:
			view[map_id] = instances[map_id].groups.size() if instances.has(map_id) else available_groups(_load_map(map_id)).size()
	return view


## Zone et position d'une carte d'après son id (« zone_x_y ») : [zone, Vector2i], [] pour une maison ou un donjon.
static func _map_coordinates(map_id: String) -> Array:
	var found := RegEx.create_from_string("^(.+)_(-?\\d+)_(-?\\d+)$").search(map_id)
	return [] if found == null else [found.get_string(1), Vector2i(int(found.get_string(2)), int(found.get_string(3)))]


## Ce que les clients voient d'un groupe : une copie, avec l'âge de son élite plutôt que l'instant
## de son apparition (l'horloge du monde ne sort pas du serveur).
func group_view(group_state: Dictionary) -> Dictionary:
	var copy := group_state.duplicate(true)
	if copy.has("apparition"):
		copy["age"] = clock - float(copy["apparition"])
		copy.erase("apparition")
	return copy


## État d'un joueur à garder entre deux connexions (serveur, GDD § 16.5) : son personnage, sa carte
## et sa case. Un combat en cours n'y est pas : le personnage est gardé tel qu'avant le combat.
func player_save(id: String) -> Dictionary:
	var p: PlayerState = players.get(id)
	if p == null:
		return {}
	var cell := p.cell
	return {"personnage": p.character.to_dict(), "carte": p.map.id, "position": [cell.x, cell.y],
		"amis": p.friends.duplicate(), "ignores": p.ignored.duplicate(), "apparences": p.friend_looks.duplicate(true)}


## Joueurs à qui envoyer un événement produit par la commande de `sender_id` (ou par `update` si
## `sender_id` est vide), selon sa portée (`Protocol.scope_of`) : lui seul (personnel, ou l'événement
## nomme son joueur dans `entite`), les joueurs de la carte `carte` (carte), ou ceux de son combat.
func recipients(event: Dictionary, sender_id := "") -> Array[String]:
	var ids: Array[String] = []
	match Protocol.scope_of(event):
		Protocol.SCOPE_MAP:
			var instance: MapInstance = instances.get(str(event.get("carte", "")))
			if instance != null:
				ids = instance.player_ids()
			if not sender_id.is_empty() and sender_id not in ids:
				ids.append(sender_id)
		Protocol.SCOPE_COMBAT:
			var p: PlayerState = players.get(sender_id if not sender_id.is_empty() else str(event.get(Protocol.FIELD_COMBAT_OF, "")))
			if p != null:
				for mate_id in p.fight_mates:
					if players.has(mate_id):
						ids.append(mate_id)
				if p.id not in ids:
					ids.append(p.id)
				if p.last_combat != null:
					for spectator_id in p.last_combat.spectators:
						if players.has(spectator_id) and spectator_id not in ids:
							ids.append(spectator_id)
		_:
			var target: String = str(event[Protocol.FIELD_FOR]) if event.has(Protocol.FIELD_FOR) \
				else sender_id if not sender_id.is_empty() else str(event.get("entite", ""))
			if players.has(target):
				ids.append(target)
	return ids


## Multijoueur (serveur) : les événements tels que les voit le joueur `id`, depuis son camp et sa dimension
## (`Combat.masked_event` ; spectateur : du camp des joueurs, hors des ombres).
func masked_events(events: Array, id: String) -> Array:
	var p: PlayerState = players.get(id)
	var shown: Combat = null if p == null else p.combat if p.combat != null else p.watching
	if shown == null:
		return events
	var fighter := shown.get_fighter(id)
	return events.map(func(event: Dictionary) -> Dictionary: return shown.masked_event(event, fighter.team if fighter != null else Fighter.TEAM_PLAYERS,
		fighter != null and fighter.shadow)).filter(func(event: Dictionary) -> bool: return not event.is_empty())


func _execute_exploration(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var type: Variant = command.get("type")
	if typeof(type) == TYPE_STRING:
		if type == Protocol.CMD_MOVE:
			return _move(p, command)
		if type == Protocol.CMD_ENGAGE:
			return _engage(p, command)
		if type == Protocol.CMD_SWITCH_HERO:
			return _switch_hero(p, command)
		if type == Protocol.CMD_HERO_RECEIVER:
			var receiver: Variant = command.get("heros", "")
			if receiver != "" and not p.heroes.has(receiver):
				return _refused(command, Protocol.REASON_INVALID_COMMAND)
			for hero_id in p.heroes:
				players[hero_id].hero_receiver = receiver
			return [] as Array[Dictionary]
		if type == Protocol.CMD_JOIN_COMBAT:
			return _join_combat(p, command)
		if type == Protocol.CMD_WATCH_COMBAT:
			return _watch_combat(p, command)
		if type == Protocol.CMD_PARTY_INVITE:
			return _party_invite(p, command)
		if type == Protocol.CMD_PARTY_ANSWER:
			return _party_answer(p, command)
		if type == Protocol.CMD_PARTY_LEAVE:
			var left: Array[Dictionary] = []
			if p.party_leader.is_empty():
				return _refused(command, Protocol.REASON_NOT_IN_PARTY)
			_leave_party(p, left)
			return left
		if type == Protocol.CMD_TALK:
			return _talk(p, command)
		if type == Protocol.CMD_SIT:
			return _sit(p, command)
		if type == Protocol.CMD_SWITCH_CLASS:
			return _switch_class(p, command)
		if type == Protocol.CMD_CHOOSE_RACE_PASSIVE:
			return _choose_race_passive(p, command)
		if type == Protocol.CMD_RAISE_SPELL:
			return _raise_spell(p, command)
		if type == Protocol.CMD_EQUIP:
			return _equip(p, command)
		if type == Protocol.CMD_UNEQUIP:
			return _unequip(p, command)
		if type == Protocol.CMD_DROP:
			return _drop(p, command)
		if type == Protocol.CMD_BUY:
			return _buy(p, command)
		if type == Protocol.CMD_SELL:
			return _sell(p, command)
		if type == Protocol.CMD_HARVEST:
			return _harvest(p, command)
		if type == Protocol.CMD_FORGE:
			return _forge(p, command)
		if type == Protocol.CMD_INFUSE:
			return _infuse(p, command)
		if type in [Protocol.CMD_PLOT, Protocol.CMD_UNLOCK_PLOT]:
			return _plot_command(p, command)
		if type == Protocol.CMD_PADDOCK:
			return _paddock(p, command)
		if type == Protocol.CMD_MOUNT_NATURE:
			return _mount_nature(p, command)
		if type == Protocol.CMD_USE:
			return _use(p, command)
		if type == Protocol.CMD_DEPOSIT:
			return _transfer(p, command, p.character.inventory, p.character.chest)
		if type == Protocol.CMD_WITHDRAW:
			return _transfer(p, command, p.character.chest, p.character.inventory)
		if type == Protocol.CMD_TRAVEL:
			return _travel(p, command)
		if type == Protocol.CMD_ADMIN:
			return _admin(p, command)
		if type in [Protocol.CMD_QUEST_ACCEPT, Protocol.CMD_QUEST_DECLINE, Protocol.CMD_QUEST_TRACK]:
			return _quest_command(p, command)
	return _refused(command, Protocol.REASON_UNKNOWN_COMMAND)


func _quest_command(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var quest_id: Variant = command.get("quete")
	if not _is_player_command(p, command) or typeof(quest_id) != TYPE_STRING or data == null:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var events: Array[Dictionary] = []
	var reason := ""
	if command["type"] == Protocol.CMD_QUEST_ACCEPT:
		reason = p.quest_book.accept(quest_id, events)
		for hero in _other_heroes(p):  # Mode héros : « pour toute l'équipe ».
			if reason.is_empty() and command.get("equipe", false) and hero.quest_book.is_available(quest_id):
				var hero_events: Array[Dictionary] = []
				hero.quest_book.accept(quest_id, hero_events)
				_hero_events(hero, hero_events, events)
	elif command["type"] == Protocol.CMD_QUEST_DECLINE:
		p.quest_book.decline(quest_id)
	else:
		reason = p.quest_book.track(quest_id, events)
	return _refused(command, reason) if not reason.is_empty() else events


func _move(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var entity_id: Variant = command.get("entite")
	var target: Variant = command.get("cible")
	var exit: Variant = command.get("sortie", "")
	var door: Variant = command.get("porte", false)
	if typeof(entity_id) != TYPE_STRING or typeof(target) != TYPE_VECTOR2I or typeof(exit) != TYPE_STRING or typeof(door) != TYPE_BOOL:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if entity_id != p.id:
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	if not p.map.is_inside(target):
		return _refused(command, Protocol.REASON_OUT_OF_MAP)
	if not p.map.is_walkable(target):
		return _refused(command, Protocol.REASON_BLOCKED)
	var next_map: GameMap = null
	if not exit.is_empty():
		if exit not in p.map.exit_directions(target):
			return _refused(command, Protocol.REASON_NO_EXIT)
		next_map = _load_map(p.map.exits[exit])
		if next_map == null:
			return _refused(command, Protocol.REASON_UNKNOWN_MAP)
	elif door:
		if not p.map.doors.has(target):
			return _refused(command, Protocol.REASON_NO_EXIT)
		next_map = _load_map(p.map.doors[target])
		if next_map == null:
			return _refused(command, Protocol.REASON_UNKNOWN_MAP)
	var start: Variant = _start_cell(p, command)
	if start == null:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var from: Vector2i = start
	var interrupted := command.has("interrompre_a")
	var path := p.map.find_path(from, target)
	if from == target and next_map == null and not interrupted:
		return _refused(command, Protocol.REASON_ALREADY_THERE)
	if path.is_empty() and from != target:
		return _refused(command, Protocol.REASON_NO_PATH)

	var events: Array[Dictionary] = []
	if not path.is_empty() or interrupted:
		events.append(_moved_event(p, from, path))
	p.cell = target
	_remember_walk(p, from, path)
	if next_map != null:
		var previous_map := p.map.id
		var arrival := next_map.door_to(previous_map) if door else next_map.arrival_cell(exit, target)
		var others: Array[Dictionary] = []
		_set_map(p, next_map, arrival, others)
		for left in others:
			if left["type"] == Protocol.EVT_PLAYER_LEFT:
				# Par où il part, pour qui le suit (GDD § 16.5, M2).
				left["case"] = target
				if door:
					left["porte"] = true
				else:
					left["sortie"] = exit
		_append_map_change(events, others, {
			"type": Protocol.EVT_MAP_CHANGED,
			"carte": p.map.id,
			"nom": p.map.display_name,
			"position": p.cell,
		})
	return events


## Ajoute un changement de carte entre le départ (EVT_PLAYER_LEFT, pour les joueurs de l'ancienne
## carte) et l'arrivée (EVT_PLAYER_JOINED, pour ceux de la nouvelle).
static func _append_map_change(events: Array[Dictionary], others: Array[Dictionary], changed: Dictionary) -> void:
	for event in others:
		if event["type"] == Protocol.EVT_PLAYER_LEFT:
			events.append(event)
	events.append(changed)
	for event in others:
		if event["type"] != Protocol.EVT_PLAYER_LEFT:
			events.append(event)


## Le joueur marche à côté du PNJ, qui lui parle.
func _talk(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var entity_id: Variant = command.get("entite")
	var npc_id: Variant = command.get("pnj")
	if typeof(entity_id) != TYPE_STRING or entity_id != p.id or typeof(npc_id) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var npc := p.map.get_npc(npc_id)
	if npc.is_empty():
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	var npc_cell: Vector2i = npc["case"]
	var start: Variant = _start_cell(p, command)
	if start == null:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var from: Vector2i = start
	var events: Array[Dictionary] = []
	if not GameMap.is_adjacent(from, npc_cell):
		var best := p.map.approach_path(from, npc_cell)
		if best.is_empty():
			return _refused(command, Protocol.REASON_NO_PATH)
		events.append(_moved_event(p, from, best))
		p.cell = best[-1]
		_remember_walk(p, from, best)
	elif from != p.cell:
		# Arrêté en chemin juste à côté du PNJ.
		events.append(_moved_event(p, from, [] as Array[Vector2i]))
		p.cell = from
		_remember_walk(p, from, [] as Array[Vector2i])
	var spoke := data != null and p.quest_book.talk(npc, events)
	for hero in _other_heroes(p):
		# Mode héros : les objectifs « parler » (et « apporter », chacun ses objets) de toute l'équipe.
		if data != null and hero.quest_book.marker(npc_id) == "?":
			var hero_events: Array[Dictionary] = []
			hero.quest_book.talk(npc, hero_events)
			_hero_events(hero, hero_events, events)
	if spoke:
		return events
	var gate: Dictionary = npc.get("entree", {})
	var hunts: Array = npc.get("chasses", [])
	if not hunts.is_empty():  # Chasseur (GDD § 6.3) : la liste des zones de chasse, puis l'entrée contre HUNT_PRICE brumes.
		if command.get("chasse") not in hunts.map(func(hunt: Dictionary) -> String: return hunt["carte"]):
			events.append({"type": Protocol.EVT_TRAVEL_MENU, "pnj": npc["id"], "case": npc_cell, "ici": "", "ecus": p.character.inventory.ecus,
				"destinations": hunts.map(func(hunt: Dictionary) -> Dictionary: return {"id": hunt["carte"], "nom": hunt["nom"], "prix": HUNT_PRICE})})
			return events
		if p.character.inventory.ecus < HUNT_PRICE:
			return _refused(command, Protocol.REASON_NOT_ENOUGH_ECUS)
		p.character.inventory.ecus -= HUNT_PRICE
		gate = {"carte": command["chasse"]}
	var next_map: GameMap = _load_map(gate["carte"]) if not gate.is_empty() else null
	var secret: Dictionary = npc.get("secret", {})
	if not secret.is_empty() and secret["objets"].all(func(id: String) -> bool: return p.character.inventory.quantity_of(id) > 0):
		# Easter egg de l'alpha et de la bêta (à retirer avant la sortie) : les objets contre des brumes.
		for id: String in secret["objets"]:
			p.character.inventory.remove(id)
		p.character.inventory.ecus += int(secret["ecus"])
		events.append({"type": Protocol.EVT_DIALOGUE, "pnj": npc["id"], "nom": npc["nom"], "case": npc_cell,
			"repliques": secret["repliques"].duplicate(), "explication": []})
		events.append_array(_inventory_events(p))
		return events
	if not str(npc.get("don", "")).is_empty() and not p.gifts.has(npc["id"]) and data != null and data.items.has(npc["don"]):
		# Un cadeau par visite de la carte (le Calice de Raphaël au sommet de la Tour céleste).
		p.gifts.append(npc["id"])
		p.character.inventory.add(data.items[npc["don"]])
		events.append_array(_inventory_events(p))
	if next_map != null and (Plots.level(p.character.job_reputation(next_map.job)).is_empty() != next_map.job.is_empty()
			or gate.get("salle_videe", false) and not p.instance.groups.is_empty()):
		next_map = null  # Instance de métier pas encore ouverte, ou salle du boss pas encore vidée : le PNJ le dit.
	if next_map != null and (str(gate.get("cle", "")).is_empty() or p.character.inventory.remove(gate["cle"])):
		# Portier : la clé (s'il en faut une) contre l'entrée ; les gardiens des étages font sortir de la tour.
		var others: Array[Dictionary] = []
		_set_map(p, next_map, next_map.spawn, others)
		_append_map_change(events, others, {"type": Protocol.EVT_MAP_CHANGED, "carte": p.map.id, "nom": p.map.display_name, "position": p.cell})
		events.append_array(_inventory_events(p))
		return events
	if npc.get("enclos", false) and data != null:
		events.append(_paddock_event(p, npc["id"]))
		return events
	if (npc.get("marchand", false) or npc.get("vitrine", false)) and data != null:
		# Vitrine de la bêta (à retirer avec les panoplies prédéfinies) : les panoplies élémentaires offertes, sans vente.
		events.append({"type": Protocol.EVT_SHOP, "pnj": npc["id"], "nom": npc["nom"], "case": npc_cell, "repliques": npc["repliques"].duplicate(),
			"articles": _shop_articles(p.character, npc.get("vitrine", false)), "taux_revente": Item.RESALE_RATE, "vitrine": npc.get("vitrine", false)})
		return events
	events.append({
		"type": Protocol.EVT_DIALOGUE,
		"pnj": npc["id"],
		"nom": npc["nom"],
		"case": npc_cell,
		"repliques": npc["repliques"].duplicate(),
		"explication": npc.get("explication", []).duplicate(),
	})
	return events


## Case de départ d'une commande d'exploration : la position du joueur, ou la case du trajet en
## cours où il s'arrête (`interrompre_a`). `null` si cette case n'est pas sur le trajet.
func _start_cell(p: PlayerState, command: Dictionary) -> Variant:
	if not command.has("interrompre_a"):
		return p.cell
	var stop: Variant = command["interrompre_a"]
	if typeof(stop) != TYPE_VECTOR2I or (stop not in p.last_walk and stop != p.cell):
		return null
	return stop


func _remember_walk(p: PlayerState, from: Vector2i, path: Array[Vector2i]) -> void:
	p.last_walk = [from]
	p.last_walk.append_array(path)


## Change de carte : le joueur quitte la carte vivante de l'ancienne (qui garde ses groupes) et
## entre dans celle de la nouvelle, créée à la première visite. La carte rejoint les cartes visitées
## du personnage. Les autres joueurs des deux cartes l'apprennent par `events` (EVT_PLAYER_LEFT et
## EVT_PLAYER_JOINED, seulement s'il y en a : jamais en solo).
func _set_map(p: PlayerState, next_map: GameMap, player_cell: Vector2i, events: Array[Dictionary] = []) -> void:
	_end_exchange(p, Exchange.CLOSED_LEFT, events)
	_leave_instance(p, events)
	_loaded_maps[next_map.id] = next_map
	var owner := p.dungeon
	p.dungeon = "" if next_map.dungeon.is_empty() else owner if not owner.is_empty() else _dungeon_owner(p)
	_dungeon_closing.erase(p.dungeon)
	p.instance = _plot_instance(p, next_map) if not next_map.job.is_empty() else _instance(next_map.id, next_map.id + "#" + p.dungeon) \
		if not p.dungeon.is_empty() else _instance(next_map.id)
	if not owner.is_empty() and owner != p.dungeon:
		_close_dungeon(owner)
	if not p.instance.has_players():
		p.instance.wander_times.clear()  # Une carte qui se réveille : pas de promenade tout de suite.
	var others := p.instance.player_ids()
	p.instance.add_player(p.id, player_cell, not p.hidden)
	p.character.visit_map(next_map.id)
	p.last_walk.clear()
	p.gifts.clear()
	if not others.is_empty():
		events.append(_player_joined_event(p))
	events.append_array(_party_events(p.party_leader))  # Les membres voient où il est.


## Un groupe qui n'est plus combattu (joueur vaincu ou parti) redevient visible pour les autres
## joueurs de la carte.
func _release_group(instance: MapInstance, group_id: String, events: Array[Dictionary]) -> void:
	if instance.groups.get(group_id, {}).get("detache", false):
		instance.groups.erase(group_id)  # Un groupe détaché disparaît : un autre a déjà repris sa place.
		instance.positions.erase(group_id)
	elif instance.groups.has(group_id) and instance.player_ids().size() > 1:
		events.append({"type": Protocol.EVT_GROUP_RELEASED, "carte": instance.map.id, "groupe": group_view(instance.groups[group_id])})


func _leave_instance(p: PlayerState, events: Array[Dictionary]) -> void:
	if p.instance == null:
		return
	p.instance.remove_player(p.id)
	if p.instance.has_players():
		events.append({"type": Protocol.EVT_PLAYER_LEFT, "carte": p.map.id, "entite": p.id})
	instances.erase(p.map.id + "@" + p.id)  # Instance de métier : refaite à la prochaine entrée.
	p.instance = null


## Donjon (GDD § 12.1) : l'instance appartient au chef du groupe (ou au premier héros de l'équipe, ou au joueur seul).
func _dungeon_owner(p: PlayerState) -> String:
	return p.party_leader if not p.party_leader.is_empty() else p.heroes[0] if not p.heroes.is_empty() else p.id


## Ferme les salles d'un donjon (clés « carte#propriétaire ») quand plus aucun joueur n'y est.
func _close_dungeon(owner: String) -> void:
	if players.values().all(func(other: PlayerState) -> bool: return other.dungeon != owner):
		for key: String in instances.keys().filter(func(key: String) -> bool: return key.ends_with("#" + owner)):
			instances.erase(key)


## Instance de métier du joueur (GDD § 10.3) : sa copie de la carte, avec ses ressources posées et leur pousse en cours
## (horloge réelle : le temps passé dehors compte).
func _plot_instance(p: PlayerState, source: GameMap) -> MapInstance:
	var private_map: GameMap = _map_loader.call(source.id) if _map_loader.is_valid() else source
	var state := p.character.plot_state(source.job)
	private_map.apply_plots(Plots.markers(state))
	var instance := MapInstance.new(private_map)
	for cell_key: String in state["parcelles"]:
		if float(state["parcelles"][cell_key][1]) > wall_clock.call():
			instance.depleted[Plots.cell_of(cell_key)] = clock + float(state["parcelles"][cell_key][1]) - wall_clock.call()
	instances[source.id + "@" + p.id] = instance
	return instance


## Un joueur arrive sur une carte où il y a déjà du monde : ce que les autres en voient.
func _player_joined_event(p: PlayerState) -> Dictionary:
	return {"type": Protocol.EVT_PLAYER_JOINED, "carte": p.map.id, "joueur": player_view(p)}


## Ce que les autres joueurs voient d'un joueur : { id, nom, race, voie, palier (nom du palier de
## réputation de sa classe active), case, assis }.
func player_view(p: PlayerState) -> Dictionary:
	return {"id": p.id, "nom": p.character.display_name, "race": p.character.race_id, "voie": p.character.voie_id,
		"palier": Character.tier_name(p.character.tier()), "case": p.cell, "assis": p.sitting}


## Carte vivante d'une carte, créée (avec ses groupes, comme à une première visite) au besoin ;
## `null` si la carte est introuvable.
func _instance(map_id: String, key := map_id) -> MapInstance:
	if instances.has(key):
		return instances[key]
	var source := _load_map(map_id)
	if source == null:
		return null
	var groups := {}
	for group in available_groups(source):
		groups[group["id"]] = GameMap.compose_group(group, rng)
	var instance := MapInstance.new(source, groups)
	instances[key] = instance
	return instance


func _load_map(map_id: String) -> GameMap:
	if _loaded_maps.has(map_id):
		return _loaded_maps[map_id]
	if not _map_loader.is_valid():
		return null
	var loaded: GameMap = _map_loader.call(map_id)
	if loaded != null:
		_loaded_maps[map_id] = loaded
	return loaded


## Le joueur marche jusqu'au groupe de monstres, puis le combat commence.
func _engage(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var group_id: Variant = command.get("groupe")
	var entity_id: Variant = command.get("entite")
	if typeof(entity_id) != TYPE_STRING or entity_id != p.id or typeof(group_id) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if not p.instance.groups.has(group_id):
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	if p.instance.fighting.has(group_id):
		return _refused(command, Protocol.REASON_GROUP_IN_COMBAT)
	if data == null or not data.voies.has(p.character.voie_id):
		return _refused(command, Protocol.REASON_WRONG_PHASE)
	if p.character.inventory.is_overloaded():
		return _refused(command, Protocol.REASON_INVENTORY_OVERLOADED)
	var group: Dictionary = p.instance.groups[group_id]
	var start: Variant = _start_cell(p, command)
	if start == null:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var from: Vector2i = start
	var target: Vector2i = group["case"]
	var path := p.map.find_path(from, target)
	if path.is_empty() and from != target:
		return _refused(command, Protocol.REASON_NO_PATH)

	var events: Array[Dictionary] = []
	if not path.is_empty() or command.has("interrompre_a"):
		events.append(_moved_event(p, from, path))
	p.cell = target
	p.last_walk.clear()
	var replaced: String = group_id
	if group.get("reapparition_au_combat", false):
		# Tour céleste : le groupe combattu se détache, un nouveau reviendra à sa place pendant le combat.
		_schedule_respawn(p.map.id, group)
		group_id = "%s_combat_%d" % [replaced, _combat_count]
		group = group.duplicate(true)
		group.merge({"id": group_id, "detache": true}, true)
		p.instance.groups.erase(replaced)
		p.instance.positions.erase(replaced)
		p.instance.groups[group_id] = group
		p.instance.positions[group_id] = target
	p.combat = _create_combat(p, group)
	p.last_combat = p.combat
	p.combat_group = group_id
	p.fight_mates.assign([p.id])
	p.instance.fighting[group_id] = p.id
	if p.instance.player_ids().size() > 1:
		# Le groupe et le joueur disparaissent pour les autres joueurs de la carte, qui voient les
		# épées du combat (GDD § 16.5, M2).
		events.append({"type": Protocol.EVT_GROUP_ENGAGED, "carte": p.map.id, "groupe": group_id, "entite": p.id, "case": target,
			"remplace": replaced})
	var start_events := p.combat.start()
	start_events[0]["groupe"] = group_id
	events.append_array(start_events)
	for hero in _other_heroes(p):  # Mode héros : toute l'équipe combat.
		if data.voies.has(hero.character.voie_id) and not hero.character.inventory.is_overloaded():
			events.append_array(_enter_combat(hero, p))
	return events


## Rejoint, pendant le placement, le combat d'un membre de son groupe sur la même carte (GDD § 16.5,
## M2) : le joueur arrive sur une case de placement libre, et disparaît de la carte chez les autres.
func _join_combat(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var group_id: Variant = command.get("groupe")
	if command.get("entite") != p.id or typeof(group_id) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var starter: PlayerState = players.get(p.instance.fighting.get(group_id, ""))
	if starter == null or starter.combat == null or starter.instance != p.instance:
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	var combat := starter.combat
	var team := _team_of(combat)
	var party_mate := false
	for member in team:
		party_mate = party_mate or (not p.party_leader.is_empty() and member.party_leader == p.party_leader)
	if not party_mate:
		return _refused(command, Protocol.REASON_NOT_IN_PARTY)
	if combat.locked:
		return _refused(command, Protocol.REASON_COMBAT_LOCKED)
	if combat.state != Combat.State.PLACEMENT:
		return _refused(command, Protocol.REASON_COMBAT_STARTED)
	if data == null or not data.voies.has(p.character.voie_id):
		return _refused(command, Protocol.REASON_WRONG_PHASE)
	if p.character.inventory.is_overloaded():
		return _refused(command, Protocol.REASON_INVENTORY_OVERLOADED)
	return _enter_combat(p, starter)


## Le joueur entre dans le combat de `starter`, sur une case de placement libre.
func _enter_combat(p: PlayerState, starter: PlayerState) -> Array[Dictionary]:
	var combat := starter.combat
	var team := _team_of(combat)
	var joined := combat.add_player_fighter(data.create_character_fighter(p.character, p.id))
	if joined[0]["type"] == Protocol.EVT_REFUSED:
		joined[0]["commande"] = Protocol.CMD_JOIN_COMBAT
		return joined
	var events: Array[Dictionary] = []
	if p.sitting:
		p.sitting = false
		events.append(_sat_event(p))
	p.cell = starter.cell
	p.last_walk.clear()
	p.combat = combat
	p.last_combat = combat
	p.combat_group = starter.combat_group
	p.combat_loot_bonus = starter.combat_loot_bonus
	team.append(p)
	var mates: Array[String] = []
	for member in team:
		mates.append(member.id)
	for member in team:
		member.fight_mates.assign(mates)
	if not p.hidden:
		events.append({"type": Protocol.EVT_GROUP_ENGAGED, "carte": p.map.id, "groupe": p.combat_group, "entite": p.id, "case": p.cell})
	var start := combat.start()[0]
	start["groupe"] = p.combat_group
	start["prets"] = combat.ready.keys()
	start[Protocol.FIELD_FOR] = p.id
	events.append(start)
	events.append_array(joined)
	return events


## Joueurs (connectés ou absents) d'un combat.
func _team_of(combat: Combat) -> Array[PlayerState]:
	var team: Array[PlayerState] = []
	if combat == null:
		return team
	for fighter in combat.player_fighters():
		var member: PlayerState = players.get(fighter.id)
		if member != null and member.combat == combat:
			team.append(member)
	return team


## Autres joueurs connectés du combat de `p`.
func _present_mates(p: PlayerState) -> Array[PlayerState]:
	var mates: Array[PlayerState] = []
	for member in _team_of(p.combat):
		if member != p and not member.away:
			mates.append(member)
	return mates


## Le joueur quitte son combat, qui continue sans lui (déconnexion définitive) : son combattant reste,
## absent, et le combat passe à un autre joueur s'il l'avait engagé.
func _quit_combat(p: PlayerState) -> void:
	if p.instance != null and p.instance.fighting.get(p.combat_group) == p.id:
		for member in _team_of(p.combat):
			if member != p:
				p.instance.fighting[p.combat_group] = member.id
				break
	p.combat = null
	p.combat_group = ""


## Événements de combat produits sans commande d'un joueur : ils nomment un joueur du combat
## (`Protocol.FIELD_COMBAT_OF`, autre que `avoid` si possible) pour trouver leurs destinataires.
func _tag_combat(events: Array[Dictionary], team: Array[PlayerState], avoid: PlayerState = null) -> Array[Dictionary]:
	if team.is_empty():
		return events
	var owner := team[0]
	for member in team:
		if member != avoid:
			owner = member
			break
	for event in events:
		if Protocol.scope_of(event) == Protocol.SCOPE_COMBAT:
			event[Protocol.FIELD_COMBAT_OF] = owner.id
	return events


## Les épées d'un combat sur la carte, pour les autres joueurs : { groupe, case, joueurs, placement }.
func _fight_view(instance: MapInstance, group_id: String, combat: Combat) -> Dictionary:
	var ids: Array = []
	for member in _team_of(combat):
		ids.append(member.id)
	var group: Dictionary = instance.groups.get(group_id, {})
	return {"groupe": group_id, "case": group.get("case", Vector2i(-1, -1)), "joueurs": ids,
		"placement": combat.state == Combat.State.PLACEMENT, "ferme": combat.locked, "spectateurs": combat.spectators_allowed}


## Verrous du combat (`CMD_COMBAT_LOCK`), par le joueur qui l'a engagé : toute la carte l'apprend
## (épées) ; spectateurs interdits, ceux qui regardent s'en vont.
func _combat_lock(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var locked: Variant = command.get("ferme", p.combat.locked)
	var allowed: Variant = command.get("spectateurs", p.combat.spectators_allowed)
	if typeof(locked) != TYPE_BOOL or typeof(allowed) != TYPE_BOOL:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if p.instance.fighting.get(p.combat_group) != p.id:
		return _refused(command, Protocol.REASON_NOT_FIGHT_LEADER)
	p.combat.locked = locked
	p.combat.spectators_allowed = allowed
	var events: Array[Dictionary] = [{"type": Protocol.EVT_COMBAT_LOCK, "carte": p.map.id, "groupe": p.combat_group,
		"ferme": locked, "spectateurs": allowed}]
	if not allowed:
		_release_spectators(p.combat, false, events)
	return events


## Regarde le combat d'un autre joueur de la carte (`CMD_WATCH_COMBAT`) : le joueur reste sur la
## carte, mais ne fait plus rien d'autre jusqu'à `CMD_STOP_WATCHING` ou la fin du combat.
func _watch_combat(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var group_id: Variant = command.get("groupe")
	if command.get("entite") != p.id or typeof(group_id) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var starter: PlayerState = players.get(p.instance.fighting.get(group_id, ""))
	if starter == null or starter.combat == null or starter.instance != p.instance or starter == p:
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	if not starter.combat.spectators_allowed:
		return _refused(command, Protocol.REASON_NO_SPECTATORS)
	var events: Array[Dictionary] = []
	if p.sitting:
		p.sitting = false
		events.append(_sat_event(p))
	p.watching = starter.combat
	p.watching.spectators.append(p.id)
	events.append({"type": Protocol.EVT_WATCH_STARTED, "groupe": group_id})
	return events


func _stop_watching(p: PlayerState, finished: bool) -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	if p.watching != null:
		if not finished:
			p.watching.spectators.erase(p.id)
		p.watching = null
	events.append({"type": Protocol.EVT_WATCH_ENDED, "fini": finished, Protocol.FIELD_FOR: p.id})
	return events


## Les spectateurs d'un combat s'en vont (combat fini, abandonné ou spectateurs interdits).
func _release_spectators(combat: Combat, finished: bool, events: Array[Dictionary]) -> void:
	for spectator_id: String in combat.spectators.duplicate():
		var spectator: PlayerState = players.get(spectator_id)
		if spectator != null and spectator.watching == combat:
			events.append_array(_stop_watching(spectator, finished))
	if not finished:
		combat.spectators.clear()
	# Fini : la liste reste, pour leur envoyer les derniers événements du combat (`recipients`).


## Repère du joueur (`CMD_PARTY_PIN`), montré aux membres de son groupe.
func _party_pin(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var pin: Variant = command.get("repere")
	if typeof(pin) != TYPE_DICTIONARY or command.get("entite") != p.id:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	p.pin = pin
	return _party_events(p.party_leader)


# --- Chat (jalon M3) --------------------------------------------------------------------------

## Message de chat (`CMD_CHAT`) : un EVT_CHAT par destinataire (l'auteur compris), selon le canal :
## la carte de l'auteur, son groupe, tout le monde (commerce, recrutement) ou un pseudo (privé). Les
## joueurs absents (déconnectés en plein combat) ne reçoivent rien.
func _chat_message(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var channel: Variant = command.get("canal")
	var raw: Variant = command.get("texte")
	if typeof(channel) != TYPE_STRING or channel not in Chat.CHANNELS or typeof(raw) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var text := Chat.clean(raw)
	if text.is_empty():
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var targets: Array[String] = []
	var target: PlayerState = null
	match channel:
		Chat.LOCAL:
			targets = p.instance.player_ids()
		Chat.PARTY:
			if p.party_leader.is_empty():
				return _refused(command, Protocol.REASON_NOT_IN_PARTY)
			targets.assign(parties.get(p.party_leader, []))
		Chat.TRADE, Chat.RECRUIT:
			targets.assign(players.keys())
		Chat.PRIVATE:
			var addressed := _private_target(str(command.get("a", "")), text)
			target = addressed[0]
			text = addressed[1]
			if target == null or target.away:
				return _refused(command, Protocol.REASON_PLAYER_OFFLINE)
			if target == p:
				return _refused(command, Protocol.REASON_INVALID_COMMAND)
			targets.assign([p.id, target.id])
	var wait := chat.wait_time(p.id, channel, clock)
	if wait > 0.0:
		var refused := _refused(command, Protocol.REASON_CHAT_FLOOD)
		refused[0]["attente"] = ceili(wait)
		return refused
	chat.record(p.id, p.character.display_name, channel, text, clock, target.id if target != null else "")
	if p.id not in targets:
		targets.append(p.id)
	var events: Array[Dictionary] = []
	for target_id in targets:
		var receiver: PlayerState = players.get(target_id)
		if receiver == null or receiver.away or Relations.has(receiver.ignored, p.character.display_name):
			continue  # Un joueur qui ignore l'auteur ne reçoit rien (l'auteur n'en sait rien).
		var event := {"type": Protocol.EVT_CHAT, "canal": channel, "de": p.id, "auteur": p.character.display_name,
			"texte": text, Protocol.FIELD_FOR: target_id}
		if target != null:
			event["a"] = target.character.display_name
		events.append(event)
	return events


## Destinataire d'un privé et texte qui reste : [PlayerState ou null, texte]. Un pseudo peut contenir
## des espaces (« Soso la fusée ») alors que `/w Soso la fusée salut` ne donne que le premier mot dans
## `a` : on cherche le plus long pseudo connecté qui commence `a` suivi du texte, et on l'ôte du texte.
func _private_target(addressed: String, text: String) -> Array:
	var full := (addressed.strip_edges() + " " + text).strip_edges()
	var lowered := full.to_lower()
	var found: PlayerState = null
	var found_length := 0
	for other: PlayerState in players.values():
		var other_name := other.character.display_name.to_lower()
		if other_name.length() <= found_length or other_name.length() < addressed.strip_edges().length():
			continue
		if lowered.length() > other_name.length() and lowered.begins_with(other_name) and lowered[other_name.length()] == " ":
			found = other
			found_length = other_name.length()
	if found == null:
		return [player_named(addressed), text]
	return [found, full.substr(found_length).strip_edges()]


## Joueur connecté de ce pseudo, sans tenir compte des majuscules (null s'il n'y en a pas).
func player_named(player_name: String) -> PlayerState:
	var wanted := player_name.strip_edges().to_lower()
	for other: PlayerState in players.values():
		if other.character.display_name.to_lower() == wanted:
			return other
	return null


# --- Amis, ignorés et signalements (jalon M3) -----------------------------------------------------

## Reprend les listes d'amis et d'ignorés d'une sauvegarde (`player_save`), avant le premier
## instantané du joueur.
func restore_relations(id: String, saved: Dictionary) -> void:
	var p: PlayerState = players.get(id)
	if p != null:
		p.friends = Relations.read_list(saved.get("amis"))
		p.ignored = Relations.read_list(saved.get("ignores"))
		p.friend_looks = Relations.read_looks(saved.get("apparences"), p.friends)


## Amis et ignorés du joueur, tels qu'il les voit : le statut d'un ami (en ligne, carte, combat)
## seulement s'il nous compte aussi parmi les siens ; sa race et sa Voie (portrait) dès qu'on l'a vu
## connecté une fois.
func relations_view(p: PlayerState) -> Dictionary:
	var friends: Array = []
	for friend_name in p.friends:
		var friend := player_named(friend_name)
		if friend != null:
			p.friend_looks[friend_name.to_lower()] = {"race": friend.character.race_id, "voie": friend.character.voie_id}
		var shown := friend != null and not friend.away and Relations.has(friend.friends, p.character.display_name)
		var look: Dictionary = p.friend_looks.get(friend_name.to_lower(), {})
		friends.append({"nom": friend.character.display_name if friend != null else friend_name, "en_ligne": shown,
			"carte": friend.map.id if shown else "", "combat": shown and friend.in_combat(),
			"race": str(look.get("race", "")), "voie": str(look.get("voie", ""))})
	return {"amis": friends, "ignores": p.ignored.duplicate()}


## EVT_RELATIONS pour chaque joueur connecté qui compte `p` parmi ses amis, quand `p` arrive ou
## part : sa liste à jour et, si `p` le compte aussi parmi les siens, une annonce.
func presence_events(p: PlayerState, online: bool) -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	for other: PlayerState in players.values():
		if other == p or other.away or not Relations.has(other.friends, p.character.display_name):
			continue
		var event := {"type": Protocol.EVT_RELATIONS, Protocol.FIELD_FOR: other.id, "annonce": ""}
		event.merge(relations_view(other))
		if Relations.has(p.friends, other.character.display_name):
			event["annonce"] = ("%s vient de se connecter." if online else "%s vient de partir.") % p.character.display_name
		events.append(event)
	return events


## Ajoute, retire ou ignore un joueur (`CMD_RELATIONS`) ; une action vide redemande la liste.
func _relations_command(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var action: Variant = command.get("action", "")
	var raw: Variant = command.get("nom", "")
	if typeof(action) != TYPE_STRING or action not in Relations.ACTIONS or typeof(raw) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var other_name: String = raw.strip_edges()
	var other := player_named(other_name)
	if other != null:
		other_name = other.character.display_name  # Le pseudo tel qu'il s'écrit.
	if not action.is_empty() and (not Character.name_error(other_name).is_empty()
			or other_name.to_lower() == p.character.display_name.to_lower()):
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var events: Array[Dictionary] = []
	match action:
		Relations.ADD, Relations.IGNORE:
			var list: Array[String] = p.friends if action == Relations.ADD else p.ignored
			if not Relations.has(list, other_name):
				if list.size() >= Relations.MAX_ENTRIES:
					return _refused(command, Protocol.REASON_LIST_FULL)
				list.append(other_name)
			# Ami ou ignoré, pas les deux.
			var other_list: Array[String] = p.ignored if action == Relations.ADD else p.friends
			if Relations.has(other_list, other_name):
				other_list.remove_at(Relations.find(other_list, other_name))
		Relations.REMOVE, Relations.UNIGNORE:
			var list: Array[String] = p.friends if action == Relations.REMOVE else p.ignored
			if Relations.has(list, other_name):
				list.remove_at(Relations.find(list, other_name))
	if not Relations.has(p.friends, other_name):
		p.friend_looks.erase(other_name.to_lower())
	var own := {"type": Protocol.EVT_RELATIONS, Protocol.FIELD_FOR: p.id, "annonce": ""}
	own.merge(relations_view(p))
	events.append(own)
	# Son statut apparaît (ou disparaît) chez l'autre, s'il le compte parmi ses amis.
	if other != null and other != p and action in [Relations.ADD, Relations.REMOVE, Relations.IGNORE] \
			and Relations.has(other.friends, p.character.display_name) and not other.away:
		var theirs := {"type": Protocol.EVT_RELATIONS, Protocol.FIELD_FOR: other.id, "annonce": ""}
		theirs.merge(relations_view(other))
		events.append(theirs)
	return events


## Signale un joueur (`CMD_REPORT`) : connecté, ou auteur d'un message encore au journal du chat.
## Le signalement garde ses derniers messages ; le serveur le prend par `take_reports`.
func _report(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var raw_name: Variant = command.get("nom")
	var reason: Variant = command.get("motif")
	var raw_comment: Variant = command.get("commentaire", "")
	if typeof(raw_name) != TYPE_STRING or typeof(reason) != TYPE_STRING or not Relations.REPORT_REASONS.has(reason) \
			or typeof(raw_comment) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var target_name: String = raw_name.strip_edges()
	var target_id := ""
	var target := player_named(target_name)
	if target != null:
		target_id = target.id
		target_name = target.character.display_name
	else:
		target_id = chat.author_id(target_name)
	if target_id.is_empty() or target_id == p.id:
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	var key := target_name.to_lower()
	if p.reports.has(key) and clock - float(p.reports[key]) < Relations.REPORT_DELAY:
		return _refused(command, Protocol.REASON_ALREADY_REPORTED)
	p.reports[key] = clock
	_reports.append({
		"auteur": p.id,
		"auteur_nom": p.character.display_name,
		"cible": target_id,
		"cible_nom": target_name,
		"motif": reason,
		"commentaire": Chat.clean(raw_comment).left(Relations.COMMENT_LENGTH),
		"messages": chat.recent_by(target_id, Relations.REPORT_MESSAGES),
		"carte": target.map.id if target != null else "",
	})
	var events: Array[Dictionary] = [{"type": Protocol.EVT_REPORTED, "nom": target_name}]
	return events


## Signalements faits depuis le dernier appel (à enregistrer) ; la liste est vidée.
func take_reports() -> Array[Dictionary]:
	var taken := _reports.duplicate()
	_reports.clear()
	return taken


# --- Échanges entre joueurs (jalon M4) ----------------------------------------------------------

func _exchange_command(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var action: Variant = command.get("action")
	if not _is_player_command(p, command) or action not in Exchange.ACTIONS:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	match action:
		Exchange.PROPOSE:
			return _exchange_propose(p, command)
		Exchange.ACCEPT, Exchange.DECLINE:
			return _exchange_answer(p, command, action == Exchange.ACCEPT)
		Exchange.CANCEL:
			var events: Array[Dictionary] = []
			_end_exchange(p, Exchange.CLOSED_CANCELLED, events)
			return events
	if p.exchange == null:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	match action:
		Exchange.ITEM:
			return _exchange_item(p, command)
		Exchange.ECUS:
			var amount: Variant = command.get("brumes")
			if typeof(amount) != TYPE_INT or amount < 0 or amount > p.character.inventory.ecus:
				return _refused(command, Protocol.REASON_NOT_ENOUGH_ECUS)
			p.exchange.set_ecus(p.id, amount, clock)
			return _exchange_views(p.exchange)
	return _exchange_validate(p, command)


## Libre pour un échange : connecté, en exploration, sans échange ni spectateur.
func _exchange_free(p: PlayerState) -> bool:
	return p != null and not p.away and p.combat == null and p.watching == null and p.exchange == null


func _exchange_propose(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var target: PlayerState = players.get(command.get("joueur", ""))
	if target == null or target == p or target.instance != p.instance:
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	if not _exchange_free(p):
		return _refused(command, Protocol.REASON_IN_EXCHANGE if p.exchange != null else Protocol.REASON_WRONG_PHASE)
	if not _exchange_free(target):
		return _refused(command, Protocol.REASON_PLAYER_BUSY)
	if p.heroes.has(target.id):
		# Mode héros : l'échange s'ouvre tout de suite avec un autre héros (le même joueur valide pour lui).
		p.exchange = Exchange.new(p.id, target.id, clock)
		target.exchange = p.exchange
		return _exchange_views(p.exchange)
	var events: Array[Dictionary] = []
	_withdraw_request(p, events)
	p.exchange_asked = target.id
	if Relations.has(target.ignored, p.character.display_name):
		return events  # Ignoré : la proposition se perd, sans le dire.
	events.append({"type": Protocol.EVT_EXCHANGE_REQUEST, Protocol.FIELD_FOR: target.id, "de": p.id,
		"nom": p.character.display_name})
	return events


func _exchange_answer(p: PlayerState, command: Dictionary, accepted: bool) -> Array[Dictionary]:
	var asker: PlayerState = players.get(command.get("joueur", ""))
	if asker == null or asker.exchange_asked != p.id:
		return _refused(command, Protocol.REASON_NO_INVITATION)
	asker.exchange_asked = ""
	if not accepted:
		var declined: Array[Dictionary] = [_exchange_closed(asker, p, Exchange.CLOSED_DECLINED)]
		return declined
	if asker.instance != p.instance:
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	if not _exchange_free(p) or not _exchange_free(asker):
		return _refused(command, Protocol.REASON_PLAYER_BUSY)
	var events: Array[Dictionary] = []
	_withdraw_request(p, events)
	var exchange := Exchange.new(asker.id, p.id, clock)
	asker.exchange = exchange
	p.exchange = exchange
	events.append_array(_exchange_views(exchange))
	return events


func _exchange_item(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var uid: Variant = command.get("objet")
	var quantity: Variant = command.get("quantite", 1)
	if typeof(uid) != TYPE_STRING or typeof(quantity) != TYPE_INT or quantity < 0:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var inventory := p.character.inventory
	if quantity > 0:
		if not inventory.entries.has(uid) or data == null or not data.items.has(inventory.entries[uid]["objet"]):
			return _refused(command, Protocol.REASON_UNKNOWN_ITEM)
		if not inventory.slot_of(uid).is_empty():
			return _refused(command, Protocol.REASON_ITEM_WORN)
		if _is_quest_item(p, uid):
			return _refused(command, Protocol.REASON_QUEST_ITEM)
		if quantity > int(inventory.entries[uid]["quantite"]):
			return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if not p.exchange.set_item(p.id, uid, quantity, clock):
		return _refused(command, Protocol.REASON_OFFER_FULL)
	return _exchange_views(p.exchange)


## Validation : l'échange se fait quand les deux ont validé ; impossible à ce moment-là (sac plein),
## les validations tombent et les deux le voient.
func _exchange_validate(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var exchange := p.exchange
	if exchange.wait_time(clock) > 0.0:
		return _refused(command, Protocol.REASON_TOO_SOON)
	exchange.validated[p.id] = true
	if p.heroes.has(exchange.other(p.id)):
		exchange.validated[exchange.other(p.id)] = true  # Mode héros : l'autre héros est joué par le même joueur.
	if not exchange.both_validated():
		return _exchange_views(exchange)
	var pair: Array[PlayerState] = [players[exchange.players[0]], players[exchange.players[1]]]
	if not exchange.conclude(_exchange_inventories(exchange), data.items):
		exchange.validated[pair[0].id] = false
		exchange.validated[pair[1].id] = false
		return _exchange_views(exchange, "Échange impossible : un sac est plein, ou une offre a changé.")
	var events: Array[Dictionary] = []
	for member in pair:
		member.exchange = null
	_exchanges.append([pair[0].id, pair[1].id])
	for member in pair:
		var other: PlayerState = pair[1] if member == pair[0] else pair[0]
		events.append(_exchange_closed(member, other, Exchange.CLOSED_DONE))
		for event in _inventory_events(member):
			event[Protocol.FIELD_FOR] = member.id
			events.append(event)
	return events


## Échanges conclus depuis le dernier appel ([id, id] chacun), à sauvegarder ensemble ; la liste
## est vidée.
func take_exchanges() -> Array[Array]:
	var done := _exchanges.duplicate()
	_exchanges.clear()
	return done


func _exchange_inventories(exchange: Exchange) -> Dictionary:
	var inventories := {}
	for id in exchange.players:
		inventories[id] = (players[id] as PlayerState).character.inventory
	return inventories


## EVT_EXCHANGE pour chacun des deux joueurs.
func _exchange_views(exchange: Exchange, error := "") -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	var inventories := _exchange_inventories(exchange)
	for id in exchange.players:
		var event := {"type": Protocol.EVT_EXCHANGE, Protocol.FIELD_FOR: id,
			"nom": (players[exchange.other(id)] as PlayerState).character.display_name, "erreur": error}
		event.merge(exchange.view(id, inventories, clock))
		events.append(event)
	return events


func _exchange_closed(p: PlayerState, other: PlayerState, reason: String) -> Dictionary:
	return {"type": Protocol.EVT_EXCHANGE_CLOSED, Protocol.FIELD_FOR: p.id, "nom": other.character.display_name,
		"raison": reason}


## Retire la proposition d'échange en attente du joueur (celui qui l'a reçue l'apprend).
func _withdraw_request(p: PlayerState, events: Array[Dictionary]) -> void:
	var asked: PlayerState = players.get(p.exchange_asked)
	p.exchange_asked = ""
	if asked != null:
		events.append(_exchange_closed(asked, p, Exchange.CLOSED_CANCELLED))


## Fin de l'échange du joueur (annulé, parti), et de sa proposition en attente (en partant, aussi
## de celles qu'il a reçues) : rien ne bouge, les deux le voient.
func _end_exchange(p: PlayerState, reason: String, events: Array[Dictionary]) -> void:
	_withdraw_request(p, events)
	if reason == Exchange.CLOSED_LEFT:
		for asker: PlayerState in players.values():
			if asker.exchange_asked == p.id:  # Proposition reçue d'un joueur : il apprend le départ.
				asker.exchange_asked = ""
				events.append(_exchange_closed(asker, p, reason))
	var exchange := p.exchange
	if exchange == null:
		return
	for id in exchange.players:
		var member: PlayerState = players.get(id)
		if member != null:
			member.exchange = null
			if member != p:
				events.append(_exchange_closed(member, p, reason))
	if players.has(p.id):
		events.append(_exchange_closed(p, players.get(exchange.other(p.id), p), reason))


# --- Groupes de joueurs ------------------------------------------------------------------------

## Le groupe d'un chef, tel que le voient ses membres : { chef, membres: [{ id, nom, niveau, race,
## voie, absent }] } ({ chef: "", membres: [] } sans groupe).
func _party_view(leader_id: String) -> Dictionary:
	var members: Array = []
	for member_id: String in parties.get(leader_id, []):
		var member: PlayerState = players[member_id]
		members.append({"id": member_id, "nom": member.character.display_name, "palier": Character.tier_name(member.character.tier()),
			"race": member.character.race_id, "voie": member.character.voie_id, "absent": member.away,
			"carte": member.map.id if member.map != null else "", "repere": member.pin})
	return {"chef": leader_id if not members.is_empty() else "", "membres": members}


## EVT_PARTY pour chaque membre du groupe de ce chef.
func _party_events(leader_id: String) -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	var view := _party_view(leader_id)
	for member_id: String in parties.get(leader_id, []):
		var event := {"type": Protocol.EVT_PARTY, Protocol.FIELD_FOR: member_id}
		event.merge(view)
		events.append(event)
	return events


func _party_invite(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var target: PlayerState = players.get(command.get("joueur", ""))
	if target == null or target == p or target.away:
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	if not target.party_leader.is_empty():
		return _refused(command, Protocol.REASON_ALREADY_IN_PARTY)
	if parties.get(p.party_leader, []).size() >= PARTY_MAX:
		return _refused(command, Protocol.REASON_PARTY_FULL)
	if Relations.has(target.ignored, p.character.display_name):
		return [] as Array[Dictionary]  # Ignoré : l'invitation se perd, sans le dire.
	target.invitations[p.id] = true
	var events: Array[Dictionary] = [{"type": Protocol.EVT_PARTY_INVITE, "chef": p.id, "nom": p.character.display_name,
		Protocol.FIELD_FOR: target.id}]
	return events


func _party_answer(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var leader_id: Variant = command.get("chef")
	if typeof(leader_id) != TYPE_STRING or not p.invitations.has(leader_id):
		return _refused(command, Protocol.REASON_NO_INVITATION)
	p.invitations.erase(leader_id)
	var inviter: PlayerState = players.get(leader_id)
	if inviter == null:
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	# Tout membre invite dans son groupe : le chef est celui de qui a invité (lui-même s'il est seul).
	var leader: PlayerState = players.get(inviter.party_leader, inviter)
	if not command.get("accepte", false):
		var declined: Array[Dictionary] = [{"type": Protocol.EVT_PARTY_DECLINED, "nom": p.character.display_name,
			Protocol.FIELD_FOR: inviter.id}]
		return declined
	if not p.party_leader.is_empty():
		return _refused(command, Protocol.REASON_ALREADY_IN_PARTY)
	if parties.get(leader.id, []).size() >= PARTY_MAX:
		return _refused(command, Protocol.REASON_PARTY_FULL)
	if not parties.has(leader.id):
		parties[leader.id] = [leader.id] as Array[String]
		leader.party_leader = leader.id
	(parties[leader.id] as Array[String]).append(p.id)
	p.party_leader = leader.id
	p.invitations.clear()
	return _party_events(leader.id)


## Le joueur quitte son groupe : le suivant devient chef, et un groupe d'un seul joueur se dissout.
func _leave_party(p: PlayerState, events: Array[Dictionary]) -> void:
	for invited: PlayerState in players.values():
		invited.invitations.erase(p.id)
	if p.party_leader.is_empty():
		return
	var leader_id := p.party_leader
	var members: Array[String] = parties[leader_id]
	members.erase(p.id)
	parties.erase(leader_id)
	p.party_leader = ""
	events.append({"type": Protocol.EVT_PARTY, "chef": "", "membres": [], Protocol.FIELD_FOR: p.id})
	if members.size() < 2:
		for member_id in members:
			players[member_id].party_leader = ""
			events.append({"type": Protocol.EVT_PARTY, "chef": "", "membres": [], Protocol.FIELD_FOR: member_id})
		return
	parties[members[0]] = members
	for member_id in members:
		players[member_id].party_leader = members[0]
	events.append_array(_party_events(members[0]))


## Combat sur les cases de placement de la carte, comme dans Dofus (`GameMap.placement_players`,
## `placement_monsters`), où que le groupe ait été engagé : les monstres sur des cases « m » tirées
## au hasard, le joueur sur la première case « j », libre d'en changer pendant le placement. Les
## côtés sont tirés au sort à chaque combat : une fois sur deux, les camps échangent leurs cases
## (si les cases « j » suffisent au plus grand groupe).
func _create_combat(p: PlayerState, group: Dictionary) -> Combat:
	var fighters: Array[Fighter] = []
	var seed_value := hash(p.map.id) + _combat_count + 1
	var shuffle := RandomNumberGenerator.new()
	shuffle.seed = seed_value
	var monster_cells: Array[Vector2i] = p.map.placement_monsters.duplicate()
	var placement: Array[Vector2i] = p.map.placement_players.duplicate()
	if shuffle.randi_range(0, 1) == 1 and placement.size() >= maxi(GameMap.MIN_PLACEMENT, group["monstres"].size()) \
			and monster_cells.size() >= p.heroes.size():
		var swap_sides := monster_cells
		monster_cells = placement
		placement = swap_sides
	for i in range(monster_cells.size() - 1, 0, -1):
		var k := shuffle.randi_range(0, i)
		var swap := monster_cells[i]
		monster_cells[i] = monster_cells[k]
		monster_cells[k] = swap
	var index := 0
	for i in group["monstres"].size():
		var monster := data.create_monster(group["monstres"][i], "%s_%d" % [group["id"], index + 1])
		if monster == null or index >= monster_cells.size():
			continue
		monster.cell = monster_cells[index]
		fighters.append(monster)
		index += 1

	var player := data.create_character_fighter(p.character, p.id)
	player.cell = placement[0]
	fighters.append(player)
	_combat_count += 1
	var combat := Combat.new(p.map, fighters, placement, seed_value)
	combat.turn_limit = turn_seconds
	combat.placement_limit = PLACEMENT_SECONDS if turn_seconds > 0.0 else 0.0
	return combat


func _end_combat(p: PlayerState, events: Array[Dictionary]) -> void:
	var combat := p.combat
	var group_id := p.combat_group
	var combat_instance := p.instance
	var combat_map := p.map.id
	var team := _team_of(combat)
	var won := combat.winner_team == Fighter.TEAM_PLAYERS
	var loot_bonus := p.combat_loot_bonus
	combat_instance.fighting.erase(group_id)
	_release_spectators(combat, true, events)
	var map_events: Array[Dictionary] = []
	var defeated_group := ""
	if won:
		defeated_group = group_id
		var defeated: Dictionary = combat_instance.groups[group_id]
		loot_bonus = ELITE_LOOT_BONUS_PER_RANK * elite_rank(defeated)
		if defeated.has("elite"):
			_elite_defeated(defeated["elite"])
		for monster_id: String in defeated["monstres"]:
			if data != null and data.monsters.get(monster_id, {}).get("boss", false):
				_boss_defeated(monster_id)
		if not group_id.begins_with(ELITE_GROUP_PREFIX) and not defeated.get("detache", false) and combat_instance.map.dungeon.is_empty():
			_schedule_respawn(combat_map, defeated)  # Pas de réapparition en donjon.
		combat_instance.groups.erase(group_id)
		combat_instance.positions.erase(group_id)
	else:
		_release_group(combat_instance, group_id, map_events)
	var ended: Dictionary = {}
	for i in range(events.size() - 1, -1, -1):
		if events[i]["type"] == Protocol.EVT_COMBAT_ENDED:
			ended = events[i]
			events.remove_at(i)
			break
	# Butin et brumes de victoire (`Loot` : limite par monstre partagée, tirage du plus prospecteur
	# au moins prospecteur) ; progression de chacun selon ses actions (GDD § 4.5).
	var kinds: Array = []
	var monsters: Array = []
	var coins := 0
	for fighter in combat.fighters:
		if fighter.team == Fighter.TEAM_PLAYERS:
			continue
		kinds.append(fighter.kind)
		if won and data.monsters.has(fighter.kind) and not fighter.tamed:  # Apprivoisé : sans son butin.
			var monster: Dictionary = data.monsters[fighter.kind]
			monsters.append(monster)
			var coin_range: Array = monster.get("ecus", [0, 0])
			coins += combat.rng.randi_range(int(coin_range[0]), int(coin_range[1]))
	var prospections := {}
	for member in team:
		var fighter := combat.get_fighter(member.id)
		prospections[member.id] = fighter.prospection if fighter != null else Character.BASE_PROSPECTION
	var drops: Dictionary = Loot.roll(monsters, prospections, combat.rng, loot_bonus) if won else {}
	# Progression (GDD § 4.5) : facteur de difficulté du combat (monstres contre force du groupe), et
	# part de chacun de la réputation des monstres vaincus (même en cas de défaite).
	var monster_tiers: Array = []
	for fighter in combat.fighters:
		if fighter.team != Fighter.TEAM_PLAYERS:
			monster_tiers.append(fighter.tier)
	var factor := Progression.difficulty(monster_tiers, team.map(func(member: PlayerState) -> int: return Progression.player_tier(member.character.reputation())))
	# Mode héros : un héros choisi peut recevoir tout le butin et toutes les brumes.
	var receiver := p.hero_receiver if team.any(func(member: PlayerState) -> bool: return member.id == p.hero_receiver) else ""
	var kill_share := Progression.kill_reputation(combat.fighters, factor, team.size())
	var ends: Array[Dictionary] = []
	for i in team.size():
		var member := team[i]
		var block: Array[Dictionary] = []
		var own: Dictionary = ended.duplicate(true)
		ends.append(own)
		block.append(own)
		var fighter := combat.get_fighter(member.id)
		var moved: Array[Dictionary] = []
		var wake_up := {}
		var mount := member.character.inventory.equipped_entry(Mount.SLOT)
		if not mount.is_empty():  # Monture portée (GDD § 10.3) : énergie dépensée, points si le combat est gagné.
			Mount.after_fight(mount, won, monster_tiers)
		if won:
			member.character.set_hp(maxi(1, fighter.hp) if fighter != null else 1, data)
			var floor_id := combat_instance.map.next_floor
			var next_floor := _load_map(floor_id) if not floor_id.is_empty() and member.instance == combat_instance else null
			if next_floor != null:
				_set_map(member, next_floor, next_floor.spawn, moved)  # Étage d'une tour : on monte.
		else:
			member.character.set_hp(1, data)  # Vaincu : on se relève avec 1 PV.
			wake_up = _wake_up(member, moved)
			own["reveil"] = wake_up
		# Chacun progresse par ses propres actions, au facteur de difficulté du groupe (GDD § 4.5).
		_reward(member, own, Progression.gains(combat.practice.get(member.id, {}), factor, kill_share), factor, block)
		if won:
			# Brumes partagées à parts égales (le reste au premier), puis le passif de race de chacun.
			var part := coins / team.size() + (coins % team.size() if i == 0 else 0)
			var found: Array = drops.get(member.id, [])
			if not receiver.is_empty():
				part = coins if member.id == receiver else 0
				found = drops.values().reduce(func(all: Array, own_drops: Array) -> Array: return all + own_drops, []) if member.id == receiver else []
			for tamed in events.filter(func(e: Dictionary) -> bool: return e["type"] == Protocol.EVT_TAMED and e["reussi"] and e["entite"] == member.id):
				block.append(_receive_mount(member, tamed, combat))
				own["monture"] = tamed["monture"]
			_loot(member, own, found, part, combat.rng, block)
			member.quest_book.combat_won(kinds, combat.rng, own, block)
		var back := {"type": Protocol.EVT_EXPLORATION, "position": member.cell, "groupe_vaincu": defeated_group}
		if not wake_up.is_empty():
			back["reveil"] = wake_up
		block.append(back)
		if member.map.id != combat_map:
			_append_map_change(block, moved, {"type": Protocol.EVT_MAP_CHANGED, "carte": member.map.id,
				"nom": member.map.display_name, "position": member.cell})
		else:
			block.append_array(moved)
		for event in block:
			if Protocol.scope_of(event) != Protocol.SCOPE_MAP and not event.has(Protocol.FIELD_FOR):
				event[Protocol.FIELD_FOR] = member.id
		events.append_array(block)
		member.combat = null
		member.combat_group = ""
		member.combat_loot_bonus = 0.0
		if member.away:
			_departed.append(member.id)
	# Gains de chacun, pour le tableau de fin de tous (`gains` : id → { reputation, ecus, butin, paliers }).
	if team.size() > 1:
		var gains := {}
		for own in ends:
			gains[own[Protocol.FIELD_FOR]] = {"reputation": own.get("reputation", 0), "ecus": own.get("ecus", 0),
				"caracteristiques": own.get("caracteristiques", {}),
				"butin": own.get("butin", []), "paliers": own.get("paliers", [])}
		for own in ends:
			own["gains"] = gains.duplicate(true)
	# Les joueurs du combat réapparaissent pour les autres joueurs de la carte, et ses épées disparaissent.
	if combat_instance.player_ids().size() > 1:
		for member in team:
			if member.instance == combat_instance and not member.hidden:
				map_events.append(_player_joined_event(member))
		map_events.append({"type": Protocol.EVT_FIGHT_OVER, "carte": combat_map, "groupe": group_id})
	events.append_array(map_events)


## Apprivoisement réussi (élevage, GDD § 10.3) : le licol devient une monture sauvage (champ « monture » de l'entrée
## d'inventaire : espèce, robe, sexe, docilité), et l'éleveur gagne de la réputation. Renvoie l'EVT_JOB.
func _receive_mount(p: PlayerState, tamed: Dictionary, combat: Combat) -> Dictionary:
	p.character.inventory.remove(Combat.TAME_ITEM)
	p.character.inventory.add(data.items[WILD_MOUNT], 1, {}, true, {}, tamed["monture"])
	var target := combat.get_fighter(tamed["cible"])
	return _job_event(p, Combat.TAME_JOB, TAME_REPUTATION, target.tier if target != null else 1)


## Après une défaite, le joueur se réveille à côté de la Pierre de Passage de son point de
## résurrection, en changeant de carte s'il le faut ; sans point de résurrection (ou si sa carte est
## introuvable), au départ de la carte du combat. Une carte à `reveil` (étages de la Tour céleste)
## renvoie à la Pierre de cette carte-là. Renvoie où : { passage, nom, carte }.
func _wake_up(p: PlayerState, events: Array[Dictionary]) -> Dictionary:
	var hall := _load_map(p.map.dungeon) if not p.map.dungeon.is_empty() else null
	if hall != null:  # Donjon : réveil au vestibule, l'instance reste ouverte.
		_set_map(p, hall, hall.spawn, events)
		return {"passage": "", "nom": hall.display_name, "carte": hall.id}
	var passage: Dictionary = data.passages.get(p.character.respawn_passage, {}) if data != null else {}
	if not p.map.revive_map.is_empty() and data != null:
		for other: Dictionary in data.passages.values():
			passage = other if other["carte"] == p.map.revive_map else passage
	var target: GameMap = _load_map(passage["carte"]) if not passage.is_empty() else null
	if target == null or target.travel_stone() == Vector2i(-1, -1):
		p.cell = p.map.spawn
		return {"passage": "", "nom": p.map.display_name, "carte": p.map.id}
	_set_map(p, target, target.beside(target.travel_stone()), events)
	return {"passage": passage["id"], "nom": passage["nom"], "carte": p.map.id}


## Progression d'un joueur à la fin d'un combat (`gains` : voir `Progression.gains`) : réputation de
## la classe active et caractéristiques pratiquées. `ended` : son EVT_COMBAT_ENDED (`reputation`,
## `paliers` atteints, `caracteristiques` : points entiers gagnés, `difficulte`).
func _reward(p: PlayerState, ended: Dictionary, gains: Dictionary, factor: float, events: Array[Dictionary]) -> void:
	ended["difficulte"] = snappedf(factor, 0.01)
	ended["reputation"] = int(gains["reputation"])
	var raised := {}
	var practiced: Dictionary = gains["caracteristiques"]
	for stat_name: String in practiced:
		var points := p.character.practice_stat(stat_name, float(practiced[stat_name]))
		if points > 0:
			raised[stat_name] = points
	ended["caracteristiques"] = raised
	if int(gains["reputation"]) > 0:
		ended["paliers"] = reputation_events(p.character, int(gains["reputation"]), events, data)
	if int(gains["reputation"]) > 0 or not raised.is_empty():
		events.append(_character_event(p))


## Ajoute de la réputation à la classe active (+ Héros autoproclamé, passif de race) et décrit le gain (EVT_REPUTATION,
## puis un EVT_REPUTATION_TIER par palier atteint) ; renvoie les paliers atteints.
static func reputation_events(character: Character, gain: int, events: Array[Dictionary], data: GameData = null) -> Array[int]:
	gain = gain * (100 + (data.passive_value(character, "reputation_classe") if data != null else 0)) / 100
	var reached := character.add_reputation(gain)
	events.append({"type": Protocol.EVT_REPUTATION, "gain": gain, "reputation": character.reputation(),
		"palier": character.tier(), "voie": character.voie_id})
	for index in reached:
		events.append({"type": Protocol.EVT_REPUTATION_TIER, "palier": index, "nom": Character.tier_name(index),
			"points": character.mastery_points()})
	return reached


## Butin de victoire du joueur (`drops`, tiré par `Loot.roll`) et ses brumes (`coins`, +X % avec le
## passif de race « ecus »). Rien ne se perd : si le sac est plein, le butin y entre en surplus
## (`surcharge` dans l'événement) et les combats sont refusés tant qu'on n'a pas fait de la place.
func _loot(p: PlayerState, ended: Dictionary, drops: Array, coins: int, rng: RandomNumberGenerator, events: Array[Dictionary]) -> void:
	coins = roundi(coins * (100 + data.passive_value(p.character, "ecus")) / 100.0)
	var found: Array[Dictionary] = []
	for drop: Dictionary in drops:
		var template: Dictionary = data.items[drop["objet"]]
		var quantity: int = drop["quantite"]
		for _unit in (quantity if Item.is_equipment(template) else 1):
			p.character.inventory.add(template, 1 if Item.is_equipment(template) else quantity, Item.roll_bonuses(template, rng), true)
			found.append({"objet": template["id"], "nom": template["nom"], "rarete": template["rarete"],
				"quantite": 1 if Item.is_equipment(template) else quantity})
	p.character.inventory.ecus += coins
	ended["butin"] = _merged_loot(found)
	ended["surcharge"] = p.character.inventory.is_overloaded()
	ended["ecus"] = coins
	events.append(_inventory_event(p))


func _equip(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var uid: Variant = command.get("objet")
	var wanted_slot: Variant = command.get("emplacement", "")
	if not _is_player_command(p, command) or typeof(uid) != TYPE_STRING or typeof(wanted_slot) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var inventory := p.character.inventory
	if not inventory.entries.has(uid) or not data.items.has(inventory.entries[uid]["objet"]):
		return _refused(command, Protocol.REASON_UNKNOWN_ITEM)
	var template: Dictionary = data.items[inventory.entries[uid]["objet"]]
	if not Item.is_equipment(template):
		return _refused(command, Protocol.REASON_NOT_EQUIPPABLE)
	var slots: Array = Item.SLOTS_BY_TYPE[template["type"]]
	# Deux exemplaires d'un objet de panoplie (deux anneaux de panoplie…) ne se portent pas ensemble :
	# le double-clic remplace celui qui est porté. Les autres (anneaux forgés, même identiques) se cumulent.
	var twin := ""
	if data.item_sets.has(template["id"]):
		for candidate: String in slots:
			var worn := inventory.equipped_entry(candidate)
			if not worn.is_empty() and worn["uid"] != uid and worn["objet"] == template["id"]:
				twin = candidate
	var slot: String = wanted_slot
	if slot.is_empty():
		var free := slots.filter(func(candidate: String) -> bool: return not inventory.equipped.has(candidate))
		slot = twin if twin else (free[0] if free else slots[0])
	if slot not in slots:
		return _refused(command, Protocol.REASON_NOT_EQUIPPABLE)
	# Aucune condition pour équiper un objet (GDD § 4.5) : ni niveau, ni caractéristique.
	if twin and twin != slot:
		return _refused(command, Protocol.REASON_ALREADY_WORN)
	inventory.equip(uid, slot)
	return _inventory_events(p)


func _unequip(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var slot: Variant = command.get("emplacement")
	if not _is_player_command(p, command) or typeof(slot) != TYPE_STRING or slot not in Inventory.SLOTS:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if not p.character.inventory.equipped.has(slot):
		return _refused(command, Protocol.REASON_EMPTY_SLOT)
	p.character.inventory.unequip(slot)
	return _inventory_events(p)


func _drop(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var uid: Variant = command.get("objet")
	var quantity: Variant = command.get("quantite", 1)
	if not _is_player_command(p, command) or typeof(uid) != TYPE_STRING or typeof(quantity) != TYPE_INT:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if _is_quest_item(p, uid):
		return _refused(command, Protocol.REASON_QUEST_ITEM)
	if not p.character.inventory.remove(uid, quantity):
		return _refused(command, Protocol.REASON_UNKNOWN_ITEM)
	return _inventory_events(p)


# --- Marchands ----------------------------------------------------------------------------------

## Prix d'achat d'un objet pour ce personnage (Syndiqué, passif de race : % en moins).
func buy_price(character: Character, template: Dictionary) -> int:
	return maxi(1, Item.buy_price(template) * (100 - data.passive_value(character, "prix_marchands")) / 100)


## Tous les objets du jeu en vente (voir `Item.is_sold`), avec leur prix d'achat pour ce personnage ;
## à la vitrine de la bêta (`showcase`), les objets des panoplies élémentaires, gratuits.
func _shop_articles(character: Character, showcase := false) -> Array:
	var articles: Array = []
	for template: Dictionary in data.items.values():
		if Item.is_sold(template) and (not showcase or _in_showcase(template["id"])):
			articles.append({"objet": template["id"], "nom": template["nom"], "type": template["type"], "rarete": template["rarete"],
				"niveau": int(template.get("niveau", 1)), "description": template.get("description", ""),
				"bonus": template.get("bonus", {}).duplicate(true), "prix": 0 if showcase else buy_price(character, template)})
	articles.sort_custom(_article_order)
	return articles


## Vrai si la vitrine de la bêta offre cet objet : une pièce d'une panoplie à orientation élémentaire.
func _in_showcase(item_id: String) -> bool:
	return data.item_sets.has(item_id) and data.sets[data.item_sets[item_id]].get("orientation") in Spell.ELEMENTS


## Tri de la boutique : équipements puis ressources, par rareté, niveau et nom.
static func _article_order(a: Dictionary, b: Dictionary) -> bool:
	var resource_a: bool = a["type"] == Item.TYPE_RESOURCE
	var resource_b: bool = b["type"] == Item.TYPE_RESOURCE
	if resource_a != resource_b:
		return resource_b
	var rarity_a := Item.RARITIES.find(a["rarete"])
	var rarity_b := Item.RARITIES.find(b["rarete"])
	if rarity_a != rarity_b:
		return rarity_a < rarity_b
	if a["niveau"] != b["niveau"]:
		return int(a["niveau"]) < int(b["niveau"])
	return str(a["nom"]) < str(b["nom"])


## Raison de refuser un achat ou une vente auprès du PNJ `pnj` de la commande ("" si tout va bien) : il
## doit être sur la carte et marchand, et le joueur doit se tenir à côté de lui.
func _service_refusal(p: PlayerState, command: Dictionary, showcase := false) -> String:
	var npc_id: Variant = command.get("pnj")
	if typeof(npc_id) != TYPE_STRING:
		return Protocol.REASON_INVALID_COMMAND
	if data == null:
		return Protocol.REASON_WRONG_PHASE
	var npc := p.map.get_npc(npc_id)
	if npc.is_empty() or not npc.get("marchand", false) and not (showcase and npc.get("vitrine", false)):
		return Protocol.REASON_UNKNOWN_ENTITY
	if not GameMap.is_adjacent(p.cell, npc["case"]):
		return Protocol.REASON_TOO_FAR
	return ""


func _trade_quantity(command: Dictionary) -> int:
	var quantity: Variant = command.get("quantite", 1)
	if typeof(quantity) != TYPE_INT or quantity < 1 or quantity > MAX_TRADE_QUANTITY:
		return 0
	return quantity


func _buy(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var item_id: Variant = command.get("objet")
	var quantity := _trade_quantity(command)
	if not _is_player_command(p, command) or typeof(item_id) != TYPE_STRING or quantity == 0:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var reason := _service_refusal(p, command, true)
	if not reason.is_empty():
		return _refused(command, reason)
	var showcase: bool = p.map.get_npc(command["pnj"]).get("vitrine", false)
	if not data.items.has(item_id) or not Item.is_sold(data.items[item_id]) or showcase and not _in_showcase(item_id):
		return _refused(command, Protocol.REASON_UNKNOWN_ITEM)
	var template: Dictionary = data.items[item_id]
	var inventory := p.character.inventory
	var price := 0 if showcase else buy_price(p.character, template) * quantity
	if price > inventory.ecus:
		return _refused(command, Protocol.REASON_NOT_ENOUGH_ECUS)
	# Chaque équipement prend une place ; une ressource s'ajoute à sa pile si on en a déjà.
	var equipment := Item.is_equipment(template)
	if not inventory.has_room_for(template, quantity):
		return _refused(command, Protocol.REASON_INVENTORY_FULL)
	inventory.ecus -= price
	if equipment:
		for _unit in quantity:
			inventory.add(template, 1, Item.roll_bonuses(template, rng))
	else:
		inventory.add(template, quantity)
	return _trade_events(p, "achat", template, quantity, price)


func _sell(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var uid: Variant = command.get("objet")
	var quantity := _trade_quantity(command)
	if not _is_player_command(p, command) or typeof(uid) != TYPE_STRING or quantity == 0:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var reason := _service_refusal(p, command)
	if not reason.is_empty():
		return _refused(command, reason)
	var inventory := p.character.inventory
	if not inventory.entries.has(uid) or not data.items.has(inventory.entries[uid]["objet"]):
		return _refused(command, Protocol.REASON_UNKNOWN_ITEM)
	if not inventory.slot_of(uid).is_empty():
		return _refused(command, Protocol.REASON_ITEM_WORN)
	if _is_quest_item(p, uid):
		return _refused(command, Protocol.REASON_QUEST_ITEM)
	if quantity > int(inventory.entries[uid]["quantite"]):
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var template: Dictionary = Item.entry_template(inventory.entries[uid], data.items)
	var price := Item.sell_price(template) * quantity
	inventory.remove(uid, quantity)
	inventory.ecus += price
	return _trade_events(p, "vente", template, quantity, price)


func _trade_events(p: PlayerState, operation: String, template: Dictionary, quantity: int, price: int) -> Array[Dictionary]:
	var events: Array[Dictionary] = [{
		"type": Protocol.EVT_TRADE,
		"operation": operation,
		"objet": template["id"],
		"nom": template["nom"],
		"quantite": quantity,
		"prix": price,
		"ecus": p.character.inventory.ecus,
	}]
	events.append_array(_inventory_events(p))
	return events


# --- Métiers : récolte et artisanat ------------------------------------------------------------

## Fait avancer le temps : les PV se régénèrent hors combat, les ressources récoltées repoussent
## et les groupes de monstres vaincus réapparaissent. Renvoie un événement par ressource
## (EVT_RESOURCE_RESPAWNED) ou groupe (EVT_GROUP_RESPAWNED) revenu sur une carte où il y a des
## joueurs, et par PV régénéré (EVT_REGEN, pour le joueur concerné).
func update(delta: float) -> Array[Dictionary]:
	clock += delta
	var events: Array[Dictionary] = []
	for p: PlayerState in players.values():
		_regenerate(p, delta, events)
		if not p.harvesting.is_empty() and p.in_combat():
			p.harvesting = {}  # Attaqué par un groupe qui se promène.
		elif not p.harvesting.is_empty() and p.harvesting["fin"] <= clock:
			_finish_harvest(p, events)
	_respawn_groups(events)
	for owner: String in _dungeon_closing.keys().filter(func(owner: String) -> bool: return _dungeon_closing[owner] <= clock):
		_dungeon_closing.erase(owner)
		_close_dungeon(owner)
	_update_elites(events)
	_wander_groups(events)
	_advance_combats(delta, events)
	for map_id: String in instances:
		var instance: MapInstance = instances[map_id]
		for cell: Vector2i in instance.depleted.keys():
			if instance.depleted[cell] <= clock:
				instance.depleted.erase(cell)
				if instance.has_players():
					events.append({"type": Protocol.EVT_RESOURCE_RESPAWNED, "carte": map_id, "case": cell})
	_sync_heroes()
	for event in events:
		Protocol.check_round_trip(event)
	return events


## Les groupes des cartes où il y a des joueurs se promènent de temps en temps, sans trop
## s'éloigner de leur case d'origine ; pas pendant le combat d'un joueur de la carte.
func _wander_groups(events: Array[Dictionary]) -> void:
	for map_id: String in instances:
		var instance: MapInstance = instances[map_id]
		if not instance.has_players() or _anyone_fighting(instance):
			continue
		for group_id: String in instance.groups:
			if not instance.wander_times.has(group_id):
				instance.wander_times[group_id] = clock + rng.randf_range(GROUP_WANDER_DELAY[0], GROUP_WANDER_DELAY[1])
				continue
			if instance.wander_times[group_id] > clock:
				continue
			instance.wander_times[group_id] = clock + rng.randf_range(GROUP_WANDER_DELAY[0], GROUP_WANDER_DELAY[1])
			var path := _wander_path(instance, instance.groups[group_id])
			if path.is_empty():
				continue
			instance.groups[group_id]["case"] = path[-1]
			instance.positions[group_id] = path[-1]
			events.append({"type": Protocol.EVT_GROUP_MOVED, "carte": map_id, "groupe": group_id, "chemin": path, "case": path[-1]})


## Temps limité des combats en ligne (`turn_seconds`) : placement et tours de joueur.
func _advance_combats(delta: float, events: Array[Dictionary]) -> void:
	if turn_seconds <= 0.0:
		return
	var seen := {}
	for p: PlayerState in players.values():
		if p.combat == null or seen.has(p.combat):
			continue
		seen[p.combat] = true
		var produced := p.combat.advance(delta)
		if produced.is_empty():
			continue
		_tag_combat(produced, _team_of(p.combat))
		if p.combat.state == Combat.State.FINISHED:
			_end_combat(p, produced)
		events.append_array(produced)


func _anyone_fighting(instance: MapInstance) -> bool:
	for player_id: String in instance.player_ids():
		if players[player_id].in_combat():
			return true
	return false


## Petit trajet au hasard pour un groupe (sans sa case de départ), vide s'il reste sur place :
## des pas droits, sur des cases libres (ni joueur, ni autre groupe, ni porte, ni bord de sortie,
## ni derrière un bâtiment),
## à GROUP_WANDER_RANGE cases au plus de son origine.
func _wander_path(instance: MapInstance, group: Dictionary) -> Array[Vector2i]:
	var source := instance.map
	var start: Vector2i = group["case"]
	var home: Vector2i = group.get("foyer", start)
	var taken := instance.taken_cells()
	var parents := {start: start}
	var frontier: Array[Vector2i] = [start]
	var choices: Array[Vector2i] = []
	for _step in GROUP_WANDER_STEPS:
		var next_frontier: Array[Vector2i] = []
		for cell in frontier:
			for neighbor in IsoGrid.neighbors_4(cell):
				if parents.has(neighbor) or taken.has(neighbor) or not source.is_walkable(neighbor) or source.doors.has(neighbor) \
						or source.is_behind_building(neighbor) \
						or not source.exit_directions(neighbor).is_empty() \
						or maxi(absi(neighbor.x - home.x), absi(neighbor.y - home.y)) > GROUP_WANDER_RANGE:
					continue
				parents[neighbor] = cell
				next_frontier.append(neighbor)
				choices.append(neighbor)
		frontier = next_frontier
	var path: Array[Vector2i] = []
	if choices.is_empty():
		return path
	var cell: Vector2i = choices[rng.randi_range(0, choices.size() - 1)]
	while cell != start:
		path.push_front(cell)
		cell = parents[cell]
	return path


## Rang d'ancienneté de l'élite d'un groupe (0 sans élite) : un par ELITE_RANK_SECONDS en vie.
func elite_rank(group: Dictionary) -> int:
	if not group.has("elite"):
		return 0
	return rank_for_age(clock - float(group["apparition"]))


## Rang d'une élite en vie depuis `age` secondes (règle partagée avec `ClientState`).
static func rank_for_age(age: float) -> int:
	return clampi(floori(age / ELITE_RANK_SECONDS), 0, ELITE_MAX_RANK)


## Où est l'élite de cette espèce : { carte, groupe }, ou {} si elle n'est pas en vie.
func elite_location(elite_id: String) -> Dictionary:
	return _elites.get(elite_id, {})


## Ids des monstres élites du jeu.
func elite_ids() -> Array[String]:
	var ids: Array[String] = []
	if data != null:
		for monster_id: String in data.monsters:
			if data.monsters[monster_id].get("elite", false):
				ids.append(monster_id)
	return ids


## Chaque élite absente tente d'apparaître toutes les 5 à 6 minutes de jeu.
func _update_elites(events: Array[Dictionary]) -> void:
	for elite_id in elite_ids():
		if _elites.has(elite_id):
			continue
		if not _elite_attempts.has(elite_id):
			_elite_attempts[elite_id] = clock + rng.randf_range(ELITE_SPAWN_DELAY[0], ELITE_SPAWN_DELAY[1])
		elif _elite_attempts[elite_id] <= clock:
			_elite_attempts[elite_id] = clock + rng.randf_range(ELITE_SPAWN_DELAY[0], ELITE_SPAWN_DELAY[1])
			if spawn_elite(elite_id, events):
				_elite_attempts.erase(elite_id)


## Fait apparaître l'élite sur une carte (au hasard) où vit sa famille : dans un nouveau groupe s'il
## y a moins de ELITE_MAX_GROUPS groupes, sinon à la place d'un monstre d'un groupe (de sa famille
## de préférence). Faux si c'est impossible pour l'instant (aucune carte, aucune place).
func spawn_elite(elite_id: String, events: Array[Dictionary] = []) -> bool:
	if data == null or not data.monsters.has(elite_id) or _elites.has(elite_id):
		return false
	var family: String = data.monsters[elite_id].get("famille", "")
	var candidates: Array[String] = []
	var ids := map_ids.duplicate()
	if ids.is_empty():
		for p: PlayerState in players.values():
			if p.map.id not in ids:
				ids.append(p.map.id)  # Liste des cartes inconnue : au moins celles des joueurs.
	for map_id in ids:
		var candidate := _load_map(map_id)
		if candidate == null or not candidate.dungeon.is_empty():  # Pas d'élite en donjon.
			continue
		for group in candidate.groups:
			if family in GameMap.possible_monsters(group):
				candidates.append(map_id)
				break
	if candidates.is_empty():
		return false
	var target_id: String = candidates[rng.randi_range(0, candidates.size() - 1)]
	var target := _load_map(target_id)
	var instance := _instance(target_id)
	var here := instance.has_players()
	var states := instance.groups
	var group := {}
	if states.size() < ELITE_MAX_GROUPS:
		var cell := _free_cell(instance)
		if cell == GameMap.NO_CELL:
			return false
		var monsters: Array = [elite_id]
		if rng.randf() < 0.5:
			monsters.append(family)  # Parfois avec un monstre de sa famille.
		group = {"id": ELITE_GROUP_PREFIX + elite_id, "case": cell, "foyer": cell, "monstres": monsters,
			"reapparition": GameMap.DEFAULT_RESPAWN.duplicate()}
		states[group["id"]] = group
		instance.positions[group["id"]] = cell
	else:
		var choices: Array = []
		var family_choices: Array = []
		for candidate: Dictionary in states.values():
			if candidate.has("elite") or instance.fighting.has(candidate["id"]):
				continue
			choices.append(candidate)
			if family in candidate["monstres"]:
				family_choices.append(candidate)
		if not family_choices.is_empty():
			choices = family_choices
		if choices.is_empty():
			return false
		group = choices[rng.randi_range(0, choices.size() - 1)]
		var slot: int = group["monstres"].find(family)
		group["monstres"][maxi(0, slot)] = elite_id
	group["elite"] = elite_id
	group["apparition"] = clock
	_elites[elite_id] = {"carte": target_id, "groupe": group["id"]}
	if here:
		events.append({"type": Protocol.EVT_GROUP_RESPAWNED, "carte": target_id, "groupe": group.duplicate(true)})
	return true


## Groupes d'une carte qui peuvent y paraître : tous, sauf les `apres_boss` d'un boss pas encore vaincu.
func available_groups(source: GameMap) -> Array[Dictionary]:
	var available: Array[Dictionary] = []
	for group in source.groups:
		if not group.has("apres_boss") or defeated_bosses.has(group["apres_boss"]):
			available.append(group)
	return available


## Un boss vaincu pour la première fois débloque ses groupes `apres_boss` : ils paraissent tout de
## suite sur les cartes déjà visitées (les autres les auront à la première visite).
func _boss_defeated(boss_id: String) -> void:
	if defeated_bosses.has(boss_id):
		return
	defeated_bosses[boss_id] = true
	for map_id: String in instances:
		var instance: MapInstance = instances[map_id]
		for group in instance.map.groups:
			if group.get("apres_boss", "") == boss_id and not instance.groups.has(group["id"]):
				instance.respawns[group["id"]] = clock


## L'élite a été vaincue : elle pourra réapparaître (5 à 6 minutes plus tard, au plus tôt).
func _elite_defeated(elite_id: String) -> void:
	_elites.erase(elite_id)
	_elite_attempts[elite_id] = clock + rng.randf_range(ELITE_SPAWN_DELAY[0], ELITE_SPAWN_DELAY[1])


## Groupes présents sur une carte (créés comme à une première visite si on n'y est jamais allé).
func _groups_of(map_id: String) -> Dictionary:
	var instance := _instance(map_id)
	return instance.groups if instance != null else {}


## Case libre au hasard pour un nouveau groupe : praticable, ni occupée, ni porte, ni bord de
## sortie, ni derrière un bâtiment. GameMap.NO_CELL s'il n'y en a pas.
func _free_cell(instance: MapInstance) -> Vector2i:
	var target := instance.map
	var taken := instance.taken_cells()
	var cells: Array[Vector2i] = []
	for cell: Vector2i in target.cells():
		if target.is_walkable(cell) and not taken.has(cell) and not target.doors.has(cell) and cell != target.spawn \
				and target.exit_directions(cell).is_empty() and not target.is_behind_building(cell):
			cells.append(cell)
	if cells.is_empty():
		return GameMap.NO_CELL
	return cells[rng.randi_range(0, cells.size() - 1)]


## Un PV toutes les REGEN_SECONDS secondes hors combat, SIT_REGEN_FACTOR fois plus vite assis.
func _regenerate(p: PlayerState, delta: float, events: Array[Dictionary]) -> void:
	if p.in_combat() or p.character.hp_lost <= 0:
		p.regen_time = 0.0
		return
	p.regen_time += delta * (SIT_REGEN_FACTOR if p.sitting else 1.0)
	var healed := floori(p.regen_time / REGEN_SECONDS)
	if healed > 0:
		p.regen_time -= healed * REGEN_SECONDS
		p.character.hp_lost = maxi(0, p.character.hp_lost - healed)
		events.append({"type": Protocol.EVT_REGEN, "entite": p.id, "pv": p.character.hp(data)})


func _sit(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var wanted: Variant = command.get("assis", true)
	if not _is_player_command(p, command) or typeof(wanted) != TYPE_BOOL:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if wanted == p.sitting:
		return _refused(command, Protocol.REASON_ALREADY_THERE)
	p.sitting = wanted
	var events: Array[Dictionary] = [_sat_event(p)]
	return events


## Un joueur qui marche, change de carte ou entre en combat se relève et laisse sa récolte en cours.
func _stand_up_if_leaving(p: PlayerState, events: Array[Dictionary]) -> void:
	for event in events:
		if event["type"] in [Protocol.EVT_MOVED, Protocol.EVT_MAP_CHANGED, Protocol.EVT_COMBAT_STARTED]:
			p.harvesting = {}
			if p.sitting:
				p.sitting = false
				events.push_front(_sat_event(p))
			return


func _sat_event(p: PlayerState) -> Dictionary:
	return {"type": Protocol.EVT_SAT, "carte": p.map.id, "entite": p.id, "assis": p.sitting}


func _schedule_respawn(map_id: String, group: Dictionary) -> void:
	var delay: Array = group.get("reapparition", GameMap.DEFAULT_RESPAWN)
	_instance(map_id).respawns[group["id"]] = clock + rng.randf_range(float(delay[0]), float(delay[1]))


## Remet en place les groupes dont l'heure est venue (sur toutes les cartes visitées).
func _respawn_groups(events: Array[Dictionary]) -> void:
	for map_id: String in instances:
		var instance: MapInstance = instances[map_id]
		var waiting := instance.respawns
		for group_id: String in waiting.keys():
			if waiting[group_id] > clock:
				continue
			var original: Dictionary = {}
			for group in instance.map.groups:
				if group["id"] == group_id:
					original = group
			var here := instance.has_players()
			var taken := instance.positions.keys().filter(func(id: String) -> bool:  # Sans les combattants ni les groupes détachés.
				return not instance.groups.get(id, {}).get("detache", false) and (player(id) == null or player(id).combat == null)) \
				.map(func(id: String) -> Vector2i: return instance.positions[id])
			if here and not original.is_empty() and original["case"] in taken:
				waiting[group_id] = clock + RESPAWN_RETRY  # Un joueur (ou un groupe) est dessus : un peu plus tard.
				continue
			waiting.erase(group_id)
			if original.is_empty():
				continue
			var composed := GameMap.compose_group(original, rng)
			instance.groups[group_id] = composed
			instance.positions[group_id] = original["case"]
			instance.wander_times.erase(group_id)
			if here:
				events.append({"type": Protocol.EVT_GROUP_RESPAWNED, "carte": map_id, "groupe": composed.duplicate(true)})
			for boss_id: String in composed["monstres"].filter(func(id: String) -> bool: return data.monsters.get(id, {}).get("boss", false)):
				_radio_notice(map_id, "%s est de retour : %s." % [data.monsters[boss_id]["nom"], instance.map.display_name], events)


## Radio-mycélium : un message aux joueurs de la même zone (préfixe de l'id de carte) qui ont le passif.
func _radio_notice(map_id: String, text: String, events: Array[Dictionary]) -> void:
	var zone := _map_coordinates(map_id).slice(0, 1)
	for p: PlayerState in players.values():
		if not zone.is_empty() and _map_coordinates(p.map.id).slice(0, 1) == zone and data.passive_value(p.character, "radio_mycelium") > 0:
			events.append({"type": Protocol.EVT_CHAT, "canal": Chat.LOCAL, "de": "", "auteur": "Radio-mycélium", "texte": text, Protocol.FIELD_FOR: p.id})


## Ressource de la carte du joueur sur cette case (voir `GameData.nodes`), ou {}.
func resource_node(cell: Vector2i) -> Dictionary:
	return _resource_node(_solo().instance, cell)


## Instance de métier (GDD § 10.3) : débloquer une ressource (points de maîtrise du métier) ou en poser une sur un
## emplacement (de la carte de l'instance, dans la limite du palier de réputation), où elle commence à pousser.
func _plot_command(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var job: Variant = command.get("metier")
	var marker: Variant = command.get("marqueur")
	var node: Dictionary = data.nodes.get(marker, {}) if data != null and typeof(marker) == TYPE_STRING else {}
	if not Plots.MAPS.has(job) or typeof(marker) != TYPE_STRING or node.get("metier", job) != job or (marker != "" and node.is_empty()):
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var level := Plots.level(p.character.job_reputation(job))
	if level.is_empty():
		return _refused(command, Protocol.REASON_REPUTATION_TOO_LOW)
	var state := p.character.plot_state(job)
	var events: Array[Dictionary] = []
	if command["type"] == Protocol.CMD_UNLOCK_PLOT:
		var cost := Plots.unlock_cost(int(node.get("niveau", 1)))
		if marker.is_empty() or marker in state["debloquees"]:
			return _refused(command, Protocol.REASON_INVALID_COMMAND)
		if p.character.job_points(job) < cost:
			return _refused(command, Protocol.REASON_NOT_ENOUGH_POINTS)
		p.character.jobs[job]["points"] -= cost
		state["debloquees"].append(marker)
	else:
		var cell: Variant = command.get("case")
		if command.get("fumier", false):
			return _manure(p, command, job, cell, state)
		var plot_map := _load_map(Plots.MAPS[job])
		if plot_map == null or typeof(cell) != TYPE_VECTOR2I or not plot_map.plot_cells.has(cell) or (marker != "" and marker not in state["debloquees"]):
			return _refused(command, Protocol.REASON_INVALID_COMMAND)
		if marker != "" and not state["parcelles"].has(Plots.key(cell)) and state["parcelles"].size() >= int(level[1]):
			return _refused(command, Protocol.REASON_NO_FREE_PLOT)
		state["parcelles"].erase(Plots.key(cell))
		if marker != "":
			state["parcelles"][Plots.key(cell)] = [marker, wall_clock.call() + _grow_delay(p, node)]
		if p.map.job == job:  # Dans l'instance : la carte change sous ses yeux.
			p.map.apply_plots(Plots.markers(state))
			p.instance.depleted.erase(cell)
			if marker != "":
				p.instance.depleted[cell] = clock + _grow_delay(p, node)
			events.append({"type": Protocol.EVT_PLOTS, "parcelles": plots_view(p), "epuisees": p.instance.depleted.keys()})
	events.append(_character_event(p))
	return events


## Fumier sur une ressource posée qui pousse encore : la pousse restante est divisée par 2.
func _manure(p: PlayerState, command: Dictionary, job: String, cell: Variant, state: Dictionary) -> Array[Dictionary]:
	var plot: Array = state["parcelles"].get(Plots.key(cell), []) if typeof(cell) == TYPE_VECTOR2I else []
	var left: float = float(plot[1]) - wall_clock.call() if not plot.is_empty() else 0.0
	if left <= 0.0 or not p.character.inventory.remove(Paddock.MANURE):
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	plot[1] = wall_clock.call() + left / 2.0
	var events: Array[Dictionary] = []
	if p.map.job == job and p.instance.depleted.has(cell):
		p.instance.depleted[cell] = clock + left / 2.0
		events.append({"type": Protocol.EVT_PLOTS, "parcelles": plots_view(p), "epuisees": p.instance.depleted.keys()})
	events.append_array(_inventory_events(p))
	return events


## Enclos de l'éleveur (`Paddock`), à côté de son PNJ : y déposer une monture sauvage ou un objet d'élevage, en sortir
## une monture (dressée si son temps est passé : fumier et réputation d'éleveur en plus ; sinon rendue sauvage).
func _paddock(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var npc := p.map.get_npc(str(command.get("pnj", "")))
	if not _is_player_command(p, command) or data == null:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if npc.is_empty() or not npc.get("enclos", false):
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	if not GameMap.is_adjacent(p.cell, npc["case"]):
		return _refused(command, Protocol.REASON_TOO_FAR)
	var state := p.character.paddock_state()
	var inventory := p.character.inventory
	var events: Array[Dictionary] = []
	var entry: Dictionary = inventory.entries.get(command.get("objet"), {})
	var place: Variant = command.get("place")
	if command.get("action") == "deposer" and entry.get("objet") == WILD_MOUNT:
		if state["montures"].size() >= Paddock.places(p.character.job_reputation(Paddock.JOB)):
			return _refused(command, Protocol.REASON_PADDOCK_FULL)
		var bonus: float = Paddock.TOOL_BONUS * state["objets"].size() + Profession.skill_value(Paddock.JOB, "dressage", p.character.job_rank(Paddock.JOB, "dressage"))
		state["montures"].append({"monture": entry["monture"], "pret": wall_clock.call() + Paddock.train_time(int(entry["monture"]["docilite"]), bonus)})
		inventory.remove(entry["uid"])
	elif command.get("action") == "deposer" and entry.get("objet") in Paddock.TOOLS and entry["objet"] not in state["objets"]:
		state["objets"].append(entry["objet"])
		inventory.remove(entry["uid"])
	elif command.get("action") == "nourrir" and entry.get("objet") == Paddock.TAMED_MOUNT and "mangeoire" in state["objets"]:
		entry["monture"]["energie"] = Mount.ENERGY_MAX  # Monture dressée : énergie au plein, à la mangeoire posée.
		Mount.refresh(entry)
	elif command.get("action") == "sortir" and typeof(place) == TYPE_INT and place >= 0 and place < state["montures"].size():
		if inventory.is_full():
			return _refused(command, Protocol.REASON_INVENTORY_FULL)
		var mount: Dictionary = state["montures"].pop_at(place)
		var trained: bool = wall_clock.call() >= float(mount["pret"])
		inventory.add(data.items[Paddock.TAMED_MOUNT if trained else WILD_MOUNT], 1, {}, false, {},
			mount["monture"].merged({"nature": "", "points": 0, "energie": Mount.ENERGY_MAX}) if trained else mount["monture"])
		if trained:
			inventory.add(data.items[Paddock.MANURE], Paddock.MANURE_PER_MOUNT, {}, true)
			events.append(_job_event(p, Paddock.JOB, Paddock.REPUTATION, 1))
	else:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	events.append(_paddock_event(p, npc["id"]))
	events.append_array(_inventory_events(p))
	return events


## Nature d'une monture dressée, choisie une fois pour toutes au palier 0 (GDD § 10.3).
func _mount_nature(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var entry: Dictionary = p.character.inventory.entries.get(command.get("objet"), {})
	if not _is_player_command(p, command) or entry.get("objet") != Paddock.TAMED_MOUNT or command.get("nature") not in Mount.NATURES \
			or not str(entry["monture"].get("nature", "")).is_empty() or Mount.tier(entry["monture"]) > 0:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	entry["monture"]["nature"] = command["nature"]
	Mount.refresh(entry)
	return _inventory_events(p)


func _paddock_event(p: PlayerState, npc_id: String) -> Dictionary:
	var now: float = wall_clock.call()
	return {"type": Protocol.EVT_PADDOCK, "pnj": npc_id, "places": Paddock.places(p.character.job_reputation(Paddock.JOB)),
		"objets": p.character.paddock_state()["objets"].duplicate(), "montures": p.character.paddock_state()["montures"].map(
			func(mount: Dictionary) -> Dictionary: return {"monture": mount["monture"].duplicate(), "reste": maxf(0.0, float(mount["pret"]) - now)})}


## Ressources posées dans l'instance de métier où se trouve le joueur : [{ case, marqueur }] (vide ailleurs).
func plots_view(p: PlayerState) -> Array:
	return p.map.plot_cells.keys().filter(func(cell: Vector2i) -> bool: return p.map.resource_nodes.has(cell)) \
		.map(func(cell: Vector2i) -> Dictionary: return {"case": cell, "marqueur": p.map.resource_nodes[cell]})


## Pousse d'une ressource de l'instance de métier : selon son niveau, moins le bonus d'instance et la Main verte de l'outil.
func _grow_delay(p: PlayerState, node: Dictionary) -> float:
	var line := Plots.level(p.character.job_reputation(node["metier"]))
	return Plots.grow_time(int(node.get("niveau", 1)), (float(line[3]) if not line.is_empty() else 0.0) + p.character.tool_stat(node["metier"], "main_verte"))


## Bonus de l'instance de métier où se trouve le joueur (colonne `column` de `Plots.LEVELS`), 0 ailleurs.
func _plot_bonus(p: PlayerState, column: int) -> float:
	var line := Plots.level(p.character.job_reputation(p.map.job)) if not p.map.job.is_empty() else []
	return float(line[column]) if not line.is_empty() else 0.0


func node_marker(p: PlayerState, cell: Vector2i) -> String:
	return p.instance.map.resource_nodes.get(cell, "")


func _resource_node(instance: MapInstance, cell: Vector2i) -> Dictionary:
	if data == null or not instance.map.resource_nodes.has(cell):
		return {}
	return data.nodes.get(instance.map.resource_nodes[cell], {})


## Vrai si la ressource de cette case (carte du joueur) a été récoltée et n'a pas encore repoussé.
func is_depleted(cell: Vector2i) -> bool:
	return _solo().instance.depleted.has(cell)


## Raison de ne pas pouvoir récolter la ressource de cette case, distance mise à part ("" si on peut).
func harvest_refusal(cell: Vector2i) -> String:
	return _harvest_refusal(_solo(), cell)


func _harvest_refusal(p: PlayerState, cell: Vector2i) -> String:
	var node := _resource_node(p.instance, cell)
	var reason := harvest_refusal_for(node, p.instance.depleted.has(cell), p.character)
	for other_id in p.instance.player_ids():
		if reason.is_empty() and other_id != p.id and players[other_id].harvesting.get("case") == cell:
			reason = Protocol.REASON_HARVEST_TAKEN  # Réservée par celui qui la récolte.
	return reason


## Règle de récolte, partagée avec la copie de l'état du client (`ClientState`).
static func harvest_refusal_for(node: Dictionary, depleted: bool, p_character: Character) -> String:
	if node.is_empty():
		return Protocol.REASON_UNKNOWN_ENTITY
	if depleted:
		return Protocol.REASON_DEPLETED
	if p_character.inventory.is_full() and not p_character.inventory.entries.has(node["objet"]):
		return Protocol.REASON_INVENTORY_FULL
	return ""


func _harvest(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var cell: Variant = command.get("case")
	if not _is_player_command(p, command) or typeof(cell) != TYPE_VECTOR2I:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var reason := _harvest_refusal(p, cell)
	if not reason.is_empty():
		return _refused(command, reason)
	if not GameMap.is_adjacent(p.cell, cell):
		return _refused(command, Protocol.REASON_TOO_FAR)
	var node := _resource_node(p.instance, cell)
	p.harvesting = {"case": cell, "fin": clock + Profession.harvest_time(int(node.get("niveau", 1)),
		p.character.job_rank(node["metier"], "celerite"), p.character.tool_stat(node["metier"], "dexterite") + _plot_bonus(p, 4) + data.passive_value(p.character, "temps_recolte"))}
	var events: Array[Dictionary] = [{"type": Protocol.EVT_HARVEST_STARTED, "entite": p.id, "case": cell,
		"duree": p.harvesting["fin"] - clock}]
	return events


## Fin d'une récolte commencée (`_harvest`) : la ressource, si personne ne l'a prise entre-temps.
## Les événements du joueur lui sont adressés (FIELD_FOR) : ils viennent de `update`.
func _finish_harvest(p: PlayerState, events: Array[Dictionary]) -> void:
	var cell: Vector2i = p.harvesting["case"]
	p.harvesting = {}
	var reason := _harvest_refusal(p, cell)
	var own: Array[Dictionary] = _refused({"type": Protocol.CMD_HARVEST}, reason) if not reason.is_empty() else _harvested(p, cell)
	p.quest_book.observe(own)
	for event in own:
		if Protocol.scope_of(event) != Protocol.SCOPE_MAP:
			event[Protocol.FIELD_FOR] = p.id
	events.append_array(own)


func _harvested(p: PlayerState, cell: Vector2i) -> Array[Dictionary]:
	var node := _resource_node(p.instance, cell)
	var template: Dictionary = data.items[node["objet"]]
	var amount: Array = node.get("quantite", [1, 1])
	var job_id: String = node["metier"]
	var abundance := (Profession.skill_value(Profession.TYPE_HARVEST, "abondance", p.character.job_rank(job_id, "abondance"))
		+ p.character.tool_stat(job_id, "profusion")) / 100.0
	var quantity := rng.randi_range(int(amount[0]), int(amount[1])) + (1 if rng.randf() < abundance else 0)
	quantity = roundi(quantity * (1 + _plot_bonus(p, 2) / 100.0))
	# Parfois, une ressource rare à la place de la récolte normale : un seul exemplaire.
	var eye := Profession.skill_value(Profession.TYPE_HARVEST, "oeil", p.character.job_rank(job_id, "oeil")) / 100.0
	var rare: bool = node.has("rare") and data.items.has(node["rare"]) and rng.randf() < (rare_harvest_chance + eye + _plot_bonus(p, 5) / 100.0) * (1 + p.character.tool_stat(job_id, "flair") / 100.0)
	if rare:
		template = data.items[node["rare"]]
		quantity = 1
	p.character.inventory.add(template, quantity)
	var regrowth: Array = node["repousse"]
	var delay := rng.randf_range(float(regrowth[0]), float(regrowth[1]))
	if not p.map.job.is_empty():  # Instance de métier : pousse selon le niveau, gardée à l'horloge réelle.
		delay = _grow_delay(p, node)
		p.character.plot_state(job_id)["parcelles"][Plots.key(cell)] = [node_marker(p, cell), wall_clock.call() + delay]
	p.instance.depleted[cell] = clock + delay
	var events: Array[Dictionary] = [{
		"type": Protocol.EVT_HARVESTED,
		"carte": p.map.id,
		"entite": p.id,
		"case": cell,
		"ressource": node["nom"],
		"objet": template["id"],
		"nom": template["nom"],
		"quantite": quantity,
		"metier": node["metier"],
		"rare": rare,
	}]
	events.append(_job_event(p, job_id, int(node.get("xp", 0)) / (2 if not p.map.job.is_empty() else 1), int(node.get("niveau", 1))))
	events.append_array(_inventory_events(p))
	return events


## Forge un objet à l'enclume (`Forge`) : avec un plan du sac (`recette`), ou le type, les ressources et
## les mots du nom choisis. L'objet est signé du pseudo de l'artisan.
func _forge(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var reason := _furniture_refusal(p, command, "enclume")
	if not reason.is_empty() or data == null:
		return _refused(command, reason if data != null else Protocol.REASON_WRONG_PHASE)
	var inventory := p.character.inventory
	var plan: Dictionary = data.items.get(command.get("recette", ""), {}).get("recette", {}) if typeof(command.get("recette", "")) == TYPE_STRING else {}
	if command.has("recette") and (plan.is_empty() or inventory.quantity_of(command["recette"]) == 0):
		return _refused(command, Protocol.REASON_UNKNOWN_ITEM)
	if plan.has("objet"):  # Plan d'un objet tout fait (clé de donjon) : ses ressources contre l'objet.
		var template: Dictionary = data.items[plan["objet"]]
		var tier := int(template.get("niveau", 1))
		if plan["ressources"].keys().any(func(id: String) -> bool: return inventory.quantity_of(id) < int(plan["ressources"][id])):
			return _refused(command, Protocol.REASON_MISSING_INGREDIENTS)
		for item_id: String in plan["ressources"]:
			inventory.remove(item_id, int(plan["ressources"][item_id]))
		inventory.add(template, 1, {}, true)
		return [{"type": Protocol.EVT_CRAFTED, "objet": template["id"], "nom": template["nom"], "quantite": 1, "metier": Forge.JOB, "palier": tier,
			"jets": {}, "bonus": {}, "patron": false, "epargne": {}}, _job_event(p, Forge.JOB, Forge.REPUTATION_PER_TIER * tier, tier, true)] \
			as Array[Dictionary] + _inventory_events(p)
	var type: Variant = plan.get("type", command.get("type_objet"))
	var resources: Variant = plan.get("ressources", command.get("ressources"))
	if typeof(type) != TYPE_STRING or typeof(resources) != TYPE_DICTIONARY:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var job := Forge.job_of(type)
	var preview := Forge.preview(type, resources, data.items, p.character, false, data.forge_boosts(p.character))
	var places := {}
	for key: String in preview["lieux"]:
		places[key] = Forge.place_word(key, data)
	var item_name: String = plan.get("nom", Forge.name_of(command.get("mots"), type, preview["bonus"].keys(), places))
	if not preview["erreur"].is_empty() or item_name.is_empty():
		return _refused(command, preview["erreur"] if not preview["erreur"].is_empty() else Protocol.REASON_INVALID_COMMAND)
	var paper: bool = command.get("papier") == true
	if paper and inventory.quantity_of(Forge.PAPER) < 1:
		return _refused(command, Protocol.REASON_MISSING_INGREDIENTS)
	var freed := 1 if paper and inventory.quantity_of(Forge.PAPER) == 1 else 0
	var spared := {}  # Épargne de l'outil : chaque ressource a une chance de ne pas être consommée.
	for item_id: String in resources:
		if inventory.quantity_of(item_id) < int(resources[item_id]):
			return _refused(command, Protocol.REASON_MISSING_INGREDIENTS)
		for i in int(resources[item_id]):
			if rng.randf() * 100 < p.character.tool_stat(job, "epargne"):
				spared[item_id] = spared.get(item_id, 0) + 1
		freed += 1 if inventory.quantity_of(item_id) == int(resources[item_id]) - spared.get(item_id, 0) else 0
	if inventory.entries.size() - freed + (2 if paper else 1) > inventory.capacity:
		return _refused(command, Protocol.REASON_INVENTORY_FULL)
	for item_id: String in resources:
		inventory.remove(item_id, int(resources[item_id]) - spared.get(item_id, 0))
	var template: Dictionary = data.items[Forge.template_id(type)]
	var uid := inventory.add(template, 1, Forge.roll(preview["bonus"], rng), false,
		{"nom": item_name, "artisan": p.character.display_name, "palier": preview["palier"], "bonus": preview["bonus"],
		"mots_cles": [] if plan or Forge.TYPES[type].has("metier") else Forge.keywords(command["mots"], type, preview["bonus"].keys(), places)})
	var events: Array[Dictionary] = [{"type": Protocol.EVT_CRAFTED, "objet": template["id"], "nom": item_name, "quantite": 1, "metier": job,
		"palier": preview["palier"], "jets": inventory.entries[uid]["jets"], "bonus": preview["bonus"], "patron": paper, "epargne": spared}]
	if paper:  # Le patron note les ressources, les jets et les plages de l'objet forgé.
		inventory.remove(Forge.PAPER)
		inventory.add(data.items[Forge.PATTERN], 1, {}, false, {"nom": "Patron de " + item_name, "artisan": p.character.display_name,
			"palier": preview["palier"], "bonus": {}, "patron": {"nom": item_name, "type": type, "palier": preview["palier"],
			"ressources": resources.duplicate(), "jets": inventory.entries[uid]["jets"].duplicate(), "bonus": preview["bonus"].duplicate(true)}})
	events.append(_job_event(p, job, preview["reputation"], int(preview["palier"]), true))
	events.append_array(_inventory_events(p))
	return events


## Infusion (GDD § 10.4, `Infusion`) : `ressource` → une essence, ou `essence` appliquée à `objet` (uids).
func _infuse(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var reason := _furniture_refusal(p, command, "enclume")
	if not reason.is_empty() or data == null:
		return _refused(command, reason if data != null else Protocol.REASON_WRONG_PHASE)
	var inventory := p.character.inventory
	var events: Array[Dictionary] = []
	if command.has("essence"):
		var essence_entry: Dictionary = inventory.entries.get(command["essence"], {}) if typeof(command["essence"]) == TYPE_STRING else {}
		var target: Dictionary = inventory.entries.get(command.get("objet"), {}) if typeof(command.get("objet")) == TYPE_STRING else {}
		var essence_data: Dictionary = essence_entry.get("forge", {}).get("essence", {})
		if essence_data.is_empty() or target.is_empty() or not Item.is_equipment(data.items[target["objet"]]):
			return _refused(command, Protocol.REASON_INVALID_COMMAND)
		reason = Infusion.apply_preview(target, essence_data)["erreur"]
		if not reason.is_empty():
			return _refused(command, reason)
		inventory.remove(essence_entry["uid"])
		var chance := Infusion.chance(essence_data, p.character.tool_stat(Forge.JOB, "distillation"))
		var success := rng.randi_range(1, 100) <= chance
		if success:
			Infusion.apply(target, essence_data)
		events.append({"type": Protocol.EVT_INFUSED, "objet": target["uid"], "nom": Item.entry_template(target, data.items)["nom"],
			"essence": essence_data.duplicate(), "reussi": success, "chance": chance})
	else:
		var resource: Dictionary = data.items.get(command.get("ressource"), {}) if typeof(command.get("ressource")) == TYPE_STRING else {}
		if resource.is_empty() or typeof(command.get("caracteristique")) != TYPE_STRING:
			return _refused(command, Protocol.REASON_INVALID_COMMAND)
		var mirror := Character.tier_index(p.character.job_reputation(Forge.JOB)) >= Infusion.MIRROR_TIER
		var result := Infusion.essence(resource, command["caracteristique"], command.get("parfaite") == true, mirror, data.forge_boosts(p.character))
		if not result["erreur"].is_empty():
			return _refused(command, result["erreur"])
		if inventory.quantity_of(resource["id"]) < int(result["quantite"]):
			return _refused(command, Protocol.REASON_MISSING_INGREDIENTS)
		if inventory.is_full() and inventory.quantity_of(resource["id"]) > int(result["quantite"]):
			return _refused(command, Protocol.REASON_INVENTORY_FULL)
		inventory.remove(resource["id"], int(result["quantite"]))
		var item_name := Infusion.essence_name(result["essence"])
		inventory.add(data.items[Infusion.TEMPLATE], 1, {}, false, {"nom": item_name, "artisan": p.character.display_name,
			"palier": int(resource.get("niveau", 1)), "bonus": {}, "essence": result["essence"]})
		events.append({"type": Protocol.EVT_INFUSED, "essence": result["essence"], "nom": item_name})
	events.append_array(_inventory_events(p))
	return events


# --- Maison : coffre et lit ----------------------------------------------------------------------

## Raison de refuser d'utiliser le meuble de la case `case` ("" si on peut) : ce doit être un meuble
## du type voulu (tous si `kind` est vide) et le joueur doit se tenir à côté.
func _furniture_refusal(p: PlayerState, command: Dictionary, kind := "") -> String:
	var cell: Variant = command.get("case")
	if not _is_player_command(p, command) or typeof(cell) != TYPE_VECTOR2I:
		return Protocol.REASON_INVALID_COMMAND
	var found: String = p.map.obstacles.get(cell, "")
	if found not in GameMap.FURNITURE or (not kind.is_empty() and found != kind):
		return Protocol.REASON_UNKNOWN_ENTITY
	if not GameMap.is_adjacent(p.cell, cell):
		return Protocol.REASON_TOO_FAR
	return ""


func _use(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var reason := _furniture_refusal(p, command)
	if not reason.is_empty():
		return _refused(command, reason)
	var cell: Vector2i = command["case"]
	if p.map.obstacles[cell] == GameMap.TRAVEL_STONE:
		var touched: Array[Dictionary] = []
		_activate_passage(p, touched)
		touched.append(_travel_menu(p, cell))
		return touched
	if p.map.obstacles[cell] in ["coffre", "enclume"]:
		var opened: Array[Dictionary] = [_chest_event(p, cell) if p.map.obstacles[cell] == "coffre" else {"type": Protocol.EVT_ANVIL, "case": cell}]
		return opened
	# Le lit : une bonne nuit, et tous les PV reviennent.
	var gain := p.character.hp_lost
	p.character.hp_lost = 0
	var events: Array[Dictionary] = [{
		"type": Protocol.EVT_RESTED,
		"gain": gain,
		"pv": p.character.hp(data),
		"pv_max": p.character.max_hp(data),
	}]
	events.append(_character_event(p))
	return events


## Déplace un objet entre l'inventaire et le coffre (dans un sens ou dans l'autre).
func _transfer(p: PlayerState, command: Dictionary, source: Inventory, destination: Inventory) -> Array[Dictionary]:
	var uid: Variant = command.get("objet")
	var quantity := _trade_quantity(command)
	if typeof(uid) != TYPE_STRING or quantity == 0:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var reason := _furniture_refusal(p, command, "coffre")
	if not reason.is_empty():
		return _refused(command, reason)
	if data == null or not source.entries.has(uid) or not data.items.has(source.entries[uid]["objet"]):
		return _refused(command, Protocol.REASON_UNKNOWN_ITEM)
	if not source.slot_of(uid).is_empty():
		return _refused(command, Protocol.REASON_ITEM_WORN)
	var entry: Dictionary = source.entries[uid]
	if quantity > int(entry["quantite"]):
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var template: Dictionary = data.items[entry["objet"]]
	if not destination.has_room_for(template, 1 if Item.is_equipment(template) else quantity):
		return _refused(command, Protocol.REASON_INVENTORY_FULL)
	var rolled: Dictionary = entry["jets"].duplicate()
	var forged: Dictionary = entry.get("forge", {})
	source.remove(uid, quantity)
	destination.add(template, quantity, rolled, false, forged)
	var events: Array[Dictionary] = [_chest_event(p, command["case"])]
	events.append_array(_inventory_events(p))
	return events


# --- Pierres de Passage --------------------------------------------------------------------------

## Pierre de Passage de la carte actuelle (id), ou "".
func _here_passage(p: PlayerState) -> String:
	if data == null:
		return ""
	for passage_id: String in data.passages:
		if data.passages[passage_id]["carte"] == p.map.id:
			return passage_id
	return ""


## Vrai si le joueur peut voyager jusqu'à cette pierre : il l'a découverte, elle est
## `toujours_connue`, ou toutes le sont (`all_passages_known`, phase de test).
func is_passage_known(passage_id: String) -> bool:
	return _passage_known(_solo(), passage_id)


func _passage_known(p: PlayerState, passage_id: String) -> bool:
	return passage_known_for(passage_id, p.character, data, all_passages_known)


## Règle de connaissance des pierres, partagée avec la copie de l'état du client (`ClientState`).
static func passage_known_for(passage_id: String, p_character: Character, p_data: GameData, all_known: bool) -> bool:
	if all_known and p_data != null and p_data.passages.has(passage_id):
		return true
	return passage_id in p_character.known_passages or (p_data != null and p_data.passage_always_known(passage_id))


## Cartes où le joueur est déjà allé (ids, dans l'ordre des visites), pour l'interface.
func visited_maps() -> Array[String]:
	return character.visited_maps.duplicate()


## La pierre de la zone de départ de la race est toujours connue ; elle sert de point de résurrection
## tant qu'il n'y en a pas d'autre (nouveau personnage, vieille sauvegarde, pierre disparue).
func _init_travel(p: PlayerState) -> void:
	if data == null:
		return
	var start := data.start_passage(p.character.race_id)
	if start.is_empty():
		return
	p.character.discover_passage(start)
	if not data.passages.has(p.character.respawn_passage):
		p.character.respawn_passage = start


## Utiliser la pierre de la carte la découvre (si besoin) et en fait le point de résurrection.
func _activate_passage(p: PlayerState, events: Array[Dictionary]) -> void:
	var passage_id := _here_passage(p)
	if passage_id.is_empty():
		return
	var passage_name: String = data.passages[passage_id]["nom"]
	if not _passage_known(p, passage_id):
		p.character.discover_passage(passage_id)
		events.append({"type": Protocol.EVT_PASSAGE_DISCOVERED, "passage": passage_id, "nom": passage_name})
	if p.character.respawn_passage != passage_id:
		p.character.respawn_passage = passage_id
		events.append({"type": Protocol.EVT_RESPAWN_POINT, "passage": passage_id, "nom": passage_name})


func _travel_menu(p: PlayerState, cell: Vector2i) -> Dictionary:
	var destinations: Array = []
	for passage_id: String in data.passages:
		var passage: Dictionary = data.passages[passage_id]
		destinations.append({"id": passage_id, "nom": passage["nom"], "carte": passage["carte"],
			"prix": data.passage_price(passage_id), "connue": _passage_known(p, passage_id)})
	return {"type": Protocol.EVT_TRAVEL_MENU, "case": cell, "ici": _here_passage(p), "destinations": destinations,
		"ecus": p.character.inventory.ecus, "resurrection": p.character.respawn_passage}


## Voyage d'une Pierre de Passage à une autre, déjà découverte (ou `toujours_connue`), contre son prix
## en brumes : on arrive à côté de la pierre de destination. Arriver ainsi ne la découvre pas et n'en
## fait pas le point de résurrection : il faut l'utiliser.
func _travel(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var destination: Variant = command.get("destination")
	if typeof(destination) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var reason := _furniture_refusal(p, command, GameMap.TRAVEL_STONE)
	if not reason.is_empty():
		return _refused(command, reason)
	if data == null or not data.passages.has(destination):
		return _refused(command, Protocol.REASON_UNKNOWN_ENTITY)
	if destination == _here_passage(p):
		return _refused(command, Protocol.REASON_ALREADY_THERE)
	if not _passage_known(p, destination):
		return _refused(command, Protocol.REASON_PASSAGE_UNKNOWN)
	var next_map := _load_map(data.passages[destination]["carte"])
	if next_map == null or next_map.travel_stone() == Vector2i(-1, -1):
		return _refused(command, Protocol.REASON_UNKNOWN_MAP)
	var price := data.passage_price(destination)
	if price > p.character.inventory.ecus:
		return _refused(command, Protocol.REASON_NOT_ENOUGH_ECUS)
	p.character.inventory.ecus -= price
	var others: Array[Dictionary] = []
	_set_map(p, next_map, next_map.beside(next_map.travel_stone()), others)
	var events: Array[Dictionary] = []
	_append_map_change(events, others, {
		"type": Protocol.EVT_MAP_CHANGED,
		"carte": p.map.id,
		"nom": p.map.display_name,
		"position": p.cell,
		"prix": price,
	})
	if price > 0:
		events.append_array(_inventory_events(p))
	return events


## Mode admin (tests) : voir `Protocol.CMD_ADMIN`.
func _admin(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var action: Variant = command.get("action")
	var amount := int(command.get("quantite", 0)) if typeof(command.get("quantite", 0)) in [TYPE_INT, TYPE_FLOAT] else 0
	var target: Variant = command.get({"objet": "objet", "reputation_metier": "metier", "points_metier": "metier",
		"reputation_classe": "voie", "points_classe": "voie", "teleporter": "carte"}.get(action, "objet"), "")
	if not _is_player_command(p, command) or data == null or typeof(target) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if action == "activer":
		p.admin = command.get("mdp") == ADMIN_PASSWORD
		return [_character_event(p)] as Array[Dictionary] if p.admin else _refused(command, Protocol.REASON_NOT_ADMIN)
	if not p.admin:
		return _refused(command, Protocol.REASON_NOT_ADMIN)
	var character := p.character
	match action:
		"objet" when data.items.has(target) and amount > 0:
			var template: Dictionary = data.items[target]
			for i in amount if Item.is_equipment(template) else 1:
				character.inventory.add(template, 1 if Item.is_equipment(template) else amount, Item.roll_bonuses(template, rng), true)
			return _inventory_events(p)
		"brumes" when amount != 0:
			character.inventory.ecus = maxi(0, character.inventory.ecus + amount)
			return _inventory_events(p)
		"reputation_metier", "points_metier" when data.jobs.has(target) and amount > 0:
			if action == "points_metier":
				character._job(target)["points"] += amount
			var gain := 0 if action == "points_metier" else amount
			return [_job_view(p, target, gain, character.add_job_reputation(target, gain)), _character_event(p)] as Array[Dictionary]
		"reputation_classe", "points_classe" when data.voies.has(target) and amount > 0:
			character._start_class(target)
			if action == "points_classe":
				character.classes[target]["points"] += amount
			else:
				Character._add_reputation_to(character.classes[target], amount)
			return [_character_event(p)] as Array[Dictionary]
		"teleporter":
			var next_map := _load_map(target)
			if next_map == null or p.map.id == target:
				return _refused(command, Protocol.REASON_UNKNOWN_MAP if next_map == null else Protocol.REASON_ALREADY_THERE)
			var others: Array[Dictionary] = []
			_set_map(p, next_map, next_map.nearest_walkable(next_map.spawn), others)
			var events: Array[Dictionary] = []
			_append_map_change(events, others, {"type": Protocol.EVT_MAP_CHANGED, "carte": p.map.id, "nom": p.map.display_name, "position": p.cell})
			return events
	return _refused(command, Protocol.REASON_INVALID_COMMAND)


func _chest_event(p: PlayerState, cell: Vector2i) -> Dictionary:
	return {"type": Protocol.EVT_CHEST, "case": cell, "coffre": p.character.chest_sheet(data)}


## Ajoute de la réputation de métier (`Profession.reputation_gain`, bonus de race compris) pour une
## action de ce palier, et décrit le résultat.
func _job_event(p: PlayerState, job_id: String, base_gain: int, tier: int, tiered := false) -> Dictionary:
	var gain := Profession.reputation_gain(base_gain, tier, p.character.job_reputation(job_id),
		p.character.job_reputation_bonus(data, job_id) + p.character.tool_stat(job_id, "sagacite"), tiered)
	return _job_view(p, job_id, gain, p.character.add_job_reputation(job_id, gain))


func _job_view(p: PlayerState, job_id: String, gain: int, reached: Array[int]) -> Dictionary:
	return {"type": Protocol.EVT_JOB, "metier": job_id, "nom": data.jobs[job_id]["nom"], "gain": gain,
		"reputation": p.character.job_reputation(job_id), "points": p.character.job_points(job_id), "paliers": reached}


func _is_quest_item(p: PlayerState, uid: String) -> bool:
	var entry: Dictionary = p.character.inventory.entries.get(uid, {})
	return not entry.is_empty() and data != null and data.items.get(entry["objet"], {}).get("type") == Item.TYPE_QUEST


func _is_player_command(p: PlayerState, command: Dictionary) -> bool:
	var entity_id: Variant = command.get("entite")
	return typeof(entity_id) == TYPE_STRING and entity_id == p.id


func _inventory_events(p: PlayerState) -> Array[Dictionary]:
	var events: Array[Dictionary] = [_inventory_event(p), _character_event(p)]
	return events


func _inventory_event(p: PlayerState) -> Dictionary:
	return {"type": Protocol.EVT_INVENTORY, "inventaire": p.character.inventory_sheet(data)}


## Rend une autre classe active (hors combat : les commandes d'exploration ne passent pas en
## combat). Une classe commencée pour la première fois part de zéro (réputation, maîtrises).
func _switch_class(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var class_id: Variant = command.get("voie")
	if not _is_player_command(p, command) or typeof(class_id) != TYPE_STRING or data == null or not data.voies.has(class_id):
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var reason := p.character.switch_class(class_id)
	if not reason.is_empty():
		return _refused(command, reason)
	var events: Array[Dictionary] = [{"type": Protocol.EVT_CLASS_SWITCHED, "entite": p.id, "voie": class_id}]
	events.append(_character_event(p))
	return events


## Rend actif un passif de race débloqué (hors combat, comme le kit de sorts).
func _choose_race_passive(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var index: Variant = command.get("passif")
	if not _is_player_command(p, command) or typeof(index) not in [TYPE_INT, TYPE_FLOAT] or int(index) < 0 \
			or int(index) >= data.race_passives(p.character.race_id).size():
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	if int(index) >= p.character.unlocked_race_passives():
		return _refused(command, Protocol.REASON_REPUTATION_TOO_LOW)
	p.character.race_passive = int(index)
	return [_character_event(p)]


## Place des points de maîtrise dans un sort de la classe active, ou (`metier`, `competence`) dans une
## compétence de métier : un rang de plus.
func _raise_spell(p: PlayerState, command: Dictionary) -> Array[Dictionary]:
	var spell_id: Variant = command.get("sort")
	var job: Dictionary = data.jobs.get(command.get("metier"), {}) if data != null else {}
	var skill_id: Variant = command.get("competence")
	if not _is_player_command(p, command) or data == null or typeof(spell_id if job.is_empty() else skill_id) != TYPE_STRING:
		return _refused(command, Protocol.REASON_INVALID_COMMAND)
	var reason := p.character.raise_spell(spell_id, data.masterable_spells(p.character.voie_id, p.character.reputation())) if job.is_empty() \
		else p.character.raise_skill(job["id"], skill_id, Profession.skills(Profession.skill_set(job)))
	if not reason.is_empty():
		return _refused(command, reason)
	var events: Array[Dictionary] = [_character_event(p)]
	return events


func _character_event(p: PlayerState) -> Dictionary:
	return {"type": Protocol.EVT_CHARACTER, "personnage": p.character.sheet(data)}


# --- Sauvegarde ---------------------------------------------------------------------------------

const SAVE_VERSION := 1


## État à sauvegarder (solo) : personnage, carte et position, groupes restants des cartes visitées.
func save_data() -> Dictionary:
	var p := _solo()
	var remaining := {}
	var respawns := {}
	var depleted := {}
	for map_id: String in instances.keys().filter(func(key: String) -> bool: return not ("#" in key or "@" in key)):
		var instance: MapInstance = instances[map_id]  # Instances privées (donjon, métier) : jamais gardées.
		respawns[map_id] = instance.respawns
		depleted[map_id] = instance.depleted
		var groups: Array = []
		for group: Dictionary in instance.groups.values():
			var cell: Vector2i = group["case"]
			var saved_group := {"id": group["id"], "case": [cell.x, cell.y], "monstres": group["monstres"].duplicate()}
			if group.has("elite"):
				var home: Vector2i = group.get("foyer", cell)
				saved_group["elite"] = group["elite"]
				saved_group["age"] = clock - float(group["apparition"])
				saved_group["foyer"] = [home.x, home.y]
			groups.append(saved_group)
		remaining[map_id] = groups
	var attempts := {}
	for elite_id: String in _elite_attempts:
		attempts[elite_id] = maxf(0.0, float(_elite_attempts[elite_id]) - clock)
	var position := p.cell
	return {
		"version": SAVE_VERSION,
		"personnage": p.character.to_dict(),
		"carte": p.map.id,
		"position": [position.x, position.y],
		"groupes_restants": remaining,
		"reapparitions": _saved_timers(respawns),
		"repousses": _saved_timers(depleted),
		"elites": attempts,
		"boss_vaincus": defeated_bosses.keys(),
		"heros": p.heroes.map(func(id: String) -> Dictionary: return players[id].character.to_dict()),
		"heros_controle": p.heroes.find(p.id),
		"heros_receveur": p.heroes.find(p.hero_receiver),
	}


## Butin regroupé par objet (une ligne par objet, quantités additionnées), dans l'ordre d'obtention.
static func _merged_loot(found: Array) -> Array:
	var merged: Array = []
	var index_of := {}
	for drop: Dictionary in found:
		var key: String = drop["objet"]
		if index_of.has(key):
			merged[index_of[key]]["quantite"] += int(drop["quantite"])
		else:
			index_of[key] = merged.size()
			merged.append(drop.duplicate())
	return merged


## Groupe d'une carte tel qu'il a été sauvegardé (monstres et case), si la sauvegarde est
## cohérente ; sinon tel qu'il apparaît d'habitude.
func _restored_group(saved_map: GameMap, group: Dictionary, saved: Dictionary) -> Dictionary:
	var restored := GameMap.compose_group(group, rng)
	var monsters: Variant = saved.get("monstres")
	if typeof(monsters) == TYPE_ARRAY and not monsters.is_empty() and monsters.size() <= GameMap.MAX_GROUP_SIZE:
		var known := true
		for monster_id: Variant in monsters:
			known = known and typeof(monster_id) == TYPE_STRING and (data == null or data.monsters.has(monster_id))
		if known:
			restored["monstres"] = monsters.duplicate()
	var cell: Variant = saved.get("case")
	if typeof(cell) == TYPE_ARRAY and cell.size() == 2:
		var saved_cell := Vector2i(int(cell[0]), int(cell[1]))
		if saved_map.is_walkable(saved_cell):
			restored["case"] = saved_cell
	_restore_elite_fields(restored, saved)
	return restored


## Groupe d'élite apparu en plus des groupes de la carte, tel qu'il a été sauvegardé ({} si la
## sauvegarde est incohérente).
func _restored_elite_group(saved_map: GameMap, group_id: String, saved: Dictionary) -> Dictionary:
	var cell: Variant = saved.get("case")
	var monsters: Variant = saved.get("monstres")
	if not group_id.begins_with(ELITE_GROUP_PREFIX) or typeof(cell) != TYPE_ARRAY or cell.size() != 2 \
			or typeof(monsters) != TYPE_ARRAY or monsters.is_empty() or monsters.size() > GameMap.MAX_GROUP_SIZE:
		return {}
	for monster_id: Variant in monsters:
		if typeof(monster_id) != TYPE_STRING or (data != null and not data.monsters.has(monster_id)):
			return {}
	var saved_cell := Vector2i(int(cell[0]), int(cell[1]))
	if not saved_map.is_walkable(saved_cell):
		return {}
	var group := {"id": group_id, "case": saved_cell, "foyer": saved_cell, "monstres": monsters.duplicate(),
		"reapparition": GameMap.DEFAULT_RESPAWN.duplicate()}
	var home: Variant = saved.get("foyer")
	if typeof(home) == TYPE_ARRAY and home.size() == 2 and saved_map.is_walkable(Vector2i(int(home[0]), int(home[1]))):
		group["foyer"] = Vector2i(int(home[0]), int(home[1]))
	_restore_elite_fields(group, saved)
	return group if group.has("elite") else {}


## Reprend l'élite d'un groupe sauvegardé (et son ancienneté) si elle est cohérente.
func _restore_elite_fields(group: Dictionary, saved: Dictionary) -> void:
	var elite_id: Variant = saved.get("elite")
	if typeof(elite_id) != TYPE_STRING or elite_id not in group["monstres"]:
		return
	group["elite"] = elite_id
	group["apparition"] = clock - maxf(0.0, float(saved.get("age", 0.0)))


## Minuteries (réapparitions, repousses) en secondes restantes : id de carte → [[clé, secondes]…],
## la clé étant un id de groupe ou une case [x, y].
func _saved_timers(timers: Dictionary) -> Dictionary:
	var saved := {}
	for map_id: String in timers:
		var entries: Array = []
		for key: Variant in timers[map_id]:
			var left := maxf(0.0, float(timers[map_id][key]) - clock)
			entries.append([[key.x, key.y] if typeof(key) == TYPE_VECTOR2I else key, left])
		saved[map_id] = entries
	return saved


## Relit des minuteries sauvegardées (voir `_saved_timers`) ; `cells` : clés en cases.
func _load_timers(saved: Variant, cells: bool) -> Dictionary:
	var timers := {}
	if typeof(saved) != TYPE_DICTIONARY:
		return timers
	for map_id: Variant in saved:
		if typeof(map_id) != TYPE_STRING or typeof(saved[map_id]) != TYPE_ARRAY:
			continue
		var entries := {}
		for pair: Variant in saved[map_id]:
			if typeof(pair) != TYPE_ARRAY or pair.size() != 2 or typeof(pair[1]) not in [TYPE_INT, TYPE_FLOAT]:
				continue
			var key: Variant = pair[0]
			if cells:
				if typeof(key) != TYPE_ARRAY or key.size() != 2:
					continue
				key = Vector2i(int(key[0]), int(key[1]))
			elif typeof(key) != TYPE_STRING:
				continue
			entries[key] = clock + float(pair[1])
		timers[map_id] = entries
	return timers


## Monde reconstruit depuis une sauvegarde, ou `null` si elle est inutilisable.
static func from_save(save: Dictionary, p_data: GameData, p_map_loader: Callable) -> World:
	if int(save.get("version", 0)) != SAVE_VERSION or typeof(save.get("personnage")) != TYPE_DICTIONARY:
		return null
	var saved_character := Character.from_dict(save["personnage"], p_data.items if p_data != null else {})
	if saved_character == null or typeof(save.get("carte")) != TYPE_STRING or not p_map_loader.is_valid():
		return null
	var start_map: GameMap = p_map_loader.call(save["carte"])
	if start_map == null:
		return null
	var world := World.new(start_map, p_data, p_map_loader, saved_character)
	# Mode héros : les autres héros, cachés, puis le héros contrôlé remis à sa place dans l'équipe.
	var team: Variant = save.get("heros", [])
	var controlled := int(save.get("heros_controle", 0))
	if typeof(team) == TYPE_ARRAY and controlled >= 0 and controlled < team.size():
		for i in team.size():
			var hero := Character.from_dict(team[i], p_data.items if p_data != null else {}) if typeof(team[i]) == TYPE_DICTIONARY else null
			if i != controlled and hero != null:
				world.add_hero(hero)
		var heroes := world._solo().heroes
		heroes.erase(world.player_id)
		heroes.insert(mini(controlled, heroes.size()), world.player_id)
		var receiver := int(save.get("heros_receveur", -1))
		for hero_id in heroes if receiver >= 0 and receiver < heroes.size() else [] as Array[String]:
			world.players[hero_id].hero_receiver = heroes[receiver]
	var bosses: Variant = save.get("boss_vaincus", [])
	if typeof(bosses) == TYPE_ARRAY:
		for boss_id: Variant in bosses:
			if typeof(boss_id) == TYPE_STRING:
				world.defeated_bosses[boss_id] = true
	var remaining: Variant = save.get("groupes_restants", {})
	if typeof(remaining) == TYPE_DICTIONARY:
		for map_id: Variant in remaining:
			if typeof(map_id) != TYPE_STRING or typeof(remaining[map_id]) != TYPE_ARRAY:
				continue
			var saved_map := world._load_map(map_id)
			if saved_map == null:
				continue
			var saved_groups := {}
			for entry: Variant in remaining[map_id]:
				if typeof(entry) == TYPE_STRING:
					saved_groups[entry] = {}  # Ancienne sauvegarde : seulement l'id du groupe.
				elif typeof(entry) == TYPE_DICTIONARY and typeof(entry.get("id")) == TYPE_STRING:
					saved_groups[entry["id"]] = entry
			var groups := {}
			for group in saved_map.groups:
				if saved_groups.has(group["id"]):
					groups[group["id"]] = world._restored_group(saved_map, group, saved_groups[group["id"]])
					saved_groups.erase(group["id"])
			# Groupes d'élites apparus en plus de ceux de la carte.
			for group_id: String in saved_groups:
				var extra := world._restored_elite_group(saved_map, group_id, saved_groups[group_id])
				if not extra.is_empty():
					groups[group_id] = extra
			for group: Dictionary in groups.values():
				if group.has("elite"):
					world._elites[group["elite"]] = {"carte": map_id, "groupe": group["id"]}
			world._instance(map_id).set_groups(groups)
	var saved_position: Variant = save.get("position")
	var position := start_map.spawn
	if typeof(saved_position) == TYPE_ARRAY and saved_position.size() == 2:
		var cell := Vector2i(int(saved_position[0]), int(saved_position[1]))
		if start_map.is_walkable(cell):
			position = cell
	var respawns := world._load_timers(save.get("reapparitions"), false)
	var depleted := world._load_timers(save.get("repousses"), true)
	for map_id: String in respawns:
		var instance := world._instance(map_id)
		if instance != null:
			instance.respawns = respawns[map_id]
	for map_id: String in depleted:
		var instance := world._instance(map_id)
		if instance != null:
			instance.depleted = depleted[map_id]
	var attempts: Variant = save.get("elites", {})
	if typeof(attempts) == TYPE_DICTIONARY:
		for elite_id: Variant in attempts:
			if typeof(elite_id) == TYPE_STRING and typeof(attempts[elite_id]) in [TYPE_INT, TYPE_FLOAT] and not world._elites.has(elite_id):
				world._elite_attempts[elite_id] = world.clock + float(attempts[elite_id])
	world._solo().cell = position
	return world


func _moved_event(p: PlayerState, from: Vector2i, path: Array[Vector2i]) -> Dictionary:
	return {"type": Protocol.EVT_MOVED, "carte": p.map.id, "entite": p.id, "depuis": from, "chemin": path}


func _refused(command: Dictionary, reason: String) -> Array[Dictionary]:
	var events: Array[Dictionary] = [{
		"type": Protocol.EVT_REFUSED,
		"commande": str(command.get("type", "")),
		"raison": reason,
	}]
	return events
