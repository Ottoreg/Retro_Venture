class_name Protocol
extends RefCounted
## Vocabulaire échangé entre le client et le noyau.
##
## Le client envoie des **commandes** (intentions du joueur) à `World.execute()`, qui renvoie des
## **événements** (ce qui s'est réellement passé). Les deux sont des `Dictionary` avec un champ
## `"type"`. Sur le réseau, ils passent en JSON (`encode`, `decode`) : `{ "v": VERSION, "n": numéro,
## "type": …, … }`, les cases (`Vector2i`) écrites `[x, y]` (GDD § 16.5).

## Version du protocole, vérifiée à la connexion : à augmenter à chaque changement incompatible
## d'une commande ou d'un événement.
const VERSION := 33

# --- Commandes (client → noyau) ---

## Exploration et combat : { type, entite: String, cible: Vector2i }
## En exploration, `sortie` (optionnel, « haut », « bas », « gauche » ou « droite ») : passer sur la
## carte voisine une fois arrivé sur la case du bord.
## En exploration, `porte` (optionnel, booléen) : franchir la porte de la case `cible` (voir
## `GameMap.doors`) une fois arrivé dessus.
## En exploration aussi (et pour « parler » et « engager ») : `interrompre_a` (optionnel, Vector2i),
## case du trajet en cours où le joueur s'arrête pour repartir vers la nouvelle cible.
const CMD_MOVE := "deplacer"
## Exploration : aller parler à un PNJ. { type, entite: String, pnj: String, chasse: String (facultatif : carte
## d'entrée d'une zone de chasse choisie chez un chasseur, contre `World.HUNT_PRICE` brumes, GDD § 6.3) }
const CMD_TALK := "parler"
## Exploration : rendre une autre classe active (hors combat ; une classe pas encore commencée
## demande `Character.NEW_CLASS_REPUTATION` dans une autre). { type, entite: String, voie: String }
const CMD_SWITCH_CLASS := "changer_voie"
## Exploration : rendre actif un passif de race débloqué (`Character.unlocked_race_passives`, GDD § 4.2).
## { type, entite: String, passif: int (0 à 2) }
const CMD_CHOOSE_RACE_PASSIVE := "choisir_passif"
## Exploration : placer des points de maîtrise pour monter d'un rang un sort de la classe active
## ({ type, entite: String, sort: String }) ou une compétence de métier ({ type, entite, metier: String,
## competence: String }, voir `Profession.SKILLS`).
const CMD_RAISE_SPELL := "maitriser"
## Exploration et combat : ranger les sorts de la barre de la classe active (`Character.arrange_spells`).
## { type, entite: String, barre: { id du sort: place } }
const CMD_ARRANGE_SPELLS := "ranger_sorts"
## Exploration : s'asseoir (`assis` vrai) ou se relever (faux). Assis, les PV remontent plus vite
## (World.SIT_REGEN_FACTOR) ; on se relève tout seul en marchant ou en entrant en combat.
## { type, entite: String, assis: bool }
const CMD_SIT := "s_asseoir"
## Exploration : équiper un objet. { type, entite: String, objet: String (uid), emplacement: String (optionnel) }
const CMD_EQUIP := "equiper"
## Exploration : retirer l'objet d'un emplacement. { type, entite: String, emplacement: String }
const CMD_UNEQUIP := "desequiper"
## Exploration : jeter un objet. { type, entite: String, objet: String (uid), quantite: int }
const CMD_DROP := "jeter"
## Exploration, à côté d'un marchand : acheter un objet. Les équipements achetés ont des jets tirés
## au hasard. { type, entite: String, pnj: String, objet: String (id du modèle), quantite: int (optionnel) }
const CMD_BUY := "acheter"
## Exploration, à côté d'un marchand : vendre un objet (non porté) à prix réduit.
## { type, entite: String, pnj: String, objet: String (uid), quantite: int (optionnel) }
const CMD_SELL := "vendre"
## Exploration, à côté d'une ressource (arbre, minerai) : la récolter. { type, entite: String, case: Vector2i }
const CMD_HARVEST := "recolter"
## Exploration, à côté de l'enclume : forger un objet (`Forge`). { type, entite: String, case: Vector2i (enclume),
## type_objet: String (`Forge.TYPES`), ressources: { id: quantité }, mots: Array[String] (nom choisi) } ;
## ou { type, entite, case, recette: String (id d'un plan du sac) }.
const CMD_FORGE := "forger"
## Infusion (GDD § 10.4) : { case (enclume), ressource, caracteristique, parfaite } → une essence ; { case, essence, objet }
## (uids) → l'essence appliquée à l'équipement.
const CMD_INFUSE := "infuser"
## Instance de métier (GDD § 10.3, `Plots`), hors combat : poser une ressource débloquée sur un emplacement (marqueur "" :
## le libérer ; la pousse repart de zéro). { type, entite, metier: String, case: Vector2i, marqueur: String }
const CMD_PLOT := "disposer"
## Fumier (`Paddock.MANURE`) : `fumier: true` et `marqueur` "" sur une ressource posée qui pousse encore : pousse restante ÷ 2.
## Débloquer une ressource du métier pour son instance, contre des points de maîtrise. { type, entite, metier, marqueur }
const CMD_UNLOCK_PLOT := "debloquer"
## Enclos de l'éleveur (GDD § 10.3, `Paddock`), à côté de son PNJ (`enclos`) : « deposer » une monture sauvage ou un objet
## d'élevage (objet : uid), « nourrir » une monture dressée (objet : uid ; énergie au plein, s'il y a une mangeoire), « sortir » une monture (place : index ; dressée si son temps est passé, sinon encore sauvage).
## { type, entite, pnj: String, action: String, objet: String | place: int }
const CMD_PADDOCK := "enclos"
## Monture dressée (GDD § 10.3, `Mount`), hors combat : choisir sa nature, une fois pour toutes, au palier 0.
## { type, entite, objet: String (uid), nature: "offensive" | "defensive" }
const CMD_MOUNT_NATURE := "nature_monture"
## Exploration, à côté d'un meuble (coffre, lit) : l'utiliser. { type, entite: String, case: Vector2i }
const CMD_USE := "utiliser"
## Mode admin (tests), hors combat. { type, entite, action, ... } : « activer » (mdp : `World.ADMIN_PASSWORD`), puis
## « objet » (objet, quantite), « brumes » (quantite), « reputation_metier » / « points_metier » (metier, quantite),
## « reputation_classe » / « points_classe » (voie, quantite), « teleporter » (carte).
const CMD_ADMIN := "admin"
## Exploration, à côté du coffre : y déposer un objet non porté.
## { type, entite: String, case: Vector2i (coffre), objet: String (uid dans l'inventaire), quantite: int (optionnel) }
const CMD_DEPOSIT := "deposer"
## Exploration, à côté du coffre : reprendre un objet.
## { type, entite: String, case: Vector2i (coffre), objet: String (uid dans le coffre), quantite: int (optionnel) }
const CMD_WITHDRAW := "reprendre"
## Exploration, à côté d'une Pierre de Passage : voyager jusqu'à une autre, déjà découverte (ou
## « toujours_connue »), en payant son prix en brumes. Arriver par un voyage ne découvre pas la pierre.
## { type, entite: String, case: Vector2i (la pierre), destination: String (id de la pierre d'arrivée) }
const CMD_TRAVEL := "voyager"
## Exploration, à côté du PNJ qui la propose : accepter une quête. { type, entite: String, quete: String },
## et `equipe` (optionnel, booléen, mode héros) : aussi pour les autres héros qui peuvent la prendre.
const CMD_QUEST_ACCEPT := "accepter_quete"
## Remettre une quête proposée à plus tard (le marchand ou l'artisan ouvre alors sa boutique ou son
## atelier au prochain dialogue). { type, entite: String, quete: String }
const CMD_QUEST_DECLINE := "refuser_quete"
## Suivre une quête en cours (sous la minicarte), ou aucune avec "". { type, entite: String, quete: String }
const CMD_QUEST_TRACK := "suivre_quete"
## Exploration, mode héros (GDD § 4.6) : contrôler un autre héros de son équipe. { type, entite: String, heros: String }
const CMD_SWITCH_HERO := "changer_heros"
## Exploration, mode héros : le héros qui reçoit tout le butin et toutes les brumes des combats de
## l'équipe, ou "" pour partager comme en groupe. { type, entite: String, heros: String }
const CMD_HERO_RECEIVER := "receveur_heros"
## Exploration : attaquer un groupe de monstres. { type, entite: String, groupe: String }
const CMD_ENGAGE := "engager"
## Combat, phase de placement : { type, entite: String, cible: Vector2i }
const CMD_PLACE := "placer"
## Combat, fin du placement : { type, entite: String }
const CMD_READY := "pret"
## Combat : { type, entite: String, sort: String, cible: Vector2i }
const CMD_CAST := "lancer_sort"
## Combat : { type, entite: String }
const CMD_END_TURN := "fin_tour"
## Exploration : rejoindre, pendant son placement, le combat d'un membre de son groupe sur la même
## carte (les épées du combat). { type, entite: String, groupe: String (id du groupe de monstres combattu) }
const CMD_JOIN_COMBAT := "rejoindre_combat"
## Inviter un autre joueur connecté dans son groupe (tout membre ; sans groupe, on en devient le chef). { type, entite: String, joueur: String (id) }
const CMD_PARTY_INVITE := "inviter_groupe"
## Répondre à une invitation. { type, entite: String, chef: String (id de qui a invité, pas forcément
## le chef), accepte: bool }
const CMD_PARTY_ANSWER := "repondre_invitation"
## Quitter son groupe (le suivant devient chef ; un groupe de un se dissout). { type, entite: String }
const CMD_PARTY_LEAVE := "quitter_groupe"
## Verrous de son combat, par celui qui l'a engagé (en combat). { type, entite: String, ferme: bool
## (plus personne ne le rejoint), spectateurs: bool (permis) } ; un champ absent ne change pas.
const CMD_COMBAT_LOCK := "verrou_combat"
## Exploration : regarder le combat d'un autre joueur de la carte (ses épées). { type, entite: String,
## groupe: String (id du groupe de monstres combattu) }
const CMD_WATCH_COMBAT := "regarder_combat"
## Ne plus regarder le combat. { type, entite: String }
const CMD_STOP_WATCHING := "quitter_spectateur"
## Repère posé sur la carte du monde (nom cliqué d'un texte de quête), montré aux membres de son groupe.
## { type, entite: String, repere: Dictionary ({ nom, carte, case… } ; {} : retiré) }
const CMD_PARTY_PIN := "repere_groupe"
## Chat (jalon M3), en exploration comme en combat ou en spectateur : écrire sur un canal
## (`Chat.CHANNELS` : local, groupe, commerce, recrutement, privé). { type, entite: String,
## canal: String, texte: String, a: String (pseudo du destinataire, privé seulement) }
const CMD_CHAT := "ecrire"
## Amis et ignorés (jalon M3) : { type, entite: String, action: String (`Relations.ACTIONS` :
## ajouter, retirer, ignorer, ne_plus_ignorer ; "" : seulement redemander la liste), nom: String }.
const CMD_RELATIONS := "relations"
## Signaler un joueur (jalon M3) : { type, entite: String, nom: String, motif: String
## (`Relations.REPORT_REASONS`), commentaire: String (facultatif) }.
const CMD_REPORT := "signaler"
## Échange entre joueurs (jalon M4, `Exchange`), en exploration, avec un joueur de la même carte :
## { type, entite: String, action: String (`Exchange.ACTIONS`), … } selon l'action :
## proposer { joueur: String (id) } ; accepter ou refuser { joueur: String (id de qui propose) } ;
## objet { objet: String (uid dans son inventaire), quantite: int (0 : retiré de l'offre) } ;
## brumes { brumes: int } ; valider, annuler (aussi une proposition en attente) : rien de plus.
## Pendant un échange, seules les commandes de EXCHANGE_ALLOWED passent.
const CMD_EXCHANGE := "echange"

# --- Événements (noyau → client) ---

## { type, entite: String, depuis: Vector2i, chemin: Array[Vector2i] } — chemin sans la case de
## départ. En combat, aussi `pm` : PM restants.
const EVT_MOVED := "deplace"
## { type, commande: String, raison: String }
const EVT_REFUSED := "refuse"
## { type, pnj: String, nom: String, case: Vector2i, repliques: Array[String], explication: Array[String]
## (proposée à la fin, si le joueur l'accepte) }, et `quete` (id, ou "") quand le texte vient d'une quête.
const EVT_DIALOGUE := "dialogue"
## Un PNJ propose une quête, à la place de son dialogue. { type, pnj, nom, case, quete: String,
## titre: String, niveau: int, repliques: Array[String], objectifs: Array[{ texte, fait, carte }],
## recompenses: { xp, ecus, objets: Array[{ objet, nom, rarete, quantite }] } }
const EVT_QUEST_OFFER := "quete_proposee"
## Une quête avance (objectif compté ou rempli, étape suivante, quête acceptée). { type, quete, texte }
const EVT_QUEST_PROGRESS := "quete_avance"
## Une quête est terminée et ses récompenses données. { type, quete, nom, xp, ecus, objets }
const EVT_QUEST_DONE := "quete_terminee"
## Mode héros : le joueur contrôle désormais ce héros. { type, heros: String }
const EVT_HERO_CHANGED := "heros_change"
## Journal des quêtes, après chaque changement. { type, journal: { en_cours, terminees, suivie } }
const EVT_QUESTS := "quetes"
## Boutique d'un marchand, à la place du dialogue quand on lui parle. { type, pnj: String, nom: String,
## case: Vector2i, repliques: Array[String], articles: Array[{ objet, nom, type, rarete, niveau,
## description, bonus, conditions, prix }], taux_revente: float }
const EVT_SHOP := "boutique"
## Achat ou vente effectué. { type, operation: « achat » ou « vente », objet: String (id du modèle),
## nom: String, quantite: int, prix: int (total), ecus: int (brumes restantes) }
const EVT_TRADE := "commerce"
## Récolte commencée : elle finit (EVT_HARVESTED) au bout de `duree` secondes (`Profession.harvest_time`),
## sauf si le joueur s'en va d'ici là. { type, entite: String, case: Vector2i, duree: float }
const EVT_HARVEST_STARTED := "debut_recolte"
## Ressource récoltée. { type, entite: String, case: Vector2i, ressource: String (nom), objet: String,
## nom: String, quantite: int, metier: String }
## `rare` : vrai si c'est la ressource rare du nœud (1 exemplaire, voir `Profession.RARE_CHANCE`).
const EVT_HARVESTED := "recolte"
## Une ressource récoltée de la carte actuelle a repoussé (renvoyé par `World.update`).
## { type, carte: String, case: Vector2i }
const EVT_RESOURCE_RESPAWNED := "repousse"
## Un groupe de monstres vaincu de la carte actuelle est réapparu (renvoyé par `World.update`).
## { type, carte: String, groupe: { id, case, monstres } }.
const EVT_GROUP_RESPAWNED := "reapparition"
## Un groupe de monstres de la carte actuelle se promène (renvoyé par `World.update`).
## { type, groupe: String, chemin: Array[Vector2i] (sans la case de départ), case: Vector2i }
const EVT_GROUP_MOVED := "promenade"
## Coffre ouvert ou modifié. { type, case: Vector2i, coffre: { objets: Array, places: int } }
const EVT_CHEST := "coffre"
## Enclos ouvert ou modifié. { type, pnj: String, places: int, objets: Array[String],
## montures: [{ monture: Dictionary, reste: float (secondes de dressage restantes) }] }
const EVT_PADDOCK := "etat_enclos"
## Le joueur s'assoit ou se relève (aussi tout seul, avant une marche ou un combat).
## { type, entite: String, assis: bool }
const EVT_SAT := "assis"
## Le joueur a dormi : PV au maximum. { type, gain: int, pv: int, pv_max: int }
const EVT_RESTED := "repos"
## Pierre de Passage utilisée : destinations proposées. { type, case: Vector2i, ici: String (id de
## cette pierre), destinations: Array[{ id, nom, carte, prix: int (brumes), connue: bool }], ecus: int
## (brumes du joueur), resurrection: String (id de la pierre de son point de résurrection, ou "") }. Chez un chasseur
## (GDD § 6.3), les zones de chasse : `pnj` (son id) en plus, destinations { id (carte d'entrée), nom, prix }.
const EVT_TRAVEL_MENU := "pierre_de_passage"
## Pierre de Passage découverte en l'utilisant : on pourra y revenir en voyage.
## { type, passage: String (id), nom: String }
const EVT_PASSAGE_DISCOVERED := "pierre_decouverte"
## Nouveau point de résurrection (la dernière Pierre de Passage utilisée), seulement s'il change.
## { type, passage: String (id), nom: String }
const EVT_RESPAWN_POINT := "point_de_resurrection"
## Objet forgé. { type, objet: String (modèle), nom: String, quantite: int, metier: String }
## Le joueur utilise l'enclume de sa maison : la forge s'ouvre. { type, case: Vector2i }
const EVT_ANVIL := "enclume"
const EVT_CRAFTED := "fabrication"
## Infusion : { essence (données), nom } à la création ; { objet (uid), nom, essence, reussi, chance } à l'application.
const EVT_INFUSED := "infusion"
## Disposition de l'instance de métier où se trouve le joueur, changée. { type, parcelles: [{ case, marqueur }], epuisees: [cases] }
const EVT_PLOTS := "parcelles"
## Réputation de métier gagnée. { type, metier: String, nom: String, gain: int, reputation: int,
## points: int (de maîtrise à placer), paliers: Array[int] (paliers de réputation atteints) }
const EVT_JOB := "metier"
## Arrivée sur une autre carte. { type, carte: String, nom: String, position: Vector2i } ; après un
## voyage par une Pierre de Passage, aussi `prix` : brumes payées.
const EVT_MAP_CHANGED := "changement_carte"
## { type, groupe: String, combattants: Array[Dictionary], placement: Array[Vector2i] } — chaque
## combattant comme `Fighter.to_dict` (avec son `palier` : 1 à 5 pour un monstre, 0 pour un joueur).
const EVT_COMBAT_STARTED := "combat_debut"
## { type, entite: String, case: Vector2i }
const EVT_PLACED := "place"
## Un joueur de plus dans le combat, pendant le placement (combat rejoint). { type, combattant:
## Dictionary (comme dans EVT_COMBAT_STARTED) }
const EVT_FIGHTER_JOINED := "combattant_arrive"
## Un joueur est prêt, les autres pas encore (le combat commence quand tous le sont). { type, entite: String }
const EVT_READY := "pret"
## Un joueur du combat se déconnecte (ses tours passent tout seuls) ou revient. { type, entite: String,
## absent: bool }
const EVT_FIGHTER_AWAY := "combattant_absent"
## { type, ordre: Array[String] } — ordre de jeu, par initiative.
const EVT_FIGHT_BEGINS := "combat_commence"
## { type, entite: String, tour: int, pa: int, pm: int } ; en ligne, aussi `duree` : secondes du tour
## (passé tout seul au bout, GDD § 7.2).
const EVT_TURN_STARTED := "tour_debut"
## { type, entite: String } ; `temps_ecoule` : tour passé faute de temps, `absent` : joueur déconnecté.
const EVT_TURN_ENDED := "tour_fin"
## { type, entite: String, sort: String, cible: Vector2i, pa: int, critique: bool } — pa : PA
## restants ; `cache` : la cible ne doit pas être montrée à l'autre équipe (pose d'un piège).
const EVT_SPELL_CAST := "sort_lance"
## { type, entite: String, valeur: int, element: String, pv: int }
const EVT_DAMAGE := "degats"
## { type, entite: String, valeur: int, element: String, pv: int }
const EVT_HEAL := "soin"
## { type, entite: String }
const EVT_DIED := "mort"
## Apprivoisement (élevage, GDD § 10.3) : { type, entite: String (lanceur), cible: String, reussi: bool, chance: int,
## monture: Dictionary (espece, robe, sexe, docilite ; si réussi) }. Réussi : la cible quitte le combat (EVT_DIED suit).
const EVT_TAMED := "apprivoisement"
## { type, entite: String, depuis: Vector2i, case: Vector2i }
const EVT_TELEPORTED := "teleporte"
## Effet sans dégâts. { type, entite: String, effet: String, valeur: int, pa: int, pm: int } ; un
## bouclier ajoute `element` et `bouclier` (total porté).
const EVT_STATUS := "effet"
## États d'un combattant après un changement (bonus, malus ou poison posé ou tombé). { type,
## entite: String, etats: Array[{ type, carac, element, valeur, min, max, tours, sort }], pa: int,
## pm: int } ; `nouveau` : l'état qui vient d'être posé (absent quand un état tombe) ; `retires` :
## nombre d'états qu'un sort vient de retirer.
const EVT_STATES := "etats"
## États élémentaires d'un combattant après un changement. { type, entite: String, etats: Array[String],
## element: String (celui qui vient d'être pris, absent pour une composition), composition: bool (les 3
## états choisis d'un coup, absent sinon) }
const EVT_ELEMENT_STATES := "etats_elementaires"
## Sort créé (« creer_sort ») : il prend une des 2 places de la barre, et chasse le plus ancien
## quand elles sont prises. { type, entite: String, sort: String (id), ancien: String (id du sort
## chassé, ou "") }
const EVT_SPELL_CREATED := "sort_cree"
## Charge : le combattant fonce en ligne droite. { type, entite: String, depuis: Vector2i,
## chemin: Array[Vector2i], case: Vector2i, contact: bool (arrivé au contact de la cible) }
const EVT_CHARGED := "charge"
## Combattant poussé ou attiré. { type, entite: String, depuis: Vector2i, case: Vector2i }
const EVT_PUSHED := "pousse"
## Glyphe posée au sol. { type, id: int, lanceur: String, equipe: int, cases: Array[Vector2i],
## tours: int, sort: String (nom), element: String (celui de son premier effet chiffré : dégâts, soin, bouclier, poison ; ou "") }
const EVT_GLYPH := "glyphe"
## Glyphe disparue (durée écoulée ou lanceur vaincu). { type, id: int }
const EVT_GLYPH_ENDED := "glyphe_fin"
## Piège posé. Invisible pour l'autre équipe : le client ne le montre qu'à l'équipe `equipe`.
## { type, id: int, lanceur: String, equipe: int, case: Vector2i, cases: Array[Vector2i] (zone),
## sort: String (nom), declencheurs: Array[Vector2i] (cases qui le déclenchent) ; revele: bool (un piège ennemi montré
## par une Fusée éclairante du Rôdeur) }
const EVT_TRAP := "piege"
## Piège déclenché par un ennemi. { type, id: int, entite: String (qui l'a déclenché), case:
## Vector2i, cases: Array[Vector2i], sort: String (nom) } ; ses effets suivent.
const EVT_TRAP_TRIGGERED := "piege_declenche"
## Piège retiré sans être déclenché (lanceur vaincu). { type, id: int }
const EVT_TRAP_ENDED := "piege_fin"
## Ombre (GDD § 4.3) : image rémanente posée. { type, id: int, lanceur: String, equipe: int, case: Vector2i, ombres: bool }
const EVT_IMAGE := "image"
## Image rémanente qui explose (`explose` : ses effets suivent) ou disparaît (lanceur vaincu). { type, id: int, explose: bool,
## cases: Array[Vector2i] }
const EVT_IMAGE_ENDED := "image_fin"
## Un combattant entre dans le Monde des ombres ou en sort. { type, entite: String, ombres: bool, case: Vector2i,
## echange: bool (entré ou sorti par échange de place) }
const EVT_DIMENSION := "dimension"
## Démoniste (GDD § 4.3) : serviteur invoqué, contrôlé par le joueur de son maître. { type, combattant: Dictionary
## (`Fighter.to_dict`, avec maitre), ordre: Array[String] (nouvel ordre de jeu) }
const EVT_SUMMONED := "invocation"
## Embrasement de cases changé. { type, ombres: bool (dimension), braises: Array (de { case: Vector2i, niveau: int }, 0 :
## éteinte, 4 : calcinée) }
const EVT_EMBERS := "embrasement"
## Paladin (GDD § 4.3) : aura posée autour de son lanceur, qu'elle suit. { type, id: int, lanceur: String, taille: int (rayon),
## sort: String } ; aura finie. { type, id: int }
const EVT_AURA := "aura"
const EVT_AURA_ENDED := "aura_fin"
## Balise posée ou déplacée (même id). { type, id: int, lanceur: String, equipe: int, ombres: bool, case: Vector2i, porteur: String
## (combattant qui sert de balise, "" sinon) } ; balise cassée ou partie. { type, id: int }
const EVT_BEACON := "balise"
const EVT_BEACON_ENDED := "balise_fin"
## Myrmidon (GDD § 4.3) : terrain changé pour le combat. { type, case: Vector2i, etat: « demoli » (arbre ou rocher démoli),
## « gel » (eau gelée, praticable) ou "" (l'eau dégèle) }
const EVT_TERRAIN := "terrain"
## Un monstre change de phase : ses PV sont passés sous un seuil de ses « phases » (une seule fois
## par phase). { type, entite: String, message: String } ; ses nouveaux sorts sont déjà appris, les
## effets de la phase (sur lui-même) suivent.
const EVT_PHASE := "phase"
## Gain de réputation de la classe active (combat, quête). { type, gain: int, reputation: int (total),
## palier: int (index de `Character.REPUTATION_TIERS`), voie: String }
const EVT_REPUTATION := "reputation"
## Palier de réputation atteint. { type, palier: int, nom: String, points: int (points de maîtrise
## à placer) }
const EVT_REPUTATION_TIER := "palier_reputation"
## Classe active changée. { type, entite: String, voie: String } (la fiche suit)
const EVT_CLASS_SWITCHED := "voie_changee"
## Fiche du personnage mise à jour. { type, personnage: Dictionary }
const EVT_CHARACTER := "personnage"
## Inventaire mis à jour. { type, inventaire: Dictionary (voir Character.inventory_sheet) }
const EVT_INVENTORY := "inventaire"
## { type, vainqueur: int (équipe, -1 si aucune), xp: int, tours: int (durée en tours),
## combattants: Array[{ id, nom, type, palier, equipe, vivant }] (pour l'écran de fin) } ; après le passage du monde, aussi
## `butin`: Array[{ objet, nom, rarete, quantite }], `ecus`: int, `niveaux`: Array[int],
## `surcharge`: bool (le sac déborde : faire de la place avant le prochain combat) ; à plusieurs,
## `gains`: { id du joueur: { reputation, ecus, butin, paliers, caracteristiques } } (le tableau de fin de chacun) ; après une
## défaite, `reveil`: { passage: String (id de la pierre, "" sans point de résurrection), nom: String
## (nom de la pierre, ou de la carte), carte: String } (où le personnage se réveille).
const EVT_COMBAT_ENDED := "combat_fin"
## Un autre joueur arrive sur la carte (multijoueur ; jamais en solo). { type, carte: String,
## joueur: { id, nom, race, voie, palier, case: Vector2i, assis } } (voir `World.player_view`).
const EVT_PLAYER_JOINED := "joueur_arrive"
## Un autre joueur quitte la carte (multijoueur ; jamais en solo). { type, carte: String, entite: String },
## et par où, s'il marche vers une autre carte : `case`: Vector2i et `sortie`: String (direction) ou
## `porte`: true (pour le suivre).
const EVT_PLAYER_LEFT := "joueur_part"
## Un autre joueur de la carte engage un groupe : le groupe disparaît pour les autres pendant son
## combat (multijoueur ; jamais en solo). { type, carte: String, groupe: String (id), entite: String,
## case: Vector2i (les épées du combat) }. Aussi quand un joueur rejoint le combat : il disparaît de la
## carte chez les autres jusqu'à la fin du combat.
const EVT_GROUP_ENGAGED := "groupe_engage"
## Combat fini sur la carte : ses épées disparaissent pour les autres joueurs (jamais en solo).
## { type, carte: String, groupe: String (id du groupe combattu) }
const EVT_FIGHT_OVER := "combat_termine"
## Verrous d'un combat changés (`CMD_COMBAT_LOCK`) : pour toute la carte (épées). { type, carte: String,
## groupe: String, ferme: bool, spectateurs: bool }
const EVT_COMBAT_LOCK := "verrou_combat"
## Le joueur regarde un combat (l'instantané porte le combat et `spectateur`). { type, groupe: String }
const EVT_WATCH_STARTED := "spectateur_debut"
## Le joueur ne regarde plus le combat (fini, quitté, ou spectateurs interdits). { type, fini: bool }
const EVT_WATCH_ENDED := "spectateur_fin"
## Invitation dans un groupe de joueurs. { type, chef: String (id de qui invite), nom: String }
const EVT_PARTY_INVITE := "invitation_groupe"
## Invitation refusée par le joueur `nom`. { type, nom: String }
const EVT_PARTY_DECLINED := "invitation_refusee"
## Groupe de joueurs après un changement (vide : plus de groupe). { type, chef: String (id, ou ""),
## membres: Array[{ id, nom, niveau, race, voie, absent, carte, repere }] (chef en premier ; `repere` :
## celui du membre, {} sans) }. Aussi quand un membre change de carte ou de repère.
const EVT_PARTY := "groupe_joueurs"
## Message de chat relayé par le serveur, un par destinataire (`pour`), l'auteur compris.
## { type, canal: String, de: String (id de l'auteur), auteur: String (son nom), texte: String } ;
## en privé, aussi `a` (nom du destinataire).
const EVT_CHAT := "message_chat"
## Amis et ignorés, après chaque changement et quand un ami se connecte ou part. { type,
## amis: Array[{ nom, en_ligne, carte, combat, race, voie }] (en ligne, carte et combat seulement
## pour un ami qui nous compte aussi parmi les siens ; race et Voie "" tant qu'on ne l'a jamais vu
## connecté), ignores: Array[String], annonce: String (« X vient de se
## connecter. », ou "") }.
const EVT_RELATIONS := "relations"
## Signalement enregistré. { type, nom: String }
const EVT_REPORTED := "signalement_recu"
## Un joueur propose un échange (jalon M4). { type, pour, de: String (id), nom: String }
const EVT_EXCHANGE_REQUEST := "demande_echange"
## État d'un échange, à son ouverture et après chaque changement, pour chacun des deux joueurs.
## { type, pour, avec: String (id), nom: String, mien et sien: { objets: Array[{ uid, objet, quantite,
## jets }], brumes: int }, valide_moi: bool, valide_lui: bool, attente: float (secondes avant de
## pouvoir valider), erreur: String ("" sauf échange impossible au moment de conclure) }
const EVT_EXCHANGE := "echange_etat"
## Fin d'un échange ou d'une proposition. { type, pour, nom: String (l'autre joueur), raison: String
## (`Exchange.CLOSED_*` : conclu, annule, refuse, parti) } ; conclu : suivi de l'inventaire.
const EVT_EXCHANGE_CLOSED := "echange_fin"
## Un groupe n'est plus combattu sans avoir été vaincu (son joueur a perdu ou s'est déconnecté) : il
## réapparaît pour les autres joueurs de la carte (jamais en solo). { type, carte: String,
## groupe: { id, case, monstres… } (voir `World.group_view`) }
const EVT_GROUP_RELEASED := "groupe_libere"
## Instantané de ce que voit le joueur, pour la copie de l'état de son client : voir `World.snapshot`.
## En ligne, envoyé à l'entrée d'une carte et à la reconnexion.
const EVT_SNAPSHOT := "instantane"
## PV régénérés hors combat (renvoyé par `World.update`). { type, entite: String, pv: int }
const EVT_REGEN := "regeneration"
## Retour en exploration après un combat. { type, position: Vector2i, groupe_vaincu: String } ; après
## une défaite, aussi `reveil` (comme dans EVT_COMBAT_ENDED), suivi d'un EVT_MAP_CHANGED si le point
## de résurrection est sur une autre carte.
const EVT_EXPLORATION := "exploration"

# --- Portée des événements (à qui le serveur les envoie, voir `World.recipients`) ---

## Le joueur concerné seulement (inventaire, quêtes, brumes, fiche…).
const SCOPE_PERSONAL := "personnel"
## Tous les joueurs de la carte `carte` de l'événement (déplacements, groupes, ressources).
const SCOPE_MAP := "carte"
## Tous les participants du combat et ses spectateurs.
const SCOPE_COMBAT := "combat"

## Champ d'un événement personnel destiné à un autre joueur que l'auteur de la commande (id) : fin de
## combat de chaque participant, invitations, groupe.
const FIELD_FOR := "pour"
## Champ d'un événement de combat produit sans commande (temps du tour écoulé, déconnexion) : un joueur
## du combat (id), pour trouver ses participants.
const FIELD_COMBAT_OF := "combat_de"
## Événements personnels que la copie du client applique seule (sans instantané).
const SELF_APPLIED_EVENTS := [EVT_REGEN, EVT_PARTY, EVT_PARTY_INVITE, EVT_PARTY_DECLINED, EVT_CHAT, EVT_RELATIONS,
	EVT_REPORTED, EVT_EXCHANGE_REQUEST, EVT_EXCHANGE, EVT_EXCHANGE_CLOSED]
## Commandes permises pendant un échange (les autres sont refusées : REASON_IN_EXCHANGE).
const EXCHANGE_ALLOWED := [CMD_EXCHANGE, CMD_CHAT, CMD_RELATIONS, CMD_REPORT, CMD_PARTY_PIN, CMD_PARTY_INVITE,
	CMD_PARTY_ANSWER, CMD_PARTY_LEAVE, CMD_QUEST_TRACK]

## Événements visibles de toute la carte : ils ont tous un champ `carte`.
const MAP_EVENTS := [EVT_MOVED, EVT_SAT, EVT_HARVESTED, EVT_RESOURCE_RESPAWNED, EVT_GROUP_RESPAWNED, EVT_GROUP_MOVED,
	EVT_PLAYER_JOINED, EVT_PLAYER_LEFT, EVT_GROUP_ENGAGED, EVT_GROUP_RELEASED, EVT_FIGHT_OVER, EVT_COMBAT_LOCK]
## Événements d'un combat, pour tous ses participants.
const COMBAT_EVENTS := [EVT_COMBAT_STARTED, EVT_PLACED, EVT_FIGHT_BEGINS, EVT_TURN_STARTED, EVT_TURN_ENDED,
	EVT_SPELL_CAST, EVT_DAMAGE, EVT_HEAL, EVT_DIED, EVT_TELEPORTED, EVT_STATUS, EVT_STATES, EVT_ELEMENT_STATES,
	EVT_SPELL_CREATED, EVT_CHARGED, EVT_PUSHED, EVT_GLYPH, EVT_GLYPH_ENDED, EVT_TRAP, EVT_TRAP_TRIGGERED,
	EVT_TRAP_ENDED, EVT_PHASE, EVT_COMBAT_ENDED, EVT_FIGHTER_JOINED, EVT_READY, EVT_FIGHTER_AWAY, EVT_IMAGE, EVT_IMAGE_ENDED,
	EVT_DIMENSION, EVT_SUMMONED, EVT_TAMED, EVT_EMBERS, EVT_AURA, EVT_AURA_ENDED, EVT_BEACON, EVT_BEACON_ENDED, EVT_TERRAIN]


## Portée d'un événement : SCOPE_MAP, SCOPE_COMBAT ou SCOPE_PERSONAL (tout le reste, et tout
## événement adressé à un joueur par FIELD_FOR). Un déplacement en combat (EVT_MOVED sans `carte`)
## est de portée combat.
static func scope_of(event: Dictionary) -> String:
	if event.has(FIELD_FOR):
		return SCOPE_PERSONAL
	var event_type: Variant = event.get("type")
	if event_type in MAP_EVENTS:
		return SCOPE_MAP if event.has("carte") else SCOPE_COMBAT
	if event_type in COMBAT_EVENTS:
		return SCOPE_COMBAT
	return SCOPE_PERSONAL


## Vrai si un événement envoyé sans commande demande l'instantané avec lui : la copie du client ne
## sait appliquer seule que les événements de la carte et ceux de SELF_APPLIED_EVENTS.
static func needs_snapshot(event: Dictionary) -> bool:
	return scope_of(event) != SCOPE_MAP and event.get("type") not in SELF_APPLIED_EVENTS


# --- Messages du réseau (GDD § 16.5, jalon M1) ---
# Autour des commandes et des événements, la connexion distante échange ces messages (même
# enveloppe JSON : `encode`, `decode`).

## Client → serveur, à l'ouverture : { type, jeton: String } (jeton du service de comptes, ou
## « dev:Pseudo » sur un serveur de développement). Le client attend MSG_WELCOME ou MSG_ERROR.
const MSG_HELLO := "bonjour"
## Serveur → client : connexion acceptée. { type, compte: String, personnage: bool } ; sans
## personnage, le client envoie MSG_CREATE, sinon l'instantané (EVT_SNAPSHOT) suit.
const MSG_WELCOME := "bienvenue"
## Client → serveur : créer le personnage du compte. { type, nom: String, race: String, voie: String }
const MSG_CREATE := "creer_personnage"
## Client → serveur : une commande du jeu. { type, commande: Dictionary } (son `entite` est
## remplacé par le serveur d'après la session).
const MSG_COMMAND := "commande"
## Serveur → client : réponse à une MSG_COMMAND, dans l'ordre des commandes. { type,
## evenements: Array (ceux qui regardent ce joueur), instantane: Dictionary (EVT_SNAPSHOT) }
const MSG_REPLY := "reponse"
## Serveur → client : événements arrivés sans commande de ce joueur (temps qui passe, autres
## joueurs). { type, evenements: Array } ; `instantane` (EVT_SNAPSHOT) quand la copie ne sait pas les
## appliquer seule (combat d'un autre joueur du groupe, fin de combat : voir `needs_snapshot`).
const MSG_EVENTS := "evenements"
## Client → serveur : redemander l'instantané (après un événement que la copie ne sait pas appliquer).
const MSG_SNAPSHOT_REQUEST := "demander_instantane"
## Serveur → client : refus ou incident ; la connexion est fermée après. { type, raison: String,
## message: String (à montrer au joueur) }
const MSG_ERROR := "erreur"

## Raisons de MSG_ERROR.
const ERROR_VERSION := "version"
const ERROR_AUTH := "authentification"
const ERROR_NAME_TAKEN := "pseudo_pris"
const ERROR_INVALID := "message_invalide"
const ERROR_ALREADY_CONNECTED := "deja_connecte"
const ERROR_SERVER := "serveur"
const ERROR_RATE := "trop_de_messages"

# --- Raisons de refus ---

const REASON_UNKNOWN_COMMAND := "commande_inconnue"
const REASON_INVALID_COMMAND := "commande_invalide"
const REASON_UNKNOWN_ENTITY := "entite_inconnue"
const REASON_OUT_OF_MAP := "hors_carte"
const REASON_BLOCKED := "case_bloquee"
const REASON_NO_PATH := "aucun_chemin"
const REASON_ALREADY_THERE := "deja_sur_place"
const REASON_NO_EXIT := "pas_de_sortie"
const REASON_UNKNOWN_MAP := "carte_inconnue"
const REASON_NOT_ENOUGH_POINTS := "points_insuffisants"
const REASON_REPUTATION_TOO_LOW := "reputation_insuffisante"
const REASON_UNKNOWN_ITEM := "objet_inconnu"
const REASON_NOT_EQUIPPABLE := "objet_non_equipable"
const REASON_REQUIREMENTS := "conditions_non_remplies"
const REASON_ALREADY_WORN := "objet_deja_porte"
const REASON_EMPTY_SLOT := "emplacement_vide"
const REASON_ITEM_WORN := "objet_porte"
const REASON_NOT_ENOUGH_ECUS := "ecus_insuffisants"
## Voyage vers une Pierre de Passage pas encore découverte.
const REASON_PASSAGE_UNKNOWN := "pierre_inconnue"
const REASON_INVENTORY_FULL := "inventaire_plein"
## Un objet de quête ne se jette ni ne se vend.
const REASON_QUEST_ITEM := "objet_de_quete"
## Le sac déborde (butin en surplus) : pas de nouveau combat avant d'avoir fait de la place.
const REASON_INVENTORY_OVERLOADED := "inventaire_surcharge"
const REASON_TOO_FAR := "trop_loin"
const REASON_DEPLETED := "ressource_epuisee"
## Un autre joueur est en train de récolter cette ressource.
const REASON_HARVEST_TAKEN := "ressource_occupee"
const REASON_MISSING_INGREDIENTS := "ingredients_manquants"
## Forge : plus de `Forge.MAX_LINES` lignes de caractéristiques.
const REASON_TOO_MANY_LINES := "trop_de_lignes"
const REASON_NO_FREE_PLOT := "emplacements_pleins"
## Enclos : plus de place (`Paddock.places`).
const REASON_PADDOCK_FULL := "enclos_plein"
## Apprivoiser : monture qui demande un palier d'éleveur plus haut (`palier_eleveur` de son champ `monture`).
const REASON_BREEDER_TIER := "palier_eleveur"
## Mode admin : pas activé, ou mauvais mot de passe.
const REASON_NOT_ADMIN := "pas_admin"
const REASON_WRONG_PHASE := "mauvaise_phase"
## Groupe de monstres déjà en combat contre un autre joueur.
const REASON_GROUP_IN_COMBAT := "groupe_en_combat"
## Rejoindre un combat : déjà commencé (placement fini), sans case de placement libre, ou d'un joueur
## qui n'est pas de son groupe.
const REASON_COMBAT_STARTED := "combat_deja_commence"
const REASON_COMBAT_FULL := "combat_complet"
const REASON_NOT_IN_PARTY := "pas_dans_le_groupe"
## Combat fermé par celui qui l'a engagé, ou spectateurs interdits.
const REASON_COMBAT_LOCKED := "combat_ferme"
const REASON_NO_SPECTATORS := "spectateurs_interdits"
## Verrou demandé par un autre que celui qui a engagé le combat.
const REASON_NOT_FIGHT_LEADER := "pas_chef_du_combat"
## Commande d'exploration pendant qu'on regarde un combat.
const REASON_WATCHING := "spectateur"
## Groupes de joueurs.
const REASON_PARTY_FULL := "groupe_complet"
const REASON_ALREADY_IN_PARTY := "deja_en_groupe"
const REASON_NO_INVITATION := "pas_d_invitation"
const REASON_NOT_YOUR_TURN := "pas_votre_tour"
## Chat : trop de messages (EVT_REFUSED porte alors `attente`, en secondes, arrondie au-dessus).
const REASON_CHAT_FLOOD := "chat_trop_rapide"
## Chat : le destinataire d'un privé n'est pas connecté (ou n'existe pas).
const REASON_PLAYER_OFFLINE := "joueur_hors_ligne"
## Amis : liste pleine (`Relations.MAX_ENTRIES`).
const REASON_LIST_FULL := "liste_pleine"
## Signalement : ce joueur a déjà été signalé par vous il y a moins d'une heure.
const REASON_ALREADY_REPORTED := "deja_signale"
## Échange (M4) : commande impossible pendant un échange ; l'autre joueur est occupé (combat, autre
## échange) ; validation trop tôt après un changement ; offre pleine.
const REASON_IN_EXCHANGE := "en_echange"
const REASON_PLAYER_BUSY := "joueur_occupe"
const REASON_TOO_SOON := "trop_tot"
const REASON_OFFER_FULL := "offre_pleine"
const REASON_OCCUPIED := "case_occupee"
const REASON_NOT_PLACEMENT_CELL := "case_de_placement_invalide"
const REASON_NOT_ENOUGH_PM := "pm_insuffisants"
const REASON_NOT_ENOUGH_PA := "pa_insuffisants"
const REASON_NOT_ENOUGH_HP := "pv_insuffisants"
const REASON_HP_TOO_HIGH := "pv_trop_hauts"
const REASON_UNKNOWN_SPELL := "sort_inconnu"
const REASON_SPELL_LIMIT := "sort_deja_lance"
const REASON_SPELL_COOLDOWN := "sort_en_recharge"
## « Fusion arcanique » sans 3 états élémentaires, ou avec une combinaison qui n'a pas de sort.
const REASON_NO_COMBINATION := "combinaison_inconnue"
## Horloge sur une cible déjà dans l'état Manipulation du temps.
const REASON_ALREADY_MANIPULATED := "deja_manipule"
## Ombre : pas de combattant à viser, pas d'image du lanceur sur la case, retour dans les ombres impossible (vient
## d'en sortir), sortie impossible (entré par échange).
const REASON_NO_TARGET := "aucune_cible"
const REASON_NO_IMAGE := "aucune_image"
const REASON_NO_RETURN := "retour_impossible"
const REASON_DRAWN := "aspire"
## Démoniste : déjà tous ses serviteurs, pas un de ses serviteurs sur la case, aucune case embrasée dans la zone.
const REASON_TOO_MANY_SERVANTS := "trop_de_serviteurs"
const REASON_NOT_SERVANT := "pas_un_serviteur"
const REASON_NO_EMBERS := "aucune_braise"
## Paladin : la case visée n'est pas une de ses balises (ou, pour un échange, elle est occupée).
const REASON_NO_BEACON := "aucune_balise"
## Myrmidon : rien à démolir sur la case (seulement un arbre ou un rocher).
const REASON_NOT_DEMOLISHABLE := "rien_a_demolir"
## Théologue : le Bûcher vise un ennemi sans Hérésie.
const REASON_NO_HERESY := "aucune_heresie"
## Apprivoiser : cible sans `monture` (ou élite, boss), autres ennemis debout, cible à 25 % de ses PV ou plus.
const REASON_NOT_TAMABLE := "pas_apprivoisable"
const REASON_NOT_LAST := "pas_le_dernier"
const REASON_TOO_HEALTHY := "trop_vaillant"
## Chronomancien : la cible n'a pas d'horloge (Arrêt sur image) ; la cible est inamovible (Rendez-vous).
const REASON_NO_CLOCK := "aucune_horloge"
const REASON_STEADY := "inamovible"
## Rôdeur : la case est au-delà de la chaîne d'Enchaîné ; aucun piège à faire sauter.
const REASON_CHAINED := "enchaine"
const REASON_NO_TRAP := "aucun_piege"
## Sort de composition des états sans combinaison (`etats`) qu'il propose.
const REASON_INVALID_COMPOSITION := "composition_invalide"
const REASON_OUT_OF_RANGE := "hors_portee"
const REASON_NO_LINE_OF_SIGHT := "pas_de_ligne_de_vue"
const REASON_NOT_IN_LINE := "pas_en_ligne"


# --- Sérialisation JSON (réseau) ---

## Champs qui contiennent une case (`Vector2i`, écrite [x, y]), où qu'ils soient dans le message.
const CELL_FIELDS := ["case", "cible", "position", "depuis", "interrompre_a", "foyer", "centre", "midi"]
## Champs qui contiennent une liste de cases (`Array[Vector2i]`).
const CELL_LIST_FIELDS := ["chemin", "cases", "placement", "epuisees", "declencheurs"]
## Vérification des allers-retours en JSON de toutes les commandes et de tous les événements du
## noyau (activée par les tests : voir `check_round_trip`) ; les écarts trouvés y sont notés.
static var verify_json := false
static var json_mismatches: Array[String] = []


## Message en texte JSON, avec la version du protocole et son numéro d'ordre.
static func encode(message: Dictionary, number := 0) -> String:
	var wire: Dictionary = to_wire(message)
	wire["v"] = VERSION
	wire["n"] = number
	return JSON.stringify(wire)


## Message relu d'un texte JSON (sans `v` ni `n`, rangés dans `header`), ou {} s'il est illisible,
## d'une autre version du protocole, ou sans `type`. Jamais `bytes_to_var` sur ce qui vient du
## réseau : le JSON ne crée que des données.
static func decode(text: String, header := {}) -> Dictionary:
	var parsed: Variant = JSON.parse_string(text)
	if typeof(parsed) != TYPE_DICTIONARY or typeof(parsed.get("type")) != TYPE_STRING:
		return {}
	header["v"] = parsed.get("v")
	header["n"] = parsed.get("n")
	if typeof(parsed.get("v")) not in [TYPE_INT, TYPE_FLOAT] or int(parsed["v"]) != VERSION:
		return {}
	parsed.erase("v")
	parsed.erase("n")
	return from_wire(parsed)


## Valeur prête pour le JSON : cases en [x, y], clés en texte (une case en clé devient "x,y").
## Un objet n'a rien à faire dans un message : il devient `null` (et une erreur est signalée).
static func to_wire(value: Variant) -> Variant:
	match typeof(value):
		TYPE_VECTOR2I:
			return [value.x, value.y]
		TYPE_DICTIONARY:
			var result := {}
			for key: Variant in value:
				var wire_key: String = "%d,%d" % [key.x, key.y] if typeof(key) == TYPE_VECTOR2I else str(key)
				result[wire_key] = to_wire(value[key])
			return result
		TYPE_ARRAY, TYPE_PACKED_STRING_ARRAY, TYPE_PACKED_INT32_ARRAY:
			var result: Array = []
			for item: Variant in value:
				result.append(to_wire(item))
			return result
		TYPE_OBJECT:
			push_error("Protocol.to_wire : objet dans un message (%s)" % value)
			return null
		TYPE_STRING_NAME:
			return str(value)
	return value


## Valeur relue du JSON : nombres entiers redevenus `int`, cases des champs `CELL_FIELDS` et
## `CELL_LIST_FIELDS` redevenues des `Vector2i`.
static func from_wire(value: Variant, key := "") -> Variant:
	match typeof(value):
		TYPE_FLOAT:
			return int(value) if is_finite(value) and value == floorf(value) and absf(value) < 9.0e15 else value
		TYPE_DICTIONARY:
			var result := {}
			for item_key: String in value:
				result[item_key] = from_wire(value[item_key], item_key)
			return result
		TYPE_ARRAY:
			if key in CELL_FIELDS and _is_wire_cell(value):
				return Vector2i(int(value[0]), int(value[1]))
			if key in CELL_LIST_FIELDS:
				var cells: Array[Vector2i] = []
				for item: Variant in value:
					if not _is_wire_cell(item):
						return _from_wire_array(value)
					cells.append(Vector2i(int(item[0]), int(item[1])))
				return cells
			return _from_wire_array(value)
	return value


static func _from_wire_array(value: Array) -> Array:
	var result: Array = []
	for item: Variant in value:
		result.append(from_wire(item))
	return result


static func _is_wire_cell(value: Variant) -> bool:
	return typeof(value) == TYPE_ARRAY and value.size() == 2 and typeof(value[0]) in [TYPE_INT, TYPE_FLOAT] \
			and typeof(value[1]) in [TYPE_INT, TYPE_FLOAT]


## Les deux valeurs sont-elles les mêmes au JSON près (nombres comparés par leur valeur) ?
static func same(a: Variant, b: Variant) -> bool:
	if typeof(a) in [TYPE_INT, TYPE_FLOAT] and typeof(b) in [TYPE_INT, TYPE_FLOAT]:
		return is_equal_approx(float(a), float(b))
	if typeof(a) == TYPE_STRING_NAME or typeof(b) == TYPE_STRING_NAME:
		return str(a) == str(b)
	if typeof(a) == TYPE_ARRAY and typeof(b) == TYPE_VECTOR2I:
		return _is_wire_cell(a) and Vector2i(int(a[0]), int(a[1])) == b  # Case écrite [x, y] dans la commande.
	if typeof(a) == TYPE_DICTIONARY and typeof(b) == TYPE_DICTIONARY:
		if a.size() != b.size():
			return false
		for key: Variant in a:
			if not b.has(key) or not same(a[key], b[key]):
				return false
		return true
	if typeof(a) in [TYPE_ARRAY, TYPE_PACKED_STRING_ARRAY, TYPE_PACKED_INT32_ARRAY] \
			and typeof(b) in [TYPE_ARRAY, TYPE_PACKED_STRING_ARRAY, TYPE_PACKED_INT32_ARRAY]:
		if a.size() != b.size():
			return false
		for i in a.size():
			if not same(a[i], b[i]):
				return false
		return true
	return typeof(a) == typeof(b) and a == b


## Avec `verify_json`, vérifie qu'un message survit à l'aller-retour en JSON (sinon le note dans
## `json_mismatches`).
static func check_round_trip(message: Dictionary) -> void:
	if not verify_json:
		return
	var back := decode(encode(message))
	if not same(message, back):
		json_mismatches.append("%s devient %s" % [str(message).left(300), str(back).left(300)])
