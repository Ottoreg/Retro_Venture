# Retro Venture — TODO list

> Liste de travail organisée par phase (voir [GDD § 17](GDD.md#17-périmètre-par-phase)).
> Cocher `[x]` quand une tâche est terminée. Les tâches marquées **(MVP)** sont indispensables à la
> sortie de la phase ; les autres peuvent glisser à la suivante.
> Conseil : transformer chaque section en *milestone* GitHub et chaque tâche en *issue*.

---

## Phase 0 — Pré-production

### Décisions
- [x] **(MVP)** Choisir le moteur : Godot 4 ([décision 0001](decisions/0001-moteur-godot-4.md))
- [x] **(MVP)** Choisir le langage : GDScript ([décision 0002](decisions/0002-langage-gdscript.md))
- [x] **(MVP)** Format des données de contenu : JSON ([décision 0003](decisions/0003-donnees-json.md))
- [x] Taille de tuile 64×32 et résolution 1280×720 ([décision 0004](decisions/0004-grille-isometrique.md))
- [ ] Choisir la licence du code et des assets
- [ ] Fixer le nom définitif du jeu et du monde (vérification de marques)

### Dépôt et outillage
- [x] Structure du dépôt, README, GDD, TODO
- [x] **(MVP)** Initialiser le projet Godot dans `game/` (rendu Compatibility, 1280×720, lanceur de tests)
- [ ] Activer Git LFS pour les assets binaires (`.gitattributes`)
- [x] Intégration continue (GitHub Actions) : tests Godot
- [x] Export web automatique publié sur GitHub Pages (jouable dans le navigateur)
- [x] Activer GitHub Pages (Settings → Pages → Source : GitHub Actions)
- [x] Intégration continue : validation des fichiers de données (syntaxe JSON + cartes)
- [x] Créer la branche `main`
- [x] Définir `main` comme branche par défaut
- [ ] Créer les labels et milestones GitHub (phase, domaine : combat, UI, contenu, art, réseau…)
- [ ] Rédiger `CONTRIBUTING.md` (conventions de nommage, de commits, de branches)
- [ ] Créer `game/assets/CREDITS.md` (registre des assets tiers et licences)

### Design
- [ ] **(MVP)** Valider le GDD v0.1 (relecture complète)
  - [x] Règles de combat de base (§ 7) et éléments (provisoires)
  - [x] Liste des 9 races (trois par camp) et ton parodique (§ 3.6, § 4.2)
  - [x] Races de l'alpha (Humain, Gobelin, Elfe) et structure en trois camps (§ 3.4)
  - [ ] Choisir les noms de peuple des 9 races (§ 4.2)
  - [x] Concevoir les 2e et 3e passifs de chaque race (règle : 3 passifs, débloqués à la création, au 1er Compagnon et au 1er Maître, un seul actif, changé hors combat ; § 4.2)
  - [x] Coder les passifs de race (01/12/2026 : `passifs_suivants`, commande `choisir_passif`, protocole v30, onglet Race de la
    fenêtre des sorts, `tests/core/test_passifs_race.gd`)
  - [ ] Passe d'équilibrage de la puissance des passifs de race
  - [x] Nom des spécialisations opposées : **Voie Miroir** (§ 5.3)
  - [ ] Revoir les noms du monde, des Reliques et du méchant dans le ton parodique (§ 3)
  - [x] Reliques : huit bagues tenues par les Hérauts Cendrés, une par peuple ou presque (§ 3.3)
  - [ ] Nommer les régions des Géants, des Lutins (relique à réattribuer) et des Fosses de Crasse-Roc (§ 3.3, § 3.5)
  - [ ] Écrire le synopsis des actes I à III pour chaque camp (`docs/lore/`)
- [ ] Tableur d'équilibrage : courbe d'XP, formules de dégâts, PV par niveau (`docs/design/`)
- [ ] Prototype « papier » du combat (grille + pions) pour tester PA/PM et 5 sorts par classe
- [ ] Document de lore court (1 à 2 pages) : histoire, Reliques, régions (`docs/lore/`)
- [ ] Planche de références visuelles (moodboard) par région

---

## Phase 1 — Prototype jouable

Objectif : **un combat jouable de bout en bout sur une carte**.

✅ **Terminée.** Reportés : sprites animés (Phase 2, graphismes), tacle / fuite (Phase 2, combat),
durée de tour limitée (Phase 4, combat multijoueur).

### Noyau (logique indépendante de l'affichage)
- [x] **(MVP)** Modèle de grille isométrique (coordonnées, conversion écran ↔ case, voisins)
- [x] **(MVP)** Recherche de chemin A* sur grille avec cases bloquantes (8 directions en exploration, 4 en combat)
- [x] **(MVP)** Architecture commandes → noyau → événements (base du futur réseau) — `World.execute()`, `Protocol`
- [x] **(MVP)** Générateur aléatoire à graine (combats rejouables) — une graine par combat
- [x] Chargement des données de contenu depuis `game/data/` + validation (cartes, sorts, monstres, Voies)
- [x] Tests unitaires du noyau (grille, carte, monde, combat, IA) + test de bout en bout de la scène

### Exploration
- [x] **(MVP)** Afficher une carte isométrique (sol, obstacles, décor, tri par profondeur) — formes provisoires, cadre entièrement couvert de cases
- [x] **(MVP)** Déplacement au clic, aperçu du chemin au survol ; un nouveau clic en chemin change de destination (même en marche vers un combat ou une sortie)
- [x] Animation de marche (formes provisoires : sauts, jambes, orientation gauche/droite)
- [x] Changement de carte par les bords (sorties réciproques, état des groupes mémorisé par carte) — pas de caméra : chaque carte tient dans l'écran, comme dans Dofus
- [x] Deuxième carte : Brumerive — Champs de l'est
- [x] PNJ cliquables avec bulle de dialogue (Alric le berger, Grizzik le gobelin « en pause »)

### Combat
- [x] **(MVP)** Lancer un combat en cliquant sur un monstre
- [x] **(MVP)** Phase de placement (cercles bleus)
- [x] **(MVP)** Tours par initiative, PA/PM, fin de tour
- [x] **(MVP)** Sorts : portée, ligne de vue, zone, dégâts élémentaires, résistances, soins, limites et délais de relance
- [x] **(MVP)** IA de monstre simple (mêlée et distance)
- [x] **(MVP)** Conditions de victoire / défaite, écran de fin
- [x] Prévisualisation de portée et de zone au survol
- [x] Ordre de jeu affiché : frise de portraits (retours de test, lot 3)

### Contenu de test
- [x] 1 personnage Guerrier avec 4 sorts
- [x] 2 types de monstres (loup des collines, gobelin frondeur)
- [x] Assets temporaires (formes simples dessinées par le code)

---

## Phase 2 — Alpha solo (objectifs court terme)

Objectif : **10 à 15 h de jeu solo, niveaux 1 à 30 : 3 zones de départ (une par camp) + Hautepierre**,
en deux tests (décision de l'auteur) :

- **Alpha test 1 — les mécaniques.** Tout le contenu du chantier 3, puis l'**interface** et les
  **quêtes** en derniers chantiers avant le lancement. XP de combat ×3,5 (`Character.XP_RATE`) :
  tout le contenu se finit en 4 à 5 h. Pas de test de la progression.
- **Alpha test 2 — la progression.** **Refonte décidée le 29/10/2026** (GDD § 4.5) : plus de
  niveaux (personnage, armes, métiers), progression par **réputation** et **maîtrises** de classe et
  de métier, caractéristiques gagnées par la pratique et plafonnées ; sorts par rang et maîtrise,
  équilibrage race × classe, **art et son**. Lots ci-dessous (« Refonte de la progression »).

Les tâches marquées *(alpha 2)* sont reportées au second test.

### Lancement de l'alpha test 1

Tout le contenu et les systèmes MVP de l'alpha 1 sont faits (chantiers 1, 3, 4 et 6). Reste :

- [x] Version 0.6.0 « Alpha test 1 » sur l'écran d'accueil ; bouton « Donner son avis » (menu
  principal et menu pause) vers le questionnaire (`Session.FEEDBACK_URL`)
- [x] Distribution : GitHub Pages (https://ottoreg.github.io/Retro_Venture/, publié à chaque push
  sur `main`)
- [x] Guide des testeurs à jour ([GUIDE_TESTEURS.md](GUIDE_TESTEURS.md) : par où commencer,
  problèmes connus, questionnaire)
- [x] Questionnaire de référence ([FORMULAIRE_ALPHA1.md](FORMULAIRE_ALPHA1.md))
- [x] Questionnaire créé avec `docs/creer_formulaire.gs` (Apps Script) ; lien des testeurs dans
  `Session.FEEDBACK_URL` et le guide des testeurs
- [x] Lien vérifié depuis le jeu (« Donner son avis ») dans une fenêtre privée
- [ ] Passe de l'auteur dans chaque camp (tutoriel et début de l'acte I, une Voie différente à
  chaque fois) sur la version publiée
- [x] Retours de la passe de l'auteur : bulle de dialogue sous le bandeau du haut (placée sous le
  PNJ quand elle déborderait), suivi de quête plus petit et repliable, ligne de vue exigée pour 7
  sorts de monstres qui traversaient les obstacles (racines, ronces, spores, ultrason, « Ça
  tombe ! », nuée de corbeaux), garde-fou de la lecture des événements
- [x] Suite de la passe de l'auteur : catalogue des objets, monstres et sorts
  ([CATALOGUE.md](CATALOGUE.md), `game/tools/catalogue.py`) ; monstres à moins de 3 PM avec une
  menace d'au moins 7 ; éléments des dégâts rééquilibrés par zone (GDD § 8.1) ; historique du
  combat, couleurs des éléments, survol des glyphes et pièges (GDD § 14.3) ; aide des
  caractéristiques corrigée
- [x] Retours de tests, lot 1 : le jeu tourne sans le focus (temps réel rattrapé, `MapView._real_delta`),
  minicarte dans la barre du bas et suivi des quêtes dans le bandeau du haut (plus rien sur la
  zone de jeu ; minicarte 5 × 3, plus de bouton pour la replier), halo blanc sur les cases de sortie
  praticables et flèche alignée sur l'une d'elles (`GameMap.exit_cells`)
- [x] Retour de test : les états de l'Arcaniste étaient fastidieux (3 lancers de *Braise* ou
  *Frimas* par combinaison) ; un seul sort, *Composition*, ouvre une grille des 4 combinaisons
  (au-dessus du sort, ou de la souris par raccourci) et applique celle choisie (GDD § 4.3) ;
  *Créer un sort* renommé *Fusion arcanique* (choix de l'auteur ; l'id reste `arcaniste_creer_un_sort`)
- [x] Retours de l'auteur : course à × 1,4 la marche (au lieu de × 1,5) ; barre du bas 180 px (au
  lieu de 200) et plus de bandeau en haut : nom de la carte en haut de la bande gauche, messages en
  haut de la bande droite, carte posée sur la barre (plus grande sur un écran plus large que 16:9)
- [x] Gel du jeu web (vu contre Grondin, puis à la pose d'une balise du Paladin le 07/12/2026, « Invalid array length » dans
  `_glGenBuffers`) : Godot web ne réutilise jamais les numéros de tampons WebGL et chaque polygone tracé en prend à chaque
  image ; la grille et les cases, tracées une par une, les épuisaient au bout d'environ une heure. Désormais la carte et le
  fond du menu ne tracent plus qu'en primitives, traits et images, qui n'en créent aucun (`MapView._fill`, `_lines`, `_ring`)
- [ ] Inviter les testeurs (5 au moins), avec le lien du jeu et le guide
- [ ] Après le test : dépouiller les réponses, décider des ajustements d'équilibrage (ci-dessous,
  Monde) et des corrections, puis préparer l'alpha test 2

### Personnage
- [x] **(MVP)** Écran de création : race, classe, nom, aperçu et récapitulatif (couleurs selon race et Voie)
- [x] **(MVP)** 3 races jouables, une par camp : Humain (allié), Gobelin (ennemi), Elfe (neutre) — bonus, passif, sort racial (passifs : Polyvalence +10 % d'XP de métier, Œil perçant +1 portée, Chapardeur +20 prospection et +20 % de brumes)
- [x] **(MVP)** Camp porté par la race dans les données ; carte de départ par race (`carte_depart`)
- [x] Faire partir Gobelins et Elfes de leurs propres zones (Crasse-Roc et Sylvebrume)
- [x] Orc et Squelette jouables (18/11/2026) : sprites PixelLab recoloriés par Voie, départ à Crasse-Roc ; 1er passif
  et sort racial codés (valeurs validées par l'auteur) : *Peau épaisse* −10 % de dégâts de mêlée reçus, *Déjà mort*,
  *Cri de guerre* (3 PA, +10 % de dégâts aux alliés à 2 cases, 2 tours, relance 4), *Remonter les os* (2 PA, 15 % des
  PV max, relance 3) ; icônes reprises du Guerrier
- [x] Géant et Arkhé (Flamme) jouables (19/11/2026) : sprites PixelLab recoloriés par Voie (la géante a des cases de
  144 px, ses cheveux prennent aussi la couleur de la Voie), départ à Brumerive et Sylvebrume ; passif *Carrure* affiché
  sans effet, passif de l'Arkhé à définir, pas de sort racial ; création : carrousel des races façon Dofus Rétro
- [x] Géant : *Carrure* (+10 % de PV max, effet `pv_max`) et *Coup de semelle* (3 PA, contact, Acier 5-8, poussée 2,
  relance 2 ; valeurs provisoires, icône reprise de *Charge*) (19/11/2026)
- [x] Nain jouable et variantes Acier, Givre, Tempête de l'Arkhé (20/11/2026) : une race par variante (`arkhe_<élément>`,
  champ `variante_de`), choisie sous le carrousel ; Cœur élémentaire et Éruption dans l'élément de la variante ; Nain :
  *Têtu comme une mule* (remplace *Peau de pierre*) et *Fureur des profondeurs* codés le 26/11/2026 (valeurs provisoires)
- [x] Attaque en pixel art (animation `strike`, pour le corps à corps et les sorts) : orc, squelette, géant, arkhé (19/11/2026)
- [x] Attaque de l'elfe (20/11/2026, ajoutée à sa planche)
- [ ] Animations à générer par l'auteur (`assets/PROMPTS_ANIMATIONS.md`) : humain et gobelin regénérés en entier le 20/11/2026 ;
  touché, mort, assis, travailler, attente pour toutes les races ; puis les brancher
- [x] Arkhé (19/11/2026, choix de l'auteur) : *Cœur élémentaire* (+5 % de dégâts et de résistance dans l'élément de
  la variante, effet `coeur_elementaire`) et *Éruption* (3 PA, sur soi, Flamme 4-7 aux ennemis à 1 case, relance 3 ;
  icône reprise de *Feu de brousse*) ; élément à suivre la variante quand Acier, Tempête et Givre arriveront ; variantes Acier,
  Tempête et Givre de l'Arkhé à la place du choix mâle / femelle (sprites à générer, `assets/arkhes/PROMPT.md`)
- [x] 3 classes jouables : Guerrier, Rôdeur, Arcaniste (4 sorts chacune)
- [x] **(MVP)** 4e classe : **Théologue** (soigneur sacré), 4 sorts de départ (Châtiment, Imposition
  des mains, Rempart de foi, Sermon), tenue, icônes de sorts, équipement de départ (GDD § 4.3)
- [x] **(MVP)** Effet « bouclier » (absorbe des dégâts jusqu'au prochain tour) pour le Rempart de foi
- [x] Soins et boucliers ont un élément et grandissent avec sa caractéristique (plus avec
  l'Intelligence seule) ; même règle pour tous les effets chiffrés à venir (poisons, pièges…)
- [x] **(MVP)** *(alpha 2)* Compléter jusqu'à environ 10 à 12 sorts par classe, débloqués par niveau (1 à 30) : remplacé par 20 sorts par classe, tous disponibles dès le début (12/11 et 23/11/2026)
- [x] **(MVP)** Caractéristiques, points à répartir (fiche, touche C), statistiques dérivées (PV, initiative, dégâts, soins, XP)
- [x] **(MVP)** XP, montée de niveau (courbe 60·n + 20·n²)
- [x] Points de sort (avec le système des Voies) : points de maîtrise par classe (refonte, GDD § 4.5)
- [x] Vitesse d'XP de l'alpha 1 : XP de combat ×3,5 (`Character.XP_RATE`), tout le contenu en 4 à 5 h ;
  à remettre à 1.0 pour l'alpha 2
- [ ] ~~*(alpha 2)* Rendement décroissant des caractéristiques~~ (remplacé par les plafonds, GDD § 4.5)
- [x] **(MVP)** *(alpha 2)* Modèle de sort avec `voie` et `rang` (préparation du système des Voies) :
  sorti de l'alpha 1, qui teste les mécaniques et pas la progression ; fait avec les Voies et les rangs de maîtrise (`Spell.mastered`, champ `maitrise`)
- [ ] ~~Restat (objet ou PNJ)~~ (plus de remise à zéro avec la refonte, GDD § 4.5)
- [x] **Mode héros en solo** (GDD § 4.6, 04/11/2026) : jusqu'à 4 héros, un contrôlé, les autres
  invisibles sur sa case ; combat de toute l'équipe joué tour à tour ; quête « Pour l'équipe » ;
  « Donner » entre héros et receveur du butin (06/11/2026)
- [ ] Mode héros en ligne : plusieurs personnages par compte et par client (serveur, Supabase)

### Refonte de la progression (alpha 2, GDD § 4.5, décisions du 29/10/2026)

Lots 0 (conception dans le GDD), 1 (personnage, poussé sur `main` à la demande de l'auteur) et 2
(combat) faits le 29/10/2026 (détail GDD § 4.5, « Où en est la refonte »). Restent ouverts : valeur des plafonds de caractéristiques, autre source de prospection.

- [x] **Rythme des points de maîtrise de classe** (GDD § 4.5, décidé et codé le 12/11/2026) : 20 points par
  palier, 100 à Légende puis un par 1 600 sans plafond ; paliers à 1 000, 5 000, 13 000, 29 000, 61 000 (écart ×2, validé le 12/11/2026) (`Character.earned_points`, `CLASS_POINTS_PER_TIER` ;
  métiers inchangés, un par 500) ; réputation d'un monstre vaincu = 10 × palier × facteur
  (`Progression.kill_reputation`, `KILL_REPUTATION_PER_TIER`).
- [x] Vitesses mesurées avec `tools/simulation.gd` (12/11/2026, GDD § 4.5) : Légende en ~49 h.
- [ ] À réfléchir : réputation reposée. Plus tard : total pour tout maxer, points en trop.

- [x] **Lot 1. Personnage** : réputations, maîtrises et caractéristiques par activité dans
  `Character` (fin de `level`, `xp`, `XP_RATE`, points à répartir, PV par niveau) ; Chance renommée
  Perception (script, sans toucher aux « chances » de butin) ; Sagesse supprimée ; prospection sans
  Perception ; changement de classe hors combat ; sauvegarde (remise à zéro des personnages d'alpha)
  et Supabase ; protocole v8. Les scripts de production (`docs/design/`) écrivent encore `sagesse` (et `chantier3_brouillon/src/common.py` des `conditions` d'objets, refusées depuis le lot 3)
  (à convertir avant de les relancer)
- [x] **Lot 2. Combat** : facteur de difficulté (menace des monstres contre force du joueur ou du
  groupe) ; gains par sort à effet réel (selon les PA), par monstre vaincu et par coups reçus
  (Vitalité) ; plafond par combat ; rangs de maîtrise des sorts (Voie pilote : Guerrier, GDD § 4.5) ;
  sorts de rang II débloqués par réputation ; parts de groupe ; `tools/simulation.gd` (colonnes
  facteur et réputation par combat) ; bouton de maîtrise dans la fenêtre des sorts
- [x] Sorts de rang II du Guerrier (*Cri de guerre*, *Fendoir*) validés par l'auteur le 29/10/2026
  (à revoir si les tests montrent un souci)
- [ ] Régler les gains (réputation, caractéristiques, facteur) après des parties réelles
- [ ] La simulation montre 0 % de victoires pour l'Arcaniste (aussi avant le lot 2) : son IA ignore
  *Composition* et *Fusion arcanique*, donc ses sorts créés ; à traiter pour que la simulation
  mesure ses gains
- [x] **Lot 3. Objets et monde** : fin des conditions de niveau des objets (le niveau devient un
  palier) ; panoplies 15 / 30 rééquilibrées ; lignes de Sagesse converties (objets, ressources,
  montures, races Humain et Squelette) ; menace des monstres affichée ; zones et carte du monde.
  Demandes de l'auteur ajoutées : plafond 300 par caractéristique, plus de bonus de caractéristiques
  de race ni d'équipement de départ ; Semi-homme et Lutin (Phase 3) : esquive des retraits PA/PM
  et fuite (+10 % finaux) à la place de la prospection
- [x] **Dès que possible** (demande de l'auteur, 29/10/2026 ; fait le 10/11/2026 sur `dev`, valeurs provisoires) : esquive des retraits de PA/PM et tacle /
  fuite (GDD § 7) ; elles manquent aux heures 3 h, 4 h et 9 h de l'Horloge du Chronomancien (sans
  effet en attendant, GDD § 4.3) et au Semi-homme et au Lutin (Phase 3, passifs en +10 % finaux)
- [x] Lot 4 : le passif des Humains (+10 % d'XP de métier) devient +10 % de réputation de métier
- [x] **Lot 4. Métiers** (02/11/2026, GDD § 10.2) : récolte ouverte ; réputation et maîtrise de métier
  (compétences Abondance, Œil exercé, Célérité, Précision : qualité, jamais d'échec) ; gains selon la difficulté
  du palier ; protocole v11
- [x] Nouvelle activité par palier de réputation de métier : tranché le 10/11/2026 par l'auteur, les métiers
  restent tous ouverts dès le début
- [x] **Lot 5. Quêtes et maîtres** (10/11/2026, sur `dev`) : condition de niveau des quêtes supprimée (aussi des
  scripts `produire_lot*.py`) ; un maître des Voies dans chaque village de départ et à Hautepierre (réputation,
  maîtrise, caractéristiques, changement de classe) ; forgerons, maîtres de métier, qui expliquent aussi la
  réputation de métier et l'infusion ; métiers tous ouverts (choix par défaut, à confirmer par l'auteur)
- [x] **Lot 6. Interface et documents** (03/12/2026, GDD § 4.5) : fiche, grimoire (maîtrises), métiers, artisanat,
  infobulles, carte du monde ; catalogue, guide des testeurs, `game/data/README.md`
- [ ] **À trancher** : presque aucun objet prédéfini, tout l'équipement créé par les joueurs à partir de
  ressources à statistiques, meilleurs jets pour les maîtres (piste du 01/11/2026, GDD § 10.4)
- [ ] **Plus tard** : chefs-d'œuvre redéfinis par la maîtrise (GDD § 10.4) ; les cinq autres Voies
  après la Voie pilote

### Combat
- [x] **(MVP)** Éléments composés **Sacré** (Force + Intelligence ; résistance (Acier + Flamme) / 2 + Sacré)
  et **Impie** (Agilité + Chance ; résistance (Tempête + Givre) / 2 + Impie), sorts et résistances ;
  premières armes : Masse bénite (Sacré), Dague du Mauvais Œil (Impie)
- [x] **(MVP)** Statistique **Dommages** : +X dégâts bruts à chaque ligne de dégâts de tout sort ou
  arme, sans élément ni résistance, pas sur les soins ; portée par les objets (Chevalière du
  Cogneur), affichée dans la fiche
- [ ] Sorts de Voie sacrés et impies (avec les nouvelles Voies)
- [x] **Épines** (brutes et élémentaires, fixes et %), **réduction de dégâts fixe**, **dégâts spectraux** et
  **dévastateurs** (conception validée le 03/11/2026, GDD § 4.4) : statistiques et lignes de forge (10/11/2026, sur `dev`)
- [ ] Monstres qui introduisent les épines, la réduction fixe, les dégâts spectraux et dévastateurs, le tacle et les
  retraits, et ressources de forge qui les portent (au choix de l'auteur, avec sa revue du butin)
- [x] **Chronomancien, Voie Impie**, jouable dans l'alpha 1 (29/10/2026, GDD § 4.3) : effets
  `horloge` (cadran de 12 heures vu à l'écran, état Manipulation du temps), `decalage_horaire`
  (échange de place, obstacle sauté), état `insoignable`, caractéristique `degats_infliges` ; 6 sorts,
  heures écrites sur la glyphe, aperçu de la case d'arrivée ; protocole v9
- [x] Chronomancien : effets de 3 h, 4 h et 9 h (avec l'esquive et le tacle, 10/11/2026 sur `dev`)
- [x] Chronomancien complet (23/11/2026, GDD § 4.3, 22 propositions validées telles quelles) : 4 sorts Impie de plus,
  Voie Givre (pulsions, retours à une case passée, envoi dans le futur, Écho du passé, Cristal du temps), passif
  Temps volé, rangs 3 et 5 réécrits ; protocole v23
- [ ] Chronomancien : équilibrage après les tests de l'auteur ; planches PixelLab (violet impie, bleu givre) ; IA si un
  monstre joue ces mécaniques
- [x] **(MVP)** Effets : soin, bouclier, téléportation, bonus/malus temporaires (caractéristiques, PA,
  PM, portée, Dommages, % Critique, résistances), poisons, poussée (avec dégâts de choc) et attirance
  (GDD § 7.4)
- [x] **(MVP)** Glyphes (effets au début du tour de qui est dessus) et pièges invisibles pour
  l'adversaire (déclenchés en entrant sur la case) ; Cercle de sève de l'Arbre millénaire,
  Chausse-trape du Frondeur vétéran
- [ ] États spéciaux (*Enraciné*, *Invisible*, *Porté*…) et invocations : Enraciné, Invisible et invocations (Démoniste) faits ; reste *Porté*
- [x] **(MVP)** Cases de placement **prédéfinies par carte**, façon Dofus (GDD § 7.1) : calque
  `placement` (`j` joueurs, `m` monstres), obligatoire sur les cartes à groupes ; le combat démarre
  sur ces cases quel que soit l'endroit où le groupe est engagé (l'ancien placement près du groupe
  est supprimé) ; calques des 7 cartes existantes, outil `tools/placement.py` pour les proposer
- [x] Côté de départ tiré au sort à chaque combat : une fois sur deux, joueurs et monstres
  échangent leurs cases (`World._create_combat`, aussi dans `tools/simulation.gd`)
- [ ] Afficher aussi les cases de départ des monstres (en rouge) pendant le placement, comme Dofus
- [ ] Zones de départ tirées au hasard à chaque combat (disposition distance ou corps à corps, forme de chaque
  zone) : conception à valider, `docs/design/placement/zones_de_depart.md` (25/11/2026)
- [x] **(MVP)** Coups critiques (5 % par défaut par sort, bonus « % Critique » d'équipement, × 1,5)
- [x] **(MVP)** Groupes de 1 à 3 monstres (limite de l'alpha), d'espèces mélangées, tous visibles sur
  la carte ; composition fixe ou tirée au sort à chaque apparition
- [x] Petit (1 à 2), moyen (3 à 4) et grand groupe (5 à 6) sur chaque carte à monstres hors donjons
  (25/11/2026, `docs/design/groupes/tailles.py`, 6 au plus) ; équilibrage des grands groupes après les tests
- [ ] Groupes plus grands (jusqu'à 8) une fois l'équilibrage fait
- [x] **(MVP)** IA : sorts notés sur chaque cible (dégâts, soins, bonus/malus, glyphes, pièges) ;
  comportements `distance` (frondeurs) et `soutien`
- [x] Tacle / fuite (réglage `Combat.TACKLE`, 10/11/2026 sur `dev`)
- [ ] Monstres agressifs (engagent le combat à proximité)
- [ ] Combats d'essai façon Kanojedo de Dofus (GDD § 7.5) : niveau, caractéristiques, sorts et
  équipement au choix, mannequins et monstres déjà rencontrés, aucune récompense, tableau des dégâts
  par sort ; après l'alpha test 1, utile pour l'alpha test 2
- [ ] Réfléchir au mana à la place des PA (GDD § 7.7, 1 PA = 20 mana, 120 au départ) : **non validé**, après les retours de l'alpha test 1.
- [ ] Défis façon idoles de Dofus (GDD § 7.6) : Fétiches qui renforcent les monstres (jamais de
  malus ni de contrainte sur le joueur), score de difficulté → bonus d'XP et de prospection
  plafonné ; après l'alpha test 1
- [x] Mini-boss de fin de région avec script par phases (`boss` et `phases` dans les données ; soin
  interdit au changement de phase) : Krasbouk, Balourd des Abîmes, Mère-Toile et Grondin
  (réapparition en 60 s au plus pendant l'alpha)

### Monstres et butin
- [x] **(MVP)** Monstres répartis sur les 4 zones, dont des PNJ combattants de chaque camp (miliciens
  de Hautepierre, bûcherons de Brumerive, gobelins) : 50 monstres (familles, élites, mini-boss,
  variantes, Grondin, Souverain Cendré)
- [x] **(MVP)** Paliers de niveau dans chaque zone de départ : 1–3, 4–6, 7–9 et 10–12 dans chacune,
  asymétriques entre zones (GDD § 3.5)
- [x] **(MVP)** Niveau variable dans une famille : tiré à l'apparition dans la tranche du palier, avec
  des poids par famille (rat des galeries surtout 1, un peu 2, parfois 3 ; grouilleur l'inverse) ;
  élites à niveau fixe ; niveau sauvegardé avec le groupe et affiché dans la bulle (GDD § 3.5, § 8.1)
- [x] **(MVP)** Caractéristiques selon le niveau (PV, Force, Intelligence, Chance, Agilité,
  résistances, XP) ; butin indépendant du niveau ; PA et PM fixes pour toute la famille, sauf
  exception déclarée dans ses données
- [x] Niveaux variables pour les familles de toutes les zones (avec leurs paliers)
- [x] Paliers de monstres (11/11/2026, demande de l'auteur, GDD § 8.1) : plus de niveau de monstre, `palier` 1 à 5
  comme la forge, stats fixes (niveau moyen de l'ancienne tranche), difficulté en paliers ; ressources passées
  aussi en paliers le même jour (forge : valeur = palier × poids, révélation et réputation par palier) ; objets,
  plans, récolte et quêtes gardent leur niveau
- [x] Deux types de monstres par zone de départ, avec deux attaques et un butin propre chacun
- [x] **(MVP)** Tables de butin, prospection (sans seuil), raretés (couleurs), brumes
- [x] Limite de butin par monstre partagée entre les joueurs (quantité max de la ligne), tirage du
  plus prospecteur au moins prospecteur (prêt pour le groupe)
- [x] **(MVP)** Écran de butin en fin de combat (récap non bloquant : le combat se termine d'abord, une seconde après le dernier coup pour voir la perte de vie ; retour de test)
- [x] Écran de fin en tableau façon Dofus Rétro (Gagnants / Perdants, jauge d'XP, durée)
- [x] **(MVP)** Réapparition des groupes vaincus (2 à 3 minutes, réglable par groupe ; sauvegardée)
- [x] Groupes qui se promènent sur la carte (quelques pas toutes les 8 à 20 s, à 3 cases au plus de
  leur origine, jamais sur le joueur, une porte, un bord de sortie ou derrière un bâtiment)
- [x] Un monstre élite par famille (Loup alpha, Frondeur vétéran, Rat-roi, Grouilleur ancestral,
  Grand cerf de la Lisière, Arbre millénaire) : plus grand, plus fort, butin rare plus fréquent
- [x] Apparition des élites : tentative toutes les 5 à 6 min de jeu (temps global), sur une carte au
  hasard de leur famille, nouveau groupe ou remplacement d'un monstre s'il y a 3 groupes ; une seule
  en vie par espèce ; ancienneté (losanges puis couronne, +10 % de butin par rang, 10 rangs) ;
  sauvegardées
- [ ] Ancienneté des élites : passer d'un rang par minute (tests) à un rang par heure
- [x] Variantes Corrompues : loup cendreux, grouilleur de braise, arbre calciné (Hautepierre, et
  dans le repaire de chaque mini-boss une fois vaincu)

### Équipement et inventaire
- [x] **(MVP)** Inventaire (ressources empilées, équipements) limité à 60 places ; fenêtre (touche I)
- [x] Sac plein : le butin de combat entre quand même, en surplus ; plus de combat tant qu'on n'a pas
  fait de la place (message à la fin du combat, dans l'inventaire et au clic sur un groupe)
- [x] Objets de quête dans l'inventaire (type `quete`, ni vendus ni jetables)
- [x] **(MVP)** Équipement : arme, coiffe, cape, amulette, 2 anneaux, ceinture, bottes ; équipement de départ par Voie
- [x] **(MVP)** Conditions d'équipement (niveau, caractéristiques ; pas deux objets identiques)
- [x] **(MVP)** Armes utilisables en combat (attaque de l'arme dans la barre de sorts)
- [x] Jets aléatoires de statistiques
- [x] Plus d'objets pour couvrir les niveaux 1 à 30 (217 équipements, 66 ressources, 6 objets de
  quête)
- [x] **(MVP alpha test)** Système de panoplies : bonus de panoplie qui grandit avec le nombre de
  pièces équipées, affiché dans l'inventaire et chez le marchand (pièces portées / palier actif)
- [x] **(MVP alpha test)** Six panoplies élémentaires de 6 pièces (coiffe, cape, amulette, anneau,
  ceinture, bottes) : Acier, Flamme, Givre, Tempête, Sacré, Impie (GDD § 9.3)
- [x] **(MVP alpha test)** Panoplie Initiative et Dommages (3 pièces) et panoplie Prospection
  (3 pièces), à mélanger avec une panoplie élémentaire incomplète
- [x] Panoplies élémentaires de niveau 15 et 30 : 6 + 6, de 7 pièces (l'arme comprise), au bonus
  complet de +1 PA, +1 PM, +1 Portée, +100 (niveau 15) et +2 PA, +1 PM, +2 Portée, +200 (niveau 30) ;
  amulettes à 1 PA, bottes de niveau 30 à 1 PM ; butin de monstres de leur niveau (GDD § 9.3,
  `docs/design/panoplies_15_30/produire.py`)
- [ ] Équilibrer les panoplies après les retours de test (prix, niveau, paliers)
- [x] **Équipement réduit aux panoplies** (02/11/2026, demande de l'auteur) : les 91 équipements
  hors panoplies supprimés (trophées de boss compris), avec leur butin, leurs dessins et les recettes
  du forgeron ; les récompenses de quêtes deviennent des plans de forge (`docs/design/forge/produire.py`)
- [ ] Équipement visible sur le personnage (coiffe, cape, arme)
- [ ] Objet parodique : **Cape en peau d'ananas** (« la peau d'ananas résiste à une bille d'acier
  chauffée à 1000 °C » : l'armure anti-dragon). Pas terrible en caractéristiques, mais **beaucoup de
  résistance Flamme** : l'objet à sortir contre la Cendre, le Souverain Cendré et les variantes
  corrompues. Demande des bonus de résistance sur l'équipement (aujourd'hui seulement les
  caractéristiques) ; recette ou butin à définir (GDD § 9.2)
- [x] Marchands PNJ (achat / vente) : Barlimon (Brumerive), Zogrub (Crasse-Roc) et Lindorë (Sylvebrume) vendent tous les objets, prix selon la rareté, revente à 25 % (équipement : les panoplies seulement depuis le 02/11/2026, plus les ressources et des plans de forge)
- [x] Coffre personnel dans la maison du joueur (100 places, sauvegardé)
- [ ] Banque

### Métiers
- [x] **(MVP)** Système de métier générique (niveau 1 à 100, XP, recettes) ; métiers sur la fiche du personnage
- [x] **(MVP)** Bûcheron : frêne et chêne, repousse en 1 à 2 minutes
- [x] Bûcheron : if (niv. 8), hêtre (niv. 15), malorme (niv. 22) — lot Métiers
- [x] **(MVP)** Mineur : cuivre et fer, repousse en 1 à 2 minutes
- [x] Mineur : étain (niv. 8), argent (niv. 15), obsidienne (niv. 22) — lot Métiers
- [x] **(MVP)** Forgeron : atelier (Célébrimbert à Brumerive, Krogma à Crasse-Roc, Aelthar à Sylvebrume), interface de fabrication, 10 recettes
- [x] Forgeron : 23 recettes (13 de plus avec le lot Métiers, qui demandent des butins de
  plusieurs zones)
- [x] Ressources de monstres utilisées dans les recettes (peau et croc de loup)
- [x] **Forge personnalisée** (02/11/2026, demande de l'auteur, GDD § 10.4 « Forge personnalisée ») :
  enclume `&` dans les trois maisons, forgerons qui l'indiquent et l'expliquent (`explication` des
  PNJ) ; type d'objet (6 emplacements, 6 formes d'armes), matières obligatoires, 6 ressources au
  plus, une caractéristique par ressource de monstre selon son palier (PA, PM, Portée à 1, très
  rares), aperçu (lignes, jets, palier), nom fait de mots proposés, signature de l'artisan ;
  caractéristiques cachées sans réputation d'artisan, lues jusqu'au palier de la réputation de forgeron (lot 4) ;
  plans en récompense de 25 quêtes et 11 vendus par les marchands (`core/items/forge.gd`,
  `client/ui/forge_window.gd`, commande `forger`, protocole v10)
- [x] **Fenêtre de l'enclume refaite** (03/11/2026, demande de l'auteur, sur `main`) : sac en icônes à
  gauche, clic ou glisser vers 8 cases de recette en bas au centre (8 ressources différentes au plus,
  quantité libre), molette sans effet, choix du nom réparé (l'adjectif suit le genre du nom, « — »
  reste choisi ; adjectifs proposés même pour les caractéristiques cachées, pour deviner l'objet) ;
  élément d'attaque des armes forgées selon leur caractéristique élémentaire la plus forte, Sacré ou Impie
  si les deux caractéristiques du composé sont à 10 % près (`Forge.scaled_attack`) ; minerais et bois
  récoltés élémentaires, leurs rares en dommages / résistance de l'élément, chanvre Initiative, lin
  Prospection, rares +1 Portée (`docs/design/forge/matieres.py`) ; lignes `dommages_<élément>` et
  `resistance_<élément>` ; 9e case : feuille de papier → « Patron de <nom> » (cliquable pour remplir la recette) ;
  Ctrl + clic pour toute une quantité ; tissus de monstres retirés du tissu ; résistance d'équipement des joueurs plafonnée à 60 % ;
  caractéristiques détaillées (bouton « Détails » de la fiche)
- [ ] Feuille de papier faite par l'agriculteur (artisanat à créer ; vendue par les marchands en attendant) ;
  deux adjectifs d'une même caractéristique permis, jamais deux fois le même (`Forge.name_of`), jet obtenu affiché à droite (`jets`, `bonus` et `palier` dans l'événement `fabrication`)
- [ ] **Plus tard (après la forge, demande de l'auteur)** : un **maître par catégorie d'équipement**,
  qui donne des plans par des quêtes : armurier (toutes les armes et les armures), tailleur (tous
  les tissus : capes, coiffes), cordonnier (tous les cuirs : bottes, ceintures)… (GDD § 10.4)
- [x] **Panoplies d'objets forgés** (conception de l'auteur du 09/11/2026, codées le 11/11/2026 sur `dev`, GDD § 10.4) :
  jusqu'à 3 mots clés par nom (`Forge.keywords`), mots de famille et de zone à la majorité des cases, barème validé
  (30 points de score par palier, adjectifs 25, boss × 1,5), 11 ressources partagées séparées (`docs/design/forge/panoplies.py`)
- [ ] Panoplies d'objets forgés : valider les choix provisoires (tendances des zones, statistiques des adjectifs,
  mots de famille, palier = objet le plus faible, PA/PM/Portée → Dommages) ; donjons et zones de chasse de guilde
  quand ils existeront
- [ ] Équilibrer la forge après les retours de test (valeurs par palier, 8 ressources différentes, part du jet,
  dégâts des armes) ; dessins des objets forgés par type et par matière
- [ ] **Grigris** (idée de l'auteur du 06/12/2026, GDD § 10.4) : butin aux effets choisis par le design, attaché à une
  pièce d'équipement façon châsse (100 %, retirable), par palier, poids limité par pièce et sur tout l'équipement ; chiffres à valider
- [x] Passif humain : +10 % d'XP de métier
- [x] Ressources rares de récolte : 1 % par récolte, un exemplaire à la place de la récolte normale
  (`rare` dans les données, `Profession.RARE_CHANCE`) ; 10 ressources rares et 6 recettes améliorées
  (`docs/design/chantier3_brouillon/src/ressources_rares.py`)
- [x] Métiers de récolte agriculteur, herboriste, pêcheur (02/11/2026, cinq paliers, trois cartes autour de Hautepierre, coins de pêche ; GDD § 10.3) : une ressource rare par ressource, même règle
- [ ] Animation de récolte (durée fixe, outil en main)

### Quêtes
- [x] **(MVP)** Conception du chantier 6 ([docs/design/chantier6_quetes.md](design/chantier6_quetes.md)) :
  système, 3 tutoriels, actes I et II par camp, début de l'acte III, 15 secondaires ; production
  en 4 lots (`docs/design/chantier6/produire_lot<n>.py`)
  - [x] Lot 1, **système** : `core/quests/` (`Quest`, `QuestLog`, `QuestBook`), 8 types
    d'objectifs, butin et objets de quête, conditions de camp, XP en combats de référence,
    sauvegarde ; marques `!`/`?` des PNJ, proposition (Accepter / Plus tard), journal (Q), suivi
    sous la minicarte
  - [x] Lot 2, **tutoriels et acte I** : 15 quêtes, 2 PNJ (bourgmestre Pansu, Père Pomponne),
    5 objets et leurs icônes
  - [x] Lot 3, **secondaires des zones de départ** (15 quêtes, 5 par zone, ouvertes à tous les
    camps après n'importe quel tutoriel)
  - [x] Lot 4, **acte II et début de l'acte III** (11 quêtes : 3 par camp à Hautepierre, puis le
    Conseil des Peuples Libres et la Brèche, communs), 8 objets et leurs icônes
  - [x] Lot 5, **secondaires de Hautepierre** (3 quêtes : La relève, La recette du troll,
    Authentiques fausses reliques ; `produire_lot5.py`) et **repère automatique de l'objectif
    suivi** (épingle jaune sur la carte du monde et la minicarte, `QuestLinks.objective_pin`,
    `QuestBook.objective_maps`)
- [x] **(MVP)** Moteur de quêtes : étapes, objectifs (parler, vaincre, récolter, apporter, aller à), récompenses
- [x] **(MVP)** Journal de quêtes et suivi de l'objectif courant
- [x] **(MVP)** Icônes `!` / `?` sur les PNJ
- [x] **(MVP)** Système de dialogues (simple : proposition, en cours, objectif, fin ; l'arbre ramifié
  attendra le § 11.2 du GDD)
- [x] **(MVP)** Tutoriel par camp (déplacement, combat, équipement, métier)
- [x] **(MVP)** Conditions de quête par camp et par acte de la quête principale
- [x] Environ 15 quêtes secondaires (15, lot 3 du chantier 6)
- [x] Quête principale : actes I et II (une chaîne par camp), début de l'acte III à Hautepierre
- [ ] Réputation simple par camp (si les quêtes de l'acte I le demandent)

### Monde
- [x] Grandes Plaines : 15 cartes de steppe de plus au sud-ouest de Hautepierre (24/11/2026,
  `docs/design/grandes_plaines/plaines.py`) : relief, eau, récolte, sans monstres ni PNJ ; reste à peupler (ampas, monstres, PNJ)
- [ ] Ampas, élevage et montures : 7 lots préparés le 24/11/2026 ([etapes.md](design/elevage/etapes.md)), décisions de valeurs à prendre avant
  - [x] Lot 1 : les 8 ampas et leurs élites dans les Grandes Plaines (24/11/2026, `docs/design/grandes_plaines/ampas.py`), valeurs provisoires
  - [x] Lot 2 : métier d'Éleveur (compétences Apprivoisement et Dressage), Maître Plumard aux Courses d'Ampas, licol (24/11/2026)
  - [x] Lot 3 : Apprivoiser en combat avec un licol, monture sauvage dans l'inventaire (25/11/2026), valeurs provisoires
  - [x] Lot 4 : l'enclos (Gaspard aux Courses d'Ampas), dressage en temps réel, objets d'élevage, monture dressée, fumier (01/12/2026), valeurs provisoires
  - [x] Lot 5 : la monture portée (nature, paliers, énergie, bonus, course × 1,8, fenêtre) (01/12/2026), valeurs provisoires
  - [x] Lot 6 : loup, cerf, grouilleur et olifant (Vétéran) apprivoisables (01/12/2026)
  - [ ] Lot 7 : robes, reproduction et chef-d'œuvre ; dessins du cavalier monté
- [x] **(MVP)** Conception du contenu du chantier 3 ([docs/design/chantier3_brouillon](design/chantier3_brouillon/)) :
  **entièrement validée par l'auteur** (mini-boss révisés compris : réapparition en 60 s au plus,
  phases de profils différents selon le thème, plus de soin en phase). Durée réglée par l'XP ×3,5
  de l'alpha 1 (tout le contenu en 4 à 5 h)
- [x] **(MVP)** Production du chantier 3 par lots (4 zones, puis variantes et métiers) : chaque
  nouvelle carte à groupes reçoit son calque de placement. Outils : `src/produire.py <lot>`
  (monstres, sorts, objets, fragment de manifeste), `src/cartes.py` et `src/plans_<lot>.py` (plans)
  - [x] Lot **Brumerive** : 8 nouvelles cartes (et retouches des 2 existantes), 11 monstres dont
    Krasbouk, 14 sorts, 13 objets et leurs icônes, fourche, hache, casque ; objets hors boutique
    (`"boutique": false`)
  - [x] Lot **Crasse-Roc** : 8 nouvelles cartes (et retouches des 2 existantes), 11 monstres dont
    le Balourd des Abîmes, 14 sorts, 13 objets et leurs icônes, dessins de la vampipistrelle et du
    Balourd, palette « forges » (lave)
  - [x] Lot **Sylvebrume** : 7 nouvelles cartes (et retouches des 2 existantes), 11 monstres dont
    la Mère-Toile, 11 sorts, 13 objets et leurs icônes, dessins de la morille et de l'araignée
  - [x] Lot **Hautepierre, première moitié** : les 19 cartes (ville, routes, cartes cendrées, la
    Brèche) avec leur calque de placement, la Pierre de Passage de la Grand-Place (20 brumes), les 3
    portes vers les zones de départ, palettes « hautepierre » et « cendree »
  - [x] Lot **Hautepierre, seconde moitié** : groupes et PNJ des 19 cartes (marchande, forgeron,
    personnages de la Citadelle…), 13 monstres (6 familles, leurs élites, Grondin), 23 sorts, 35
    objets et leurs icônes ; dessins du corbac, de la gargouille, de l'olifant, de Grondin, du troll
    (tête, assemblage), de la massue et de la capuche
  - [x] Lot **Variantes** (avancé pour Hautepierre) : loup cendreux, grouilleur de braise, arbre
    calciné (`"corrompu": true`, `"base"`, sans élite), 3 sorts, 4 objets et leurs icônes
  - [x] Dessins des décors de la ville : Tour Blanche, temple, tours de garde (portes, Vigie,
    horloge), fontaine et étals de la Grand-Place, Arbre Blanc, poteaux indicateurs aux 6 portes
    entre la ville et les zones de départ (`src/decors_ville.py`)
  - [x] Apparition des variantes corrompues après le mini-boss de leur zone : groupes
    `"apres_boss"` (un par repaire de mini-boss, la variante avec sa base), débloqués pour de bon
    à la première victoire contre le boss (`World.defeated_bosses`, sauvegardé)
  - [x] Intégration : combats simulés sur chaque groupe de chaque carte, pour les 4 Voies
    (`game/tools/simulation.gd`, rapport `docs/design/simulation_combats.md`). Le joueur est joué
    par l'IA des monstres, à leur niveau, équipement modélisé comme dans `balance.py`
  - [ ] **Ajustements d'équilibrage, après l'alpha test 1** (décision de l'auteur : attendre les
    retours des vrais joueurs ; constats de la simulation, IA contre IA, à confirmer en jeu) :
    - mini-boss au niveau 12 en solo : Krasbouk battu par l'arcaniste et le théologue seulement
      (guerrier 30 %, rôdeur 0 %), Mère-Toile par le théologue seulement, Balourd jamais par le
      rôdeur (et il retire ~50 % des PV aux autres) ;
    - Cendrillons (soutien qui fuit et se soigne) : combats de 30 à 80 tours ;
    - rôdeur le plus faible (20 à 70 % de victoires contre les arbres, bûcherons, briseurs) ;
      théologue très lent (2 à 3 fois plus de tours) mais presque intouchable, et sans sort de
      2 PA il ne vient pas à bout d'un milicien qui lève son bouclier (le gobelin, grâce à Coup
      bas, y arrive) ;
    - [x] monstres à moins de 3 PM : menace (PM + portée) portée à 7 au moins (GDD § 8.1) :
      Racines, Pluie de cendres, Ronces à 6 cases ; Spores, Nuage de rancune à 5 ;
    - [x] éléments des dégâts rééquilibrés (l'Acier faisait 74 % des monstres, 87 % de Brumerive) :
      un élément dominant par zone (GDD § 8.1), Acier 33 % du jeu, relevé dans le catalogue ;
    - monstres trop doux pour leur palier (moins d'un quart des PV de référence perdus) : rats,
      morilles, détrousseurs, gargouilles, olifants (mêlée seule, repoussés par leur propre charge) ;
    - durée : les combats durent 2 à 4 fois les tours du modèle (approche depuis les cases de
      placement comprise) ; à reporter dans `balance.py` (minutes par combat) pour garder 4 à 5 h
  - [x] Lot **Métiers** : 6 ressources de récolte (nœuds recolorés, sans nouveau dessin), posées sur
    31 cartes sans couper de chemin, 13 recettes de forgeron, 16 objets et leurs icônes
  - [x] Ressources de récolte rééquilibrées : minerais (cuivre, fer, étain) à Sylvebrume, bois
    (frêne, chêne, if) à Crasse-Roc, pour que chaque zone de départ serve les deux métiers de récolte
    (`src/recolte_zones.py`)
- [x] **(MVP)** Zone de départ humaine : Collines de Brumerive — 10 cartes + la maison (lot Brumerive)
- [x] **(MVP)** Zone de départ gobeline : Galeries de Crasse-Roc — 10 cartes + la maison (lot Crasse-Roc)
- [x] **(MVP)** Zone de départ elfe : Lisière de Sylvebrume — 9 cartes + la maison (lot Sylvebrume)
- [x] Carte d'élite de test : Trône de Cendre (Marches Cendrées), le Souverain Cendré, accessible par la Pierre de Passage
- [x] Chaque race démarre dans sa zone (humains à Brumerive, gobelins à Crasse-Roc, elfes à Sylvebrume)
- [x] **(MVP)** Zone commune : Hautepierre et environs — 19 cartes, ville, monstres, Grondin
- [ ] Villes hostiles aux autres camps avant l'acte III (gardes PNJ agressifs)
- [x] **(MVP)** Sauvegarde / chargement automatique (personnage, carte, position, groupes restants avec
  leur composition et leur place, groupes vaincus) dans `user://`
- [x] Export / import de la sauvegarde solo depuis le menu principal (17/11/2026, demande de l'auteur) :
  image PNG chiffrée, 3 octets par pixel (`SaveGame.to_png`, `from_png`)
- [x] Pierres de Passage : une sur la 1re carte de chaque zone, voyage de l'une à l'autre
  (les zones ne sont pas reliées autrement pour l'instant)
- [x] Pierres de Passage à découvrir (en touchant la pierre), voyage payant (10 brumes vers une zone de
  départ ; `prix` et `toujours_connue` dans les données), prix et pierres inconnues dans la fenêtre
- [x] Phase de test : toutes les Pierres de Passage connues dès le début (`World.ALL_PASSAGES_KNOWN`),
  tant que les zones ne sont pas reliées à pied
- [ ] Remettre la découverte des pierres (`ALL_PASSAGES_KNOWN` à false) quand les zones seront reliées
- [x] Mode admin pour tester vite (11/11/2026, sur `dev`) : options → « Mode admin », mot de passe 1234 ; objets,
  brumes, réputation et points de métier et de classe (commande `admin`, `AdminWindow`), téléportation par double-clic
  sur la minicarte
- [ ] Retirer le mode admin (ou le réserver aux comptes d'équipe, mot de passe hors du code) avant la sortie
- [ ] Pierres de Passage dans d'autres zones (Hautepierre…), prix selon la distance
- [x] Carte du monde et minicarte : touche M (ou bouton du bandeau, ou clic sur la minicarte), un
  onglet par zone, cartes en grille d'après leurs coordonnées (`<zone>_<x>_<y>`), **tout le monde
  montré dès le début** comme dans Dofus (nombre de cartes visitées par zone), Pierres de Passage ;
  minicarte façon Dofus Rétro : la carte du monde en réduit, 5 × 5 cartes autour de la carte
  actuelle (nom au survol, repliable)
- [x] Carte du monde d'un seul tenant (demande de l'auteur, 27/10/2026) : toutes les zones sur un
  panneau, collées par leurs portes (Hautepierre au milieu, `WorldMapLayout.ZONE_ORIGINS`), cases
  toujours de la forme d'une carte (Hautepierre n'est plus écrasée), molette (6 zooms,
  `Options.world_map_zoom`) et glisser, un bouton par zone ; la minicarte passe d'une zone à l'autre
- [x] Point de résurrection : la dernière Pierre de Passage touchée (au départ, celle de la zone de
  départ) ; après une défaite, réveil à côté d'elle avec 1 PV, même sur une autre carte
- [ ] Point de résurrection aux temples
- [x] Portes entre cartes (`+` dans le plan) et cartes en intérieur (sol en parquet)
- [x] Maison du joueur dans chaque zone de départ (Brumerive, Crasse-Roc, Sylvebrume) : coffre partagé et lit (tous les PV) ; cartes personnelles (`"instance": "joueur"`)
- [x] PV gardés d'un combat à l'autre, régénération lente hors combat (1 PV / 2 s), 1 PV après une défaite

### Interface
- [x] **(MVP)** Bandeau bas façon Dofus Rétro, en exploration comme en combat : PV dans un cœur rouge
  qui se vide, PA dans une étoile bleue, PM dans une case verte, sorts en icônes (raccourci et coût
  en PA), bouton de fin de tour, boutons de menus (personnage, inventaire, sorts, métiers, carte,
  quêtes)
- [x] Marque au sol (losange doré) devant les portes où l'on peut entrer
- [x] Halo bleu au sol sous les Pierres de Passage (comme celui des portes)
- [x] **(MVP)** Fenêtres : inventaire + poupée, caractéristiques, sorts, quêtes, métiers
  (inventaire avec onglets Équipements / Consommables / Ressources, caractéristiques, sorts avec un onglet par famille (Voie, race, arme), métiers avec
  un onglet par métier, boutique, atelier, coffre, journal des quêtes)
- [x] Fenêtres à taille fixe (demande de l'auteur, 30/10/2026) : un long texte (fiche d'objet avec
  sa panoplie, quête, réplique d'accueil) ou une longue liste (Pierres de Passage) défile dans la
  fenêtre au lieu de l'agrandir ; titres coupés par « … » (`UiTheme.scroll_area`, vérifié sur
  chaque fenêtre par `test_fenetres_a_taille_fixe`)
- [x] **(MVP)** Menu principal, options (volume, plein écran, taille de la fenêtre, mode tactique ;
  `user://options.cfg`, hors sauvegarde), pause (Échap : le jeu s'arrête ; reprendre, options,
  menu principal, quitter)
- [x] Infobulles d'objets (sac, coffre, marchand) comparées à l'objet porté au même emplacement :
  gains en vert, pertes en rouge, plages pour les articles du marchand, dégâts moyens des armes
  (`client/ui/item_tooltip_list.gd`)
- [x] Infobulles de sorts (hors combat, grimoire) : fiche détaillée de chaque sort dans la fenêtre des sorts (`SpellsWindow.describe`)
- [x] En combat, au survol d'un combattant : nom, niveau, PV, PA, PM et résistances à la place de la
  barre de sorts
- [x] En combat, au survol d'un ennemi : ses cases de déplacement en rouge (PM de son prochain tour)
- [x] Inventaire : 8 cases « Reliques » visibles dès le début (vides tant que la Relique n'est pas
  reprise), en plus des 2 anneaux
- [x] Sorts rangés librement dans la barre (glisser-déposer, places gardées par classe, protocole v28, 25/11/2026) ; raccourcis ² à = par ligne, Ctrl pour la 2e
- [ ] Raccourcis clavier
- [x] Retour de test « combats lents » : un sort ne fait plus attendre ses animations, actions
  gardées pendant une marche et envoyées dans l'ordre (5 au plus), raccourcis de sorts AZERTY
  (& é " ' ( - è _ ç à) en plus de 1 à 0
- [x] **(MVP)** Mode tactique en combat, façon Dofus (GDD § 14.3) : bouton « Tactique » ou touche T,
  cases à plat en damier, eau en trous (retours de test, lot 3), obstacles qui bloquent la vue en blocs, décor masqué,
  combattants dessinés, ou en pions (couleur du camp, initiale, PV) avec l'option « Pions en mode
  tactique », retenu d'un combat à l'autre (`Options`)
- [x] Historique du combat (GDD § 14.3) : sorts lancés et leurs effets, couleurs des éléments,
  repliable (touche H) ; survol des glyphes et pièges alliés : sort, lanceur, tours restants
- [x] Chiffres flottants du combat à la couleur de l'élément (dégâts, soins, boucliers, poisons)
- [x] Fiche du personnage : l'aide de chaque caractéristique cite dégâts, soins et boucliers de ses
  éléments (l'Intelligence n'était plus seule à « augmenter les soins »)
- [x] Retours de test, lot 2 : équiper par double-clic ou glisser-déposer (sac ↔ emplacements, refus
  expliqués), bouton « Réinitialiser » (restat gratuit pendant l'alpha, commande
  `reinitialiser_points`), provenance des valeurs de la fiche au survol (points, race, chaque objet,
  panoplie ; `Character.stat_sources`)
- [x] Retours de test, lot 4 : course au-delà de 3 cases (× 1,5, `MapView.walk_speed`),
  bouton « S'asseoir » et touche A (régénération × 3, `World.sitting`, commande `s_asseoir`,
  pose assise du `Rig`, relevé en marchant ou en combat), barre d'objets hors combat à la place
  des sorts (`CombatHud.ItemSlot`, 8 emplacements, seulement montrée : pas de raccourcis
  d'équipement, choix de l'auteur)
- [x] Retours de test, lot 3 : frise de tour en portraits (`CombatHud.TurnPortrait` : le
  combattant dessiné dans un cadre à la couleur de son camp, PV en bas, doré à son tour, nom en
  infobulle), clic droit sur un sort pour le lancer sur soi (`MapView.cast_on_self`), dégâts et
  soins prévus au-dessus des combattants touchés quand on vise (`Combat.spell_preview`, sans
  hasard ni critique), glyphes à la couleur de leur élément (champ `element` de l'événement
  `glyphe`), eau en trous dans le mode tactique
- [x] Retours de test, lot 5 : noms cliquables dans les textes de quête (proposition et journal :
  PNJ, cartes, zones ; `QuestLinks`), qui posent un repère (`Session.quest_pin`) : épingle sur la
  carte du monde (ouverte sur sa zone, bouton « Retirer le repère ») et la minicarte (flèche au
  bord s'il est plus loin dans la zone) ; même nom recliqué ou carte atteinte : retiré
- [x] Retours de test, lot 6 : historique commun à canaux (`MessageLog`, GDD § 14.3) visible en
  exploration, combats gardés d'un combat à l'autre, canal Commerce (achats et ventes : objet,
  quantité, marchand, prix), onglets Tout / Combat / Commerce ; barre de recherche dans la
  boutique (nom ou type, sans accents)
- [x] Infobulles lisibles : style commun `UiTheme.tooltip_style` (bois sombre presque opaque,
  liseré bronze de 2 px, comme la grille de Composition), appliqué aux infobulles (aussi dans le
  thème par défaut : celui de la fenêtre n'atteignait pas les barres en CanvasLayer), à la bulle
  de survol de la carte et aux dégâts prévus
- [x] Infobulles toujours au premier plan et entières à l'écran : bulle de survol sur le calque
  `UiTheme.TOOLTIP_LAYER` (au-dessus des bandes, de la barre et des fenêtres), de l'autre côté du
  curseur ou recalée au bord (`bubble_position`) ; prévisions et chiffres flottants recalés entre les
  bandes (`ScreenLayout.fit_inside`) ; infobulles natives déjà au premier plan et recalées par Godot
- [x] Bandes latérales « hors jeu », comme Dofus 2 (GDD § 14.3, `ScreenLayout`) : carte à
  l'échelle entre le bandeau, deux bandes de 150 px au moins et une barre du bas de 200 px ;
  minicarte (5 × 5, carrée) et suivi des quêtes dans la bande gauche, ordre de jeu en colonne (ou
  résumé du personnage hors combat) dans la bande droite, historique dans la barre du bas,
  messages dans le bandeau : plus rien sur la zone de jeu, même en combat
- [ ] Chat par canaux (phase multijoueur) : onglets Groupe, Équipe, Guilde dans l'historique
  commun, ligne de saisie, commande « parler » et relais par le serveur (GDD § 14.3)
- [ ] Barre d'objets : la rendre utilisable (glisser un consommable, clic ou touche pour l'utiliser,
  emplacements sauvegardés) quand les premiers consommables arriveront (Alchimiste, nourriture)

### Art et audio

*(alpha 2)* Reporté au second test, sauf les dessins demandés par le contenu du chantier 3.

- [x] Test de direction artistique sur la place de Brumerive : sol sans quadrillage, chemins, eau,
  arbres, rochers, minerais, maison et auberge, personnages articulés (humain, gobelin), loup, PNJ
- [x] Outils : capture d'écran du jeu (`tools/screenshot.gd`) et planche des images (`tools/art_sheet.gd`)
- [x] Style étendu à tout le jeu : champs, intérieur de la maison (murs, plancher, coffre, lit),
  menu illustré, aperçu du personnage à la création, thème de l'interface (bois et or)
- [x] Palettes de zone (Crasse-Roc plus sombre et terne, Sylvebrume plus fraîche) ; cabane gobeline,
  entrée des galeries, pavillon elfe, Pierre de Passage, fougères et champignons
- [x] Personnages réduits à 80 % (taille validée)
- [ ] **(MVP)** *(alpha 2)* Tileset : intérieurs, clôtures, ponts, murets (Brumerive et Hautepierre
  sont dessinées, avec les décors de la ville) ; **intérieurs des 9 maisons de race et herbe de 7 palettes en pixel
  art faits le 29/11/2026** (`docs/design/interieurs/produire.py`) ; restent l'herbe de la palette Cendre, les autres
  sols de `assets/sols/PROMPTS.md` (détails, chemin, eau, récolte, combat) et les extérieurs des maisons
- [ ] Herbe en tuiles : encore un peu en damier malgré le tri par teinte et le bord adouci de Sylvebrume (avis de
  l'auteur du 30/11/2026, « on fait avec pour le moment ») ; à reprendre plus tard (pistes : tuiles plus homogènes chez
  PixelLab, transitions entre tuiles, tirage moins aléatoire, plus de variantes proches)
- [ ] **(MVP)** *(alpha 2)* Sprites des 3 races × 2 sexes (repos, marche, attaque, sort, dégât, mort,
  récolte) (fait : humain, elfe, gobelin, repos / marche / attaque ; reste : femmes, dégât, mort,
  récolte)
- [x] **(MVP)** Dessins des monstres de l'alpha (toutes les familles, élites, mini-boss et Grondin)
- [ ] **(MVP)** *(alpha 2)* Effets visuels des sorts
- [x] **(MVP)** Icônes d'objets, de ressources et de sorts : sorts des Voies et des races, attaques
  des armes, jauges du bandeau, tous les objets (inventaire en grille d'icônes, boutique, coffre,
  atelier, métiers, butin)
- [x] Système de recoloration des personnages (modèles SVG à couleurs remplaçables)
- [x] Musique de fond unique en boucle, volume et coupure dans les options (22/11/2026)
- [ ] *(alpha 2)* Musiques : 2 thèmes de région, 1 thème de combat, 1 thème de boss, menu
- [ ] *(alpha 2)* Bruitages : interface, pas, impacts, sorts

### Qualité
- [ ] *(alpha 2)* Équilibrage des 9 combinaisons race × classe (avec la refonte : par paliers de réputation)
- [ ] Session de test externe (5 joueurs minimum) + formulaire de retours (voir « Lancement de
  l'alpha test 1 »)
- [x] Build distribuable : GitHub Pages (itch.io en accès privé plus tard, si besoin)

---

## Phase 3 — Solo étendu (objectifs long terme)

### Races et classes
- [x] Race **Nain** (allié) : passif *Têtu comme une mule* et sort *Fureur des profondeurs* faits (26/11/2026), zone de départ et chaîne d'acte I : sous-zone et quêtes de race produites le 24/11/2026 (GDD § 3.5)
- [x] Race **Orc** (ennemi) : passif *Peau épaisse*, sort *Cri de guerre*, zone de départ et chaîne d'acte I : sous-zone et quêtes de race produites le 24/11/2026 (GDD § 3.5)
- [x] Race **Arkhé** (neutre, remplace le Semi-homme depuis le 19/11/2026) : *Cœur élémentaire* et *Éruption* faits (variante Flamme) ; 2e et 3e passifs définis le 26/11/2026 (*Brique première*, *Cœur qui s'emballe*, codés le 01/12/2026), variantes Acier, Tempête et Givre, sous-zone et quêtes de race : faits (variantes 20/11/2026, Sources primordiales et quêtes `sources_*` le 24/11/2026)
- [x] Race **Géant** (allié) : bonus, passif *Carrure*, sort *Coup de semelle*, assemblage agrandi (≈ 1,25×), zone de départ et chaîne d'acte I : sous-zone et quêtes de race produites le 24/11/2026 (GDD § 3.5)
- [x] Race **Squelette** (ennemi, mort-vivant) : passif *Déjà mort*, sort *Remonter les os*, assemblage squelette, zone de départ et chaîne d'acte I : sous-zone et quêtes de race produites le 24/11/2026 (GDD § 3.5)
- [ ] Race **Mycélien** (neutre, remplace le Lutin depuis le 23/11/2026) : formes cèpe, girolle et amanite (à la place du choix mâle / femelle) ; **amanite (`mycelien`) et girolle (`mycelien_girolle`) jouables le 25/11/2026** (sprites PixelLab recoloriés par Voie, départ au Bois-Farceur, sans passif ni sort) ; *Sporée* et *Ragot* codés le 26/11/2026, 2e et 3e passifs définis (*Radio-mycélium*, *Repousse*, codés le 01/12/2026) ; reste le cèpe (sprites à déposer), quêtes de race du Bois-Farceur produites le 25/11/2026 (`sz_bois_farceur.py`)
- [ ] Squelette : variantes selon la race d'avant la mort (petit squelette de taille humaine, grand squelette de taille du Géant) à la place du choix mâle / femelle (23/11/2026)
- [ ] Différencier les races proches (Nain / Orc) et valider leurs noms de peuple (GDD § 4.2)
- [x] Voies de corps à corps : **Paladin** (guerrier sacré) et **Myrmidon** (guerrier tank) : faites le 21/11/2026
- [x] Voie de corps à corps **Myrmidon** (21/11/2026, GDD § 4.3) : provocation et passif Point de mire, Blindage,
  Gelures, assommer, arbres et rochers démolis, eau gelée, Garde ; valeurs provisoires (l'auteur ajustera après ses tests)
- [ ] Myrmidon : geler les trous quand des cartes en auront ; animations PixelLab de ses sorts ; IA si un monstre joue la classe
- [x] **Arcaniste complet** (23/11/2026, GDD § 4.3, propositions validées telles quelles) : 8 utilitaires à affinité
  (Clignement, Rétropropulsion, Pieds gelés, Appel d'air, Mur de glace, Manteau de braises, Conduction, Écho arcanique),
  passif Virtuose, rangs 3 et 5 des 10 sorts créés ; valeurs provisoires (l'auteur ajustera après ses tests)
- [x] **Rôdeur complet** (23/11/2026, GDD § 4.3, propositions validées telles quelles) : Acier / Flamme (Flèche en Acier),
  Traces, Mines et Détonateur, Mâchoire de loup, Piège à fil, Écran de fumée, Fusée éclairante, passif Rabatteur, rangs 3
  et 5 des 20 sorts ; protocole v26 ; valeurs provisoires (l'auteur ajustera après ses tests)
- [ ] Rôdeur : captures de ses pièges (fil, pièges ennemis révélés, fumée) ; animations PixelLab ; IA si un monstre joue la classe
- [ ] Arcaniste : capture du mur de glace (l'action « arcaniste » de `tools/screenshot.gd` ne lance plus le combat) ;
  IA qui compose les états (lot à part, sur demande) ; déblocage des fusions par paliers (après les tests)
- [x] **Théologue complet** (23/11/2026, GDD § 4.3) : Voie Sacrée (Terre consacrée, 5 sorts de plus, rangs 3 et 5 des 5
  sorts d'origine) et Voie Flamme de l'inquisiteur (Hérésie, Bûcher, Commandement « Tu ne bougeras point »), passif Faire
  la quête (Foi) ; valeurs provisoires (l'auteur ajustera après ses tests)
- [ ] Théologue : résurrection (multijoueur ou mode héros) ; autres commandements dans une grille ; prompts PixelLab
  (`assets/theologue/PROMPTS.md`) ; vérifier que les soins des autres classes restent sous Expiation (6 à 9)
- [x] Voie mixte **Ombre** (20/11/2026, GDD § 4.3) : 2 Voies de 10 sorts, passif Coup en traître, images rémanentes,
  invisibilité, armes d'obscurité, Monde des ombres (filtre d'ambiance du décor le 02/12/2026) ; valeurs provisoires
- [x] Ombre : cacher côté serveur aux adversaires l'invisible, le Monde des ombres et les armes d'obscurité (multijoueur,
  02/12/2026, `World.masked_events`, `Combat.masked_snapshot`)
- [ ] Ombre :
  boss non envoyables dans les ombres (au cas par cas) ; animations PixelLab propres à ses sorts
- [x] Voie mixte **Chronomancien** (maître du temps, remplace le Venomancien) : Voie Givre (23/11/2026)
- [x] Voie à distance **Démoniste** (20/11/2026, GDD § 4.3) : serviteurs joués par le joueur, embrasement des cases,
  passif Pacte de feu ; valeurs provisoires
- [x] Voie corps à corps **Paladin** (21/11/2026, GDD § 4.3) : auras qui suivent le lanceur, balises et arcs électriques,
  projectiles renforcés, passif Saint Paratonnerre ; valeurs provisoires
- [ ] Paladin : équilibrage après les tests de l'auteur ; planches et animations PixelLab ; IA qui casse exprès les balises
- [ ] Démoniste : revoir le passif Pacte de feu (il ne convient pas complètement à l'auteur) ; planches PixelLab des
  serviteurs (`assets/demoniste/PROMPTS.md`) et animations de ses sorts
- [ ] Mécaniques de ces Voies : invisibilité, poisons et dégâts sur la durée, provocation (faite, Myrmidon), auras,
  invocations, sacrifice de PV, résurrection (multi) : tout fait sauf la résurrection
- [ ] Étendre la progression jusqu'au niveau 100

### Système des Voies
Décision (25/10/2026) : un personnage = une seule classe, pas d'apprentissage des sorts des autres
classes (option écartée et compromis gardés en piste, GDD § 5.2).
- [x] Gabarit commun des classes (15/11/2026, GDD § 4.3) : 2 Voies de 10 sorts jouables ensemble, passif
  à 5 rangs à Apprenti, Arcaniste 12 + 8 utilitaires ; 2es Voies Guerrier Impie, Théologue Flamme, Rôdeur Flamme
- [x] Coder le rythme des points décidé le 15/11/2026 (fait le 03/12/2026) : 30 par palier (150 à Légende), puis 1 par 800 (GDD § 4.5)
- [x] Guerrier complet (23/11/2026, GDD § 4.3) : 20 sorts, passif Rancune, Voie Impie « Prix du sang » ; valeurs provisoires
- [x] Concevoir les classes dans l'ordre : Guerrier (fait), Rôdeur (fait), Théologue, Chronomancien, Arcaniste, Myrmidon,
  Paladin, Ombre, Démoniste (fiches de travail : `docs/design/classes/`) ; 145 sorts et 9 passifs à concevoir : les 9 classes conçues et codées le 23/11/2026
- [ ] Rangs I / II / III des sorts de sa Voie
- [ ] Barre de sorts limitée et préréglages de barres
- [ ] Quêtes de Voie (déblocage du rang III)
- [ ] **Simulateur de combat** automatisé pour détecter les sorts abusifs (base faite :
  `game/tools/simulation.gd` ; reste le modèle voie/rang)
- [ ] **Voies Miroir** : spécialisation opposée qui retourne l'élément d'une Voie
  (sacré ↔ impie, givre ↔ flamme, acier ↔ tempête), débloquée par une quête de Voie (GDD § 5.3)

### Donjons
- [x] Système de donjon (conçu le 03/11/2026, codé le 11/11/2026 sur `dev`, GDD § 12) : instance par joueur ou groupe,
  toutes les salles ouvertes dès l'entrée, clé consommée par joueur (forgée sur plan en attendant le Joaillier),
  vestibule, défaite au vestibule, fermeture 15 minutes après une déconnexion, sortie du boss
- [x] Premier donjon : Grange du Père Fauchard (Brumerive), monstre exclusif et boss à phases, ressources exclusives
  (contenu provisoire, `docs/design/donjons/produire.py`)
- [ ] Donjons : reprendre un combat en cours après une reconnexion, panoplie du donjon, dessins et icônes propres,
  clé au Joaillier quand il arrivera
- [ ] Au moins un monstre exclusif par donjon en plus du boss (ressources introuvables ailleurs)
- [ ] Instance de guilde des donjons (palier de réputation de raid, GDD § 12.4)
- [ ] Scripts de boss (phases, invocations, zones dangereuses)
- [ ] Un donjon par région (panoplie et ressources exclusives)
- [ ] Donjons de l'Aube (Reliques) : salle unique, combat en 4 à 5 vagues (sbires, puis boss et
  généraux), clé par personne, pas d'instance de guilde (GDD § 12.7)
- [ ] Tour Céleste et Infratour Infernale : 50 étages, mini-boss et palier tous les 10, reprise au
  palier, boss à l'étage 50, pas d'instance de guilde, récompenses à surveiller en farm (GDD § 12.8)
- [x] Tour céleste réduite (04/11/2026) : parvis avec Cupidon (clé à 100 %) et Saint Pierrot, 5 étages
  enchaînés, Archange Raphaël au sommet ; vol de vie, état « exorcisme », IA `corps_a_corps`,
  `chasseur` et bond ; 12 ressources de forge (Soins, Sacré, Impie, dégâts dévastateurs) ; Archange seul : Jugement dernier à la place du soin ; groupes de retour 5 à 10 s après le début du combat, clé pour chaque membre du groupe, Gardien des marches pour sortir à chaque étage, Chœur de Raphaël et Calice toujours ruisselant au sommet ; réveil au parvis après une défaite ; décors (colonnes, cierges, escalier, autel) (GDD § 12.8, « Version réduite »)
- [ ] Tour céleste réduite : niveaux, PV, XP, brumes et butin des monstres à valider par l'auteur
  pendant les tests (valeurs provisoires) ; simulation (`docs/design/tour_celeste/simulation.md`) : étages 2, 4 et 5
  durs pour un trio guerrier + rôdeur + théologue à leur niveau ; Cupidon fuit trop bien pour un guerrier seul joué par l'IA
- [ ] **Avant la sortie** : retirer l'easter egg de Saint Pierrot (champ `secret` : 4 légendaires de la tour contre 1 million de brumes)
- [x] Vitrine de la bêta (08/12/2026) : Ernest Prêtàporter à Hautepierre donne les pièces des panoplies élémentaires (champ `vitrine` des PNJ, GDD § 9.3)
- [ ] **Après les tests** : retirer la vitrine de la bêta (PNJ `vitrine_beta` de `hautepierre_2_2`, champ `vitrine`) avec les panoplies prédéfinies
- [ ] Tour céleste : salles en instance de groupe et sauvegarde de l'avancée (pour l'instant salles partagées, sortie sans sauvegarde)
- [ ] Compagnons PNJ pour aider en solo
- [ ] Tour céleste : reporter dans les données Raphaël à 250 PV et la *Griffe de Juda* à 25-50, et passer la
  version réduite à 10 étages (étages 1 à 5 plus faciles, proposés au GDD § 12.8, « Les paliers ») : sur demande de l'auteur
- [ ] **Paliers de la Tour céleste** (Judas, Saint-Esprit, le Fils, le Père ; GDD § 12.8) : à coder plus tard. Points à trancher par l'auteur :
  - niveaux, XP, brumes, butin et ressources des quatre boss ; familles d'apôtres et des étages 21 à 40

### Quêtes et scénario
- [ ] Dialogues ramifiés avec conditions
- [ ] Drapeaux de monde persistants (choix et conséquences)
- [ ] Réputation auprès des peuples et factions
- [ ] Chaînes de quêtes des 8 Reliques
- [ ] Chaîne finale et combat contre le Souverain Cendré
- [ ] Mise en scène dans le moteur (déplacements scriptés, caméra, bulles)
- [ ] Événements de monde (invasions cendrées)

### Encyclopédie
- [ ] Fenêtre d'encyclopédie avec recherche et liens entre fiches (GDD § 14.4)
- [ ] Fiches d'objets : jets possibles, conditions, panoplie, comment l'obtenir (butin, recette, marchand)
- [ ] Fiches de monstres : caractéristiques, résistances, sorts, butin et taux, zones, élite
- [ ] Fiches de classes et de races : rôle, éléments, sorts, passif et sort racial
- [ ] Bestiaire : fiches de monstres qui se remplissent à chaque combat gagné, complètes en 10 combats
  (paliers : 1 nom et niveau, 2 PV/PA/PM, 3 résistances, 5 sorts, 7 butin, 10 taux, zones, élite) ;
  compteur de victoires par monstre sauvegardé
- [ ] Trophées de chasse (GDD § 14.4) : compteur de monstres vaincus par famille (élite = 5, tout le
  groupe compte, monstres trop bas exclus), paliers Bronze 25 / Argent 75 / Or 150 avec l'élite ;
  seule statistique : prospection contre la famille ; récompenses cosmétiques (apparence, familier,
  titre, trophée)
- [ ] Emplacement d'apparence (tenue sans statistique affichée par-dessus l'équipement porté)
- [ ] Familiers décoratifs (suivent le joueur, sans effet en combat), un par famille de monstres

### Objets légendaires
- [ ] Les 8 Reliques (bagues) : 8 emplacements équipables en même temps en plus des 2 anneaux,
  pouvoirs uniques, une par Héraut Cendré (GDD § 3.3, § 9.1)
- [ ] Objets légendaires à effets uniques (butin très rare et quêtes)
- [ ] ~~Essences (GDD § 9.2)~~ remplacées pour le moment par l'infusion (plus bas) : détruire un objet donne l'essence d'une de ses statistiques au hasard,
  qui sert à essayer d'améliorer un autre objet (puits d'équipement ; remplace les runes de forgemagie)
  ; greffe de la valeur exacte en un essai, chance affichée, trois cicatrices par objet, historique
  des greffes sur la fiche (sans objet de provenance ni artisan), essence utilisable aussi en fabrication
- [x] Infusion d'essences (10/11/2026 sur `dev`, valeurs provisoires ; nom provisoire, GDD § 10.4, remplace pour le moment la destruction et les
  cicatrices) : l'artisan de chaque catégorie infuse 20 communes / 10 rares / 2 légendaires → essence à
  la valeur de forge, ajoutée en exo si la ligne manque (cumulable, chance selon le poids de la stat,
  200 points de score d'exo par objet, 100 par ligne) ; essence parfaite (× 5 ressources) sans échec ;
  renforcement d'une ligne existante jusqu'à 100 points de score, hors limite d'exo
- [x] Infusion miroir (GDD § 10.4, 09/11/2026 ; 10/11/2026 sur `dev`, à score égal, sans Critique ↔ Résistance aux
  critiques tant que celle-ci n'existe pas) : à un palier de maîtrise élevé, essence de la statistique
  opposée, palier Maître (Flamme ↔ Givre, Acier ↔ Tempête, Sacré ↔ Impie, Dévastateurs ↔ Spectraux,
  Dommages ↔ Soins au choix du joueur, Vitalité ↔ Épines, Critique ↔ Résistance aux critiques ; rien
  pour PA, PM ; Initiative à revoir)
- [x] Statistiques à venir (GDD § 10.4, miroir fixé ; codées le 10/11/2026 sur `dev`, en combat et en forge) : Tacle ↔ Fuite, Retrait PA ↔ Retrait PM (inflige
  et protège à la fois), Dommages de mêlée (% finaux) ↔ Portée
- [x] Statistiques de métier (GDD § 10.4, 09/11/2026, codées le 11/11/2026 sur `dev`) : emplacement Outil, 6 outils
  forgés à l'enclume (`docs/design/forge/outils.py`), Profusion, Flair, Dextérité, Minutie, Épargne, Distillation,
  Sagacité (`Forge.JOB_STATS`, `Character.tool_stat`), 60 points de score par palier et par outil
- [ ] Statistiques de métier : valider les choix provisoires (poids, effets, Critique → Minutie, Dévastateurs → Épargne,
  noms des outils), Fournée (boulanger, maître des potions) ; dessins des outils ;
  miroirs entre stats de métier plus tard
- [ ] Prix des marchands à rééquilibrer avec la demande dynamique des PNJ selon les ressources des joueurs
  (demande de l'auteur du 11/11/2026 ; objets forgés provisoirement × 1, 2, 4, 7, 10 par palier)
- [ ] Harmoniser la rareté des ressources : commune (butin > 20 %), rare (> 1 %), légendaire (≤ 1 %)
- [ ] **Phase de design manuelle de l'auteur** (demande du 06/11/2026) : revoir le butin de toutes les familles
  de monstres existantes, à faire par l'auteur lui-même (raretés harmonisées ci-dessus, ressources des essences)

### Métiers
- [x] Conception des onze métiers (GDD § 10.3) : récolte (mineur, bûcheron, agriculteur, herboriste,
  pêcheur), artisanat (forgeron, costumier, joaillier, boulanger, maître des potions), éleveur de
  montures ; instances de métier ; ordre de production proposé. Questions ouvertes au § 10.3
- [ ] Agriculteur et Boulanger (céréales, farines, pains : regain de vie et bonus pour N combats) : récolte de l'agriculteur faite (02/11/2026) ; reste le Boulanger
- [ ] Herboriste et Maître des potions (plantes, élixirs, potions de rappel et d'oubli) : récolte de l'herboriste faite (02/11/2026) ; reste le Maître des potions
- [x] Pièces d'armure du Forgeron (heaumes, plastrons, ceintures de mailles, solerets, dans les emplacements
  existants, GDD § 10.3) : faites le 16/12/2026 (types `*_metal`, minerai obligatoire ; bouclier plus tard)
- [ ] Costumier (coiffes, capes, ceintures, bottes en tissu et cuir) et Joaillier (anneaux, amulettes, gemmes) :
  faits le 16/12/2026 à l'enclume (`Forge.job_of`, réputation par métier, une icône par matière, `docs/design/metiers/produire.py`) ;
  restent les gemmes, perles et sertissage du Joaillier, les licols, selles et apparences du Costumier
- [ ] Pêcheur (coins de pêche, alevins, perles) : coins de pêche faits (02/11/2026) ; restent alevins et perles
- [ ] Outils de récolte (Forgeron) et produits intermédiaires (lingots, farines, toiles, gemmes taillées) : outils faits (11/11/2026) ; restent les produits intermédiaires
- [x] Instances de métier (GDD § 10.3, conçu et validé le 03/11/2026, codé le 11/11/2026 sur `dev`) : débloquées à
  2 500 de réputation, ressources par points de maîtrise, carte du Cadastre, état sauvegardé, temps simulé à l'entrée, interface de disposition,
  emplacements, paliers et bonus d'instance selon la réputation (`Plots`, commandes `disposer` et `debloquer`, protocole v17,
  cartes par `docs/design/instances/produire.py`) ; Main verte des outils
- [ ] Instances de métier : engrais (éleveur), un Cadastre par capitale de camp, instances de guilde des exploitants,
  dessins des commis et des cartes (provisoires)
- [ ] Éleveur et montures : apprivoisement (licol, sort *Apprivoiser*), enclos, dressage, énergie,
  robes, reproduction, emplacement monture : lots 1 à 6 faits (24/11-01/12/2026), restent robes et reproduction (lot 7)
- [ ] Objets personnalisés des artisans de haut niveau (GDD § 10.4) : choisir le nom de la
  compétence (Chef-d'œuvre, Pièce de maître, Façonnage libre) ; score par statistique ; limites par
  ligne, par objet, par statistique et nombre de lignes, selon le niveau de l'objet ; coût en
  ressources de l'élément de chaque statistique (lâchées par les monstres de cet élément) ;
  liste de patrons en plus des recettes classiques ; nom composé à partir de listes de mots
  (type d'objet, statistiques, ressources du craft) ; signature « Créé par [pseudo] » ; trancher les questions ouvertes (jets, armes,
  objets liés, forgemagie, niveau de métier requis)

### Monde
- [x] Zones de départ agrandies : une par camp, une sous-zone thématique par race (GDD § 3.5, décision du 19/11/2026) ; sous-zones des trois zones validées (Crasse-Roc 19/11, Brumerive et Sylvebrume 23/11/2026) ; Crasse-Roc d'abord (gobelin, orc, squelette déjà jouables) ; détail écrit (`docs/design/sous_zones/`) ; une sous-zone à la fois, validée avant la suivante : Ossuaire (squelettes), Fosse aux Braillards (orcs) Hauts-Perchés (géants), Barbe-Fendue (nains), Bois-Farceur (mycéliens, sans ses quêtes de race tant que la race n'existe pas) et Sources primordiales (arkhés) produits le 24/11/2026, à valider ; plus rien après : Bois-Farceur, Sources primordiales ; quêtes de race du Bois-Farceur produites le 25/11/2026
- [ ] Régions : Sylvebrume, Forges de Durhal, Plaines d'Orvent, Marais Gris, Marches Cendrées / Nocthrône
- [ ] Cycle jour/nuit (optionnel)
- [ ] Familiers

---

## Phase 4 — Fondations réseau

Plan validé par l'auteur le 26/10/2026 : GDD § 16.5, jalons M0 (préparer le noyau) à M6.

- [x] Valider le plan du GDD § 16.5 (calendrier, Godot sans affichage, WebSocket seul, Supabase,
  VPS + Caddy, client natif sur GitHub Releases, pas de migration du solo)
- [x] Hébergement gratuit pour M1 et les tests (PC de l'auteur + tunnel Cloudflare, ou Oracle
  Cloud Always Free), VPS payant au plus tard pour la bêta fermée
- [x] M0 : séparer `MapInstance` (état partagé d'une carte) et `PlayerState` (personnage connecté),
  `World` en façade solo ; ids de personnages à la place de `World.PLAYER_ID` ; portée des
  événements (personnel, carte, combat) — fait le 26/10/2026, test à deux joueurs
  (`tests/core/test_multiplayer.gd`)
- [x] M0 : `GameConnection` locale et copie locale de l'état côté client (`client/net/`, combat
  recréé dans la copie) ; messages en JSON et version du protocole, vérifiés sur tous les tests
- [x] M1 : afficher les autres joueurs de la carte ; connexion distante asynchrone
  (`RemoteConnection`, `MapView._request`) ; groupe engagé caché aux autres, rendu s'il n'est pas
  vaincu ; combat abandonné à la déconnexion (le personnage reste tel qu'avant) — 26/10/2026
- [x] M1 : serveur sans affichage (`game/server/`), WebSocket, comptes Supabase, personnage créé,
  chargé et sauvegardé sur le serveur, menu « Jouer en ligne (prototype) », Docker + tunnel
  Cloudflare + table « serveur actuel » (`serveur/`), joueur automatique `tools/bot.gd` — 26/10/2026
- [x] M1 : chez l'auteur — projet Supabase, clé publique dans `client/net/online_config.gd`,
  `.env` et Docker sur son PC ; adresse du tunnel lue par le serveur ; essai réussi le 26/10/2026
  (deux clients qui se voient, déplacements et récolte synchronisés, sauvegarde après reconnexion)
- [x] M2 : un joueur entré en combat disparaît de la carte chez les autres, remplacé par les épées
  du combat (retour de l'auteur, 26/10/2026)
- [x] M2 : groupes de joueurs (invitation, chef, 8 au plus), combat rejoint pendant le placement,
  prêt à plusieurs, placement de 45 s et tours de 30 s en ligne, déconnexion en combat (tours passés,
  retour dans le combat), XP (bonus de groupe et part de niveaux), brumes et butin partagés,
  objectifs « vaincre » pour chacun — 26/10/2026 (GDD § 16.5, « Où en est M2 »)
- [ ] M2 : essai à trois joueurs chez l'auteur (critère de sortie : chacun reçoit sa part, un
  joueur déconnecté revient dans le combat). Premier essai le 26/10/2026, retours corrigés : butin
  des autres dans le récapitulatif, invitation par tout membre, épées au-dessus des arbres, groupe
  affiché chez les non-chefs, marque du chef ; reste à vérifier la déconnexion
- [x] M2 : inventaire consultable mais non modifiable en combat ; verrous du combat (fermé,
  spectateurs) par qui l'a engagé ; spectateurs ; suivre un membre du groupe au choix de chacun ;
  position et repères des membres sur la minicarte et la carte du monde — 27/10/2026
- [ ] M2 : essayer à plusieurs la fin de M2 (suivre, regarder, verrous, repères partagés)
- [x] Minicarte façon Dofus Rétro : vignettes des cartes, molette et glisser, icônes avec légende,
  drapeaux au clic droit (Maj : pour le groupe) et flèche vers le repère — 27/10/2026 (GDD § 3)
- [x] M1 : staging mis à jour par la CI (image `ghcr.io/ottoreg/retro-venture-serveur:staging`,
  reprise par `docker compose up -d`) — 26/10/2026
- [x] Renouvellement du jeton de connexion : reconnexion automatique après une coupure, sans le
  mot de passe (jeton de renouvellement Supabase) — 26/10/2026
- [x] M1 : préréglages d'export Windows et Linux et archives sur GitHub Releases depuis la CI
  (release « client-natif », à chaque push sur main) — 26/10/2026
- [x] Client natif : bouton « Nouvelle version disponible » dans le menu principal quand la release
  « client-natif » porte un autre commit (`Session.BUILD_COMMIT`, écrit par la CI) — 14/11/2026

- [x] Choisir la pile serveur et le transport (Godot sans affichage et WebSocket, GDD § 16.5)
- [x] Définir le protocole (messages JSON, cases en `[x, y]`, numéro de version : M0 ; poignée de
  main, réponse avec instantané, reconnexion par instantané : M1, `Protocol.MSG_*`)
- [x] Faire tourner le noyau de jeu côté serveur (même code que le solo) — `World.for_server`
- [x] Comptes : inscription, connexion, sessions (jetons), hachage des mots de passe — Supabase Auth (M1)
- [x] Base de données : schéma (comptes, personnages, inventaires, quêtes, métiers) — PostgreSQL
  (Supabase : `personnages` avec l'état complet en JSONB, `serveur_actuel`, M1)
- [x] Synchronisation de l'exploration (positions, entrées et sorties de carte) — M1
- [x] Combat multijoueur : tours avec limite de temps, déconnexion / reconnexion en combat
- [ ] Tests de charge (combien de joueurs et de combats par processus)
- [x] Environnement de test hébergé (staging) — image Docker publiée par la CI, PC de l'auteur (M1)

---

## Phase 5 — Multijoueur

### Instances
- [ ] Gestionnaire d'instances : plafond par carte, création et fusion automatiques
- [ ] Attribution d'instance (priorité amis / groupe, puis remplissage)
- [ ] Deux mondes d'instances selon l'avancement : actes I et II (entre débutants, havres de paix des
  zones de départ) et à partir de l'acte III (instances communes) ; bascule définitive dès la première
  quête de l'alliance, annoncée au joueur (GDD § 13.2)
- [ ] Mode mentor : un joueur de l'acte III rejoint un ami débutant en groupe, sans récolte ni butin
- [ ] Passer les actes I et II pour commencer à l'acte III (choix définitif, confirmation qui
  rappelle la perte des récompenses de quêtes : XP, objets, brumes) (GDD § 13.2)
- [ ] Rejoindre l'instance d'un ami
- [ ] Instances privées de donjon par joueur ou par groupe, instance de guilde (GDD § 12) : par joueur et par groupe faites (donjons, zones de chasse) ; reste l'instance de guilde
- [ ] Maisons de joueurs instanciées : chaque joueur entre dans sa propre copie de `maison_joueur` (et des maisons de Crasse-Roc et Sylvebrume)
  (cartes marquées `"instance": "joueur"`), avec son coffre

### Social
- [ ] M3 (codé le 27/10/2026, reste l'essai à plusieurs : GDD § 16.5, « Préparation de M3 ») :
  - [x] Lot 1 (27/10/2026) : chat côté serveur (`parler`, `message_chat`, canaux local, groupe, commerce,
    recrutement, privé ; anti-flood ; journal en mémoire) et critère de sortie testé par WebSocket
  - [x] Lot 2 (27/10/2026) : chat côté client (onglets, ligne de saisie sans conflit de raccourcis,
    couleurs, préfixes `/w` `/r`…, menu du pseudo)
  - [x] Lot 3 (27/10/2026) : amis et ignorés (dans la sauvegarde), statut en ligne, ignorés
    filtrés par le serveur, fenêtre Amis (F)
  - [x] Lot 4 (27/10/2026) : signalement (motif + derniers messages, table Supabase `signalements`)
  - [ ] Essai à plusieurs chez l'auteur (chat, amis, signalement)
- [x] Groupe (jusqu'à 8) : invitation, chef, partage d'XP, suivi — M2, 27/10/2026
- [ ] Guildes : création, rangs, banque, puis un métier de guilde : commerçant, raid, académie,
  exploitants (GDD § 13.7)
- [ ] Coffre de guilde : cotisation automatique en pourcentage des brumes gagnées, limites de retrait
  par rang et par jour, journal visible ; achats de guilde (consommables utilisables seulement en
  raid, ressources seulement en craft), registre d'utilisation, paiement des frais de guilde (loyers,
  métier de guilde, terrains) (GDD § 13.7)
- [ ] Investissement de guilde : brumes investies par les membres, 10 % par semaine en brumes de
  guilde pour les achats de la guilde, sans intérêts composés, mise bloquée mais retirable à tout moment et rendue au départ, monnaie à part
  (loyers et cotisations des activités de guilde) ; sans plafond ; dépôts indivisibles à compteur de
  7 jours chacun, retirés entiers (GDD § 13.7)
- [x] Zones de chasse instanciées pour les joueurs (02/12/2026, GDD § 6.3) : une par famille de monstres (47), 4 terrains
  de 3 groupes de 2 à 5 puis le repaire de l'élite, chasseur de chaque zone, 500 brumes par participant
  (`docs/design/chasses/produire.py`)
- [ ] Zones de chasse de guilde : au hall de guilde, 2 000 brumes de guilde, membres seulement (attend les guildes,
  GDD § 13.7)
- [ ] Compteurs de ressources de guilde : par type, partagés et conservés ; 1 ressource au coffre
  tous les 100 butins de monstre ou 20 récoltes identiques dans les instances de la guilde, sans
  rien retirer aux joueurs (conçu le 09/11/2026, GDD § 13.7)
- [ ] Armurerie de guilde : équipements fabriqués par les artisans avec les ressources du coffre
  (consommées), propriété de la guilde, ni vendus ni échangés hors guilde ; réservation d'une à deux
  semaines (choix des officiers) en temps réel, droit de fabriquer par rang, file d'attente sans
  priorité, restitution automatique à l'échéance (stats gardées jusqu'à la fin du combat) ou au
  départ, réservations illimitées, renouvellement à redemander (conçu le 10/11/2026, GDD § 13.7)
- [ ] Événements de zone hebdomadaires (solo et en ligne) : invasion, raid, fête, récolte et artisanat,
  tirage avec roulement, inscription libre, plafond de réputation, pas de brumes (conçu le 09/11/2026, GDD § 6.1)
- [ ] Réputation de zone : paliers, récompenses de palier, bonus permanents de farm, récolte et
  artisanat valables dans la zone, gagnée par les événements seulement (conçu le 09/11/2026, GDD § 6.2)
- [ ] Comptoirs de guilde : galeries marchandes instanciées, loyer et taxe réduite, registre commun
  des commerces, avis d'achats vérifiés sans texte libre (GDD § 13.7)
- [ ] Économie des artisans : taxe de vente comptée dans le Trésor de chaque ville (chantiers, bonus
  locaux), nom de patron déposé, maîtrise par patron, puits d'équipement (GDD § 13.6)
- [ ] Émotes

### Gameplay multi
- [x] Rejoindre le combat d'un membre du groupe, verrouiller un combat, mode spectateur — M2
- [ ] Décider et appliquer la règle de groupe entre camps opposés avant l'acte III (GDD § 13.3 ;
  à trancher avec M3, aujourd'hui rien ne l'interdit)
- [x] Répartition du butin en groupe (M2) : brancher les joueurs du combat sur `Loot.roll` (limite par
  monstre et tirage par ordre de prospection) ; brumes à parts égales
- [x] Objectifs « vaincre » comptés pour chaque joueur du combat — M2
- [x] Ouvrir l'inventaire pendant un combat, consultation seulement (M2, 27/10/2026)
- [ ] Ouvrir aussi la fiche et les autres fenêtres pendant un combat, en consultation
- [ ] Échange sécurisé entre joueurs — M4, codé le 28/10/2026 (GDD § 16.5, « Où en est M4 ») :
  offres d'objets et de brumes, validations retirées à chaque changement, transfert tout ou rien,
  sauvegarde commune des deux personnages ; reste l'essai à deux chez l'auteur
- [ ] Journal des transactions (table en base) : avec l'hôtel des ventes (M4)
- [ ] Artisanat assisté et commandes
- [ ] Hôtel des ventes
- [ ] Événements de monde collectifs

### Exploitation
- [ ] Anti-triche : validation serveur, limitation de débit, journal des transactions
- [ ] Outils de modération (signalement, sanctions, journal de chat)
- [ ] Supervision (métriques, journaux, alertes) et sauvegardes de la base
- [ ] Déploiement (conteneurs, mise à jour sans perte de données)
- [ ] Décider de la migration des personnages solo vers le serveur
- [ ] Bêta fermée

---

## Idées en attente (backlog)

- PvP (duels, arènes)
- Maisons de joueurs : achat, décoration, plusieurs maisons par ville
- Succès / hauts faits
- Bestiaire et encyclopédie du monde en jeu
- Éditeur de cartes et de quêtes intégré pour accélérer la production de contenu

### Lumière et Ténèbres (idée de l'auteur du 04/11/2026, rien de conçu)

- [ ] Deux nouveaux doubles éléments pour concurrencer le Sacré et l'Impie : **Lumière** (Flamme +
  Givre) et **Ténèbres** (Tempête + Acier).
- [ ] Un lot de nouveaux monstres et de ressources liés à ces éléments, pour répondre à tous les
  aspects du jeu.
- [ ] Comme la Tour Céleste et l'Infratour Infernale (GDD § 12.8), deux donjons à thème : Lumière,
  basé sur les lignes de vue (ombres projetées par des sources lumineuses), le positionnement et les
  bonus liés au positionnement ; Ténèbres, basé aussi sur le positionnement mais orienté entrave,
  avec des entités ténébreuses qui agrippent les alliés pour les restreindre (comme la manipulation
  des ombres de Naruto).
- [ ] Une troisième Voie Lumière ou Ténèbres par classe (12/11/2026) : propositions dans le GDD § 4.3,
  « Troisième Voie Lumière ou Ténèbres ».

### Identité des classes (à décider après les premiers retours de l'alpha 1)

**Choix de l'auteur pour l'alpha 1 (fait)** : Arcaniste Flamme / Givre (états élémentaires choisis
par *Composition* dans une grille, *Créer
un sort* à 2 PA, 4 sorts créés à 4 PA, 2 places dans la barre (vides : « ? ») et 3 orbes d'états ; anciens sorts retirés ; la Tempête
annoncée pour la suite), *Charge* du Guerrier, *Collet* du
Rôdeur, *Absolution* du Théologue (GDD § 4.3). Les idées ci-dessous restent pour la suite.
- [ ] IA qui compose les états de l'Arcaniste (simulation des combats, futurs monstres mages)
- [x] Arcaniste : états et combinaisons de Tempête (6 sorts créés de plus, fait le 12/11/2026 sur `dev`, valeurs provisoires)

Rien à produire avant les premiers tests. But : que chaque classe se joue différemment (comme
dans Dofus), au lieu de 4 sorts de dégâts. Trois idées par classe, à choisir (une, deux au
plus) ; toutes doivent marcher en solo, sans allié.

- **Guerrier**
  - *Rancune* (jauge) : chaque coup reçu donne de la Rancune (ex. 1 pour 5 PV perdus, 10 au
    plus) ; Frappe et Tourbillon la dépensent pour plus de dégâts, Second souffle la change en
    soin. Il cherche à être frappé. Coût moyen (compteur par combattant + affichage).
  - *Élan* (charge) : chaque case parcourue dans le tour donne +X % au prochain coup de mêlée ;
    il faut partir de loin. Coût faible (PM dépensés avant le sort).
  - *Défi* (provocation solo) : un ennemi Défié qui frappe le Guerrier prend un contrecoup ;
    s'il fuit ou frappe un autre, il prend un malus. Base de la future provocation du Myrmidon.
    Coût moyen (état qui réagit aux actions de la cible).
- **Rôdeur**
  - *Rabatteur* : Collets (pièges existants) + Tir perçant ou Flèche de rabat qui poussent ; un
    ennemi poussé dans un collet est immobilisé et prend des dégâts en plus (style Sram). Coût
    le plus faible (reste la règle « poussé dans un piège »).
  - *Pistage* : chaque Flèche pose une Trace (3 au plus) ; le Coup de dague les consomme pour un
    gros coup, la Roulade ramène à distance. Va-et-vient distance/contact. Coût moyen (état
    cumulable).
  - *Carquois compté* : 6 flèches par combat, chaque tir laisse une flèche au sol près de la
    cible, à ramasser en marchant dessus. Risque de frustration : tester sur un seul sort. Coût
    élevé (objets posés sur la grille).
- **Arcaniste** (refonte multi-élément prévue après l'alpha test, GDD § 4.3 : ces idées
  ne valent que d'ici là)
  - *Choc thermique* : la Flamme pose Brûlé (poison Flamme), le Givre pose Gelé ; frapper un
    Brûlé au Givre (ou l'inverse) déclenche un Choc (gros dégâts, l'état disparaît). Coût moyen.
  - *Thermostat* (jauge) : la Flamme fait monter la température, le Givre la fait baisser ;
    chaud, Flamme renforcée ; froid, Givre renforcé ; au maximum il **explose** (touche tout
    autour de lui, lui compris), au minimum il gèle (perd ses PM). Colle à sa description.
    Coût moyen (même jauge que la Rancune).
  - *Incantation différée* : un sort lourd marque une zone visible qui explose au début de son
    tour suivant ; l'Éclat de givre empêche d'en sortir (style Xélor/Féca). Coût moyen (glyphe
    à retardement, l'IA doit apprendre à fuir les zones marquées).
- **Théologue**
  - *Faire la quête* (jauge de Foi) : Châtiment et Sermon remplissent la Foi, les soins et le
    Rempart la consomment pour être plus forts : un soigneur qui frappe pour soigner. Coût moyen
    (même jauge).
  - *Commandements* : il impose une règle à un ennemi (« Tu ne bougeras point », « Tu ne
    frapperas point de loin », « Tu ne frapperas point le prêcheur ») ; une désobéissance coûte
    une Pénitence (dégâts Sacrés). Le plus original. Coût élevé (surveiller déplacements et
    sorts ; l'IA pourra apprendre à les respecter plus tard).
  - *Terre consacrée* : un sort pose une zone sacrée (glyphe) qui renforce les soins et brûle
    les ennemis à chaque tour ; le Sermon pousse vers l'autel ou en chasse. Coût faible.

Synthèse : une **jauge de classe** commune (Rancune, Thermostat, Faire la quête) et un **état
réactif sur la cible** (Pistage, Choc thermique, Défi) couvrent la plupart des idées. Proposition :
Guerrier Rancune (+ Élan), Rôdeur Rabatteur, Arcaniste Thermostat, Théologue Faire la quête
(Commandements plus tard, avec le Paladin ou en alpha 2). Toute adoption demande de relancer
`tools/simulation.gd` et de mettre à jour GDD § 4.3, le guide des testeurs et le catalogue.
