# Retro Venture — consignes pour Claude

RPG tactique au tour par tour (Dofus Rétro × parodie du Seigneur des Anneaux), Godot 4.5 / GDScript.
Solo d'abord, multijoueur plus tard. Vision et règles : [docs/GDD.md](docs/GDD.md) ; tâches : [docs/TODO.md](docs/TODO.md).

## Langue et ton

- L'auteur écrit en français : répondre, committer et documenter en français.
- Le contenu du jeu est parodique (gobelins syndiqués, elfes snobs, humains persuadés d'être les héros…).

## Méthode de travail

- **Branches (depuis le 16/11/2026, demande de l'auteur)** : tout le développement se fait directement sur
  `main` (chaque push publie le jeu sur GitHub Pages, le client natif et l'image de staging). `dev` n'est plus
  utilisée (dernière fusion dans `main` le 16/11/2026).
- Développer sur la branche de session, la pousser, puis pousser sur `main` après l'avoir récupérée
  (`git fetch`), rebasé dessus et relancé les tests.
- Pas de pull request sauf demande explicite.
- Garder les tests verts et en ajouter pour chaque règle du noyau.
- À chaque ajout important, mettre à jour **tous** les fichiers de documentation concernés : GDD,
  TODO, `README.md` (état du projet affiché sur GitHub), `game/data/README.md`,
  `docs/GUIDE_TESTEURS.md`, les README des dossiers (`game/core/`, `game/client/`, `game/art/`,
  `serveur/`…), `docs/CATALOGUE.md`, `docs/METIERS.md` et `docs/CLASSES.md` (regénérés) et ce fichier.
- **Économiser les tokens** (demande de l'auteur) :
  - pas de vérification par plusieurs agents : préférer un script de contrôle mécanique, et les tests ;
  - écrire soi-même quand c'est faisable, plutôt que de lancer un workflow ;
  - surveillance de la limite de session : un relevé de temps en temps (toutes les ~20 min), pas de
    réveils à la minute ; s'arrêter proprement (commit + push) vers 85 %, l'auteur fixe la limite à 90 % ;
  - ne pas reprendre automatiquement un travail interrompu sans accord.
- Éditeur de cartes hors jeu : `docs/outils/editeur_cartes.html` (page autonome, aussi en ligne en artifact privé) ; à remettre à jour après tout changement de cartes avec `python3 docs/outils/regenerer.py . docs/outils/editeur_cartes.html`.
  Cartes retouchées par l'auteur dans l'éditeur (demande du 25/11/2026) : à reporter dans le jeu **et** dans
  `docs/design/retouches/cartes.json` (plan et groupes), que `docs/design/retouches/appliquer.py` repose à la fin de chaque
  script qui produit des cartes (puis `groupes/tailles.py`) ; tout nouveau script de cartes doit le lancer à la fin.
- Ne rien laisser seulement dans la session (scratchpad, worktrees) : le conteneur est éphémère,
  tout ce qui compte est commité et poussé.

## Règles de programmation

À appliquer dorénavant, et rétroactivement sur tout fichier existant qu'on modifie :

- Synthétiser le code au maximum, pour avoir le moins de lignes possible.
- Ne coder que ce que l'auteur demande ; avant tout ajout non demandé, demander d'abord en
  expliquant ce qui sera fait.
- Garder un code et des conventions de nommage lisibles par des humains.

## Commandes

Depuis `game/` (binaire Godot 4.5.1 standard) :

```sh
godot --headless --path . --import                           # une fois, dans un nouveau clone
godot --headless --path . -s res://tests/run_tests.gd        # tous les tests (RV_TESTS=mot : seulement ces fichiers)
xvfb-run -a godot --path . -s res://tools/screenshot.gd -- sortie.png [carte] [secondes] [action]
```

Captures avant/après des changements d'interface : `docs/captures/<sujet>/` (et le dossier partagé du projet). `tools/screenshot.gd` fait des captures en jeu (actions : glyphe, survol, infobulle, objet, boutique_panoplie, phase, reveil, carte, sermon,
cible, tactique, pause, options, admin, fiche, assis, joueurs, groupe, chat, amis, echange, forge…) ; `tools/art_sheet.gd` fait une planche des dessins ; `tools/simulation.gd` simule des
combats sur chaque groupe des cartes (`-- [combats] [rapport.md] [préfixes de cartes] [detail] [+niveaux] [trio]`, trio = guerrier + rôdeur + théologue ensemble,
~7 min pour tout à 10 combats).
Multijoueur : `godot --headless --path . -s res://server/server_main.gd` (serveur de développement, port
8080) et `-s res://tools/bot.gd -- ws://localhost:8080 Robotin` (un joueur automatique) ; Docker :
`serveur/README.md`.
`python3 tools/catalogue.py` regénère `docs/CATALOGUE.md` (objets, monstres par niveau et lieux, sorts, avec leurs
détails et comment les obtenir) : à relancer après tout changement d'objets, de sorts ou de monstres.
`python3 tools/equilibrage.py` regénère `docs/METIERS.md` (métiers, récolte, compétences, forge, plans) et
`docs/CLASSES.md` (Voies, sorts, races, progression) à partir des constantes des scripts et des JSON : à relancer
après tout changement de métier, de forge, de sort, de Voie, de race ou de constante de progression.

## Architecture

- `game/core/` : règles sans affichage (partagées avec le futur serveur). Commandes → événements,
  constantes dans `Protocol`. Combat : `combat.gd`, `fighter.gd`, `spell.gd`, `combat_ai.gd` ;
  butin : `items/loot.gd` ; données : `data/game_data.gd` (validation des JSON).
- `game/client/` : rendu isométrique, interface, fenêtres.
- `game/data/` : contenu en JSON (cartes, monstres, sorts, objets, panoplies, passages, races, voies,
  métiers, quêtes), format décrit dans `game/data/README.md`. Quêtes : `core/quests/`.
- Assets bruts de l'auteur (sprites PixelLab…) : `assets/` à la racine, hors de `game/` ; planches du jeu tirées vers `game/art/sprites/`.
- Dessins : SVG `.svgt` paramétrés, manifeste `art.json` + fragments `art/manifestes/*.json`
  fusionnés par `Art.manifest()` (un fragment par lot de production, pour éviter les conflits).

## Où en est le projet

Phase 2 (alpha solo), en deux tests :

- **Alpha test 1 : les mécaniques.** Chantiers dans l'ordre : contenu du monde (3), puis
  interface (4) et quêtes (6) en derniers avant le lancement. XP de combat ×3,5 jusqu'au 29/10/2026 (supprimé par la refonte de la progression).
- **Alpha test 2 : la progression.** **Refonte décidée le 29/10/2026** (GDD § 4.5, lots dans la TODO) :
  plus de niveaux de personnage, d'arme ni de métier ; réputation (débloque) et points de maîtrise
  (à répartir dans les sorts ou compétences) par classe et par métier ; une classe active à la fois,
  changée hors combat ; caractéristiques gagnées par la pratique et plafonnées ; Chance → Perception,
  Sagesse supprimée ; équipement sans condition ; maîtrise de métier = qualité, jamais d'échec.
  Plus art et son (5). **Lots 0 à 3 faits sur `main`** (29/10/2026, GDD § 4.5 « Où en est la
  refonte ») : `Character.classes` / `earned` / `practiced`, commandes `changer_voie` et `maitriser`,
  protocole v8 ; gains par action en combat (`Progression`, `Combat.practice`, facteur de
  difficulté), rangs de maîtrise (`Spell.mastered`, champ `maitrise`), sorts de rang II
  (`sorts_rang_2`, Cri de guerre et Fendoir validés) ; objets sans conditions, prix selon le palier,
  menace des monstres affichée (`MapView.threat_line`) ; plafond 300 par caractéristique, plus de bonus
  de caractéristiques de race ni d'équipement de départ (demande de l'auteur). **Lot 4 (métiers) fait le
  02/11/2026** : réputation, points et compétences par métier (`Character.jobs`, `Profession.SKILLS`,
  `Profession.reputation_gain`), récolte ouverte, `maitriser` avec `metier`/`competence` ;
  temps de récolte selon le palier (`Profession.harvest_time`, fini par `World.update`), protocole v12 ;
  agriculteur, herboriste, pêcheur (`docs/design/recolte/produire.py` : 3 cartes autour de Hautepierre, coins
  de pêche `GameMap.FISHING_CHARS` sur chaque point d'eau).
  Lot 5 (quêtes et maîtres) fait le 10/11/2026 sur `dev`.

État des chantiers :

1. Fondations du combat — **fait** (crits, bonus/malus, poison, poussée/attirance, glyphes, pièges
   invisibles, IA distance et soutien). Le modèle de sorts voie/rang passe à l'alpha 2.
3. Contenu du monde — **systèmes faits** (paliers de monstres, mini-boss à phases, Pierres de Passage
   payantes — toutes connues dès le début pendant la phase de test, `World.ALL_PASSAGES_KNOWN` —,
   point de résurrection, carte du monde qui montre tout dès le début, minicarte façon Dofus Rétro :
   vignettes `MapThumbnail`, molette, glisser, icônes `MapIcons`, drapeaux au clic droit).
   **Conception entièrement validée par l'auteur** (mini-boss révisés compris) :
   `docs/design/chantier3_brouillon/` (document, JSON par lot, scripts `src/build.py` et
   `src/controle.py`). Cases de placement prédéfinies par carte **faites** (calque `placement`,
   GDD § 7.1, outil `game/tools/placement.py`). **Production par lots en cours** : les trois zones de départ
   faites (Brumerive, Crasse-Roc, Sylvebrume ; `src/produire.py`, `src/cartes.py`,
   `src/plans_<lot>.py`), Hautepierre (`src/plans_hautepierre.py`, `peupler` pour les groupes et
   PNJ), les variantes et les métiers (`src/metiers_production.py`) : **tout le contenu est produit**.
   Décors de ville dessinés. Variantes dans les repaires des mini-boss une fois vaincus (groupes
   `apres_boss`). Intégration faite (`tools/simulation.gd`, `docs/design/simulation_combats.md`) :
   ajustements d'équilibrage reportés après l'alpha test 1, d'après les retours des joueurs (TODO).
4. Interface et confort : **mode tactique en combat** (GDD § 14.3), menu pause et options
   (`client/options.gd`, `user://options.cfg`) **faits** ; **bandes latérales façon Dofus 2**
   (`client/world/screen_layout.gd` : carte à l'échelle, rien sur la zone de jeu) **faites** ; socle commun des fenêtres (12/11/2026 : une grande taille fixe, cadre, × et onglets communs, `UiTheme.window_frame`, GDD § « Fenêtres à taille fixe ») **fait** ; 4 thèmes de couleurs au choix dans les options, Pierre et argent par défaut (`UiTheme.THEMES`, `set_theme`, `themed` pour les styles créés par les fenêtres, `Options.ui_theme`) **faits** ; finitions (boutons grisés expliqués par `UiTheme.lock`, listes à lignes entières et consignes des listes vides par `UiTheme.list_helpers`) **faites**, et problèmes propres à chaque fenêtre (GDD § « Fenêtres une à une ») **faits** ; reste la fenêtre des quêtes (avec le
   chantier 6, faite) et les petits conforts (raccourcis ; infobulles d'objets comparées à l'équipement porté : faites,
   `client/ui/item_tooltip_list.gd`).
6. Quêtes : conception validée (`docs/design/chantier6_quetes.md`). **Lots 1 (système :
   `core/quests/`, journal Q, suivi, marques `!`/`?`) et 2 (tutoriels et acte I, script
   `docs/design/chantier6/produire_lot2.py`), 3 (15 secondaires, `produire_lot3.py`) et 4 (acte II,
   Conseil et Brèche, `produire_lot4.py`) faits** : tout le contenu de quêtes de l'alpha 1 est
   produit, secondaires de Hautepierre comprises (lot 5, `produire_lot5.py`) ; l'objectif de la
   quête suivie a une épingle jaune automatique (`QuestLinks.objective_pin`). Noms cliquables des textes de quête (PNJ,
   cartes, zones) qui posent un repère sur la minicarte et la carte du monde (`QuestLinks`) : faits.

**Lancement de l'alpha test 1 en préparation** (version 0.6.0, GitHub Pages) : guide des testeurs à
jour, questionnaire Google Forms créé par `docs/creer_formulaire.gs` (référence
`docs/FORMULAIRE_ALPHA1.md` ; le connecteur Drive ne lit pas les formulaires), lien vérifié dans le
bouton « Donner son avis » (`Session.FEEDBACK_URL`). Checklist : TODO, Phase 2, « Lancement de
l'alpha test 1 » : restent la passe de l'auteur dans chaque camp et l'invitation des testeurs
(gel du jeu web corrigé le 07/12/2026 : tampons WebGL épuisés par les polygones redessinés à chaque image ; la carte ne trace plus qu'en primitives et traits, `MapView._fill` / `_lines`).

**Multijoueur** : plan d'architecture dans le GDD § 16.5 (serveur Godot sans affichage qui
fait autorité, WebSocket, comptes et PostgreSQL via Supabase, client web + natif, jalons M0 à M6).
**Validé par l'auteur le 26/10/2026**, hébergement gratuit pour les tests (PC + tunnel Cloudflare
ou Oracle Always Free), VPS payant pour la bêta. **M0 fait** (GDD § 16.5, « Où en est M0 ») :
`MapInstance` / `PlayerState` dans `World` (façade solo), portée des événements
(`World.recipients`), messages JSON (`Protocol.encode`/`decode`, vérifiés sur tous les tests),
`client/net/` (`LocalConnection`, copie `ClientState` : le client ne lit plus le `World` ; tests et
outils passent par `MapView.server` puis `refresh_state()`). **Prototype M1 en place le 26/10/2026**
(GDD § 16.5, « Où en est M1 ») : serveur `game/server/` (`GameServer`, `WebSocketHost`,
`server_main.gd`), `RemoteConnection` asynchrone (`MapView._request`, réponses par
`take_replies`), autres joueurs affichés, groupe engagé caché aux autres, comptes et personnages
Supabase (`client/net/supabase.gd`, `online_config.gd` à remplir), menu « Jouer en ligne
(prototype) », Docker + tunnel Cloudflare dans `serveur/` (README : étapes de l'auteur), joueur
automatique `tools/bot.gd`. **M2 (combat de groupe) codé le 26/10/2026** (GDD § 16.5, « Où en est
M2 ») : groupes de joueurs, combat rejoint pendant le placement (épées sur la carte), tours de 30 s
en ligne, déconnexion en combat avec retour, parts d'XP, de brumes et de butin ; jeton Supabase
renouvelé (reconnexion automatique). **Fin de M2 le 27/10/2026** : inventaire consultable en
combat, verrous du combat, spectateurs, suivre un membre du groupe, position et repères des membres
sur la minicarte (protocole v4). Reste l'essai à plusieurs chez l'auteur.
**M3 (social) découpé et validé le 27/10/2026** (GDD § 16.5, « Préparation de M3 », 4 lots) : **lots 1
(chat côté serveur : `core/social/chat.gd`, commande `ecrire`, événement `message_chat`,
protocole v5) et 2 (chat côté client : onglets, ligne de saisie, préfixes, menu du pseudo dans
`client/ui/message_log.gd`), 3 (amis et ignorés dans la sauvegarde, `core/social/relations.gd`,
fenêtre `client/ui/friends_window.gd`, touche F) et 4 (signalement, table Supabase `signalements`)
faits** (protocole v6) ; reste l'essai à plusieurs chez l'auteur.
**M4 (commerce) commencé le 28/10/2026 par l'échange entre joueurs** (GDD § 16.5, « Où en est M4 ») :
`core/social/exchange.gd`, commande `echange`, fenêtre `client/ui/exchange_window.gd`, transfert tout
ou rien et sauvegarde des deux personnages en une écriture (`CharacterStore.save_characters`,
personnages liés tant qu'elle n'a pas réussi, sauvegardes une à une) ; protocole v7. Hôtel des
ventes et journal des transactions plus tard. La CI publie aussi, à chaque push sur `main`, le client natif
(release « client-natif » ; le menu principal signale une nouvelle version, `Session.BUILD_COMMIT`) et l'image du serveur de staging (`ghcr.io/ottoreg/retro-venture-serveur:staging`).

**Métiers de l'enclume** (16/12/2026, demande de l'auteur, GDD § 10.3) : forgeron (armes, outils, armure en métal :
types `*_metal`), costumier (coiffe, cape, ceinture, bottes en tissu ou en cuir) et joaillier (anneau, amulette) ;
`Forge.JOBS`, `Forge.job_of` (champ `artisan` des types), réputation, lecture des ressources (`Forge.reveals` avec métier)
et Précision par métier ; une icône par matière ; objectif `fabriquer` sans `metier` = tout objet de l'enclume (tutoriels) ;
données et icônes par `docs/design/metiers/produire.py`. Infusion et clé de donjon restent au forgeron.
**Forge personnalisée (02/11/2026, GDD § 10.4)** : équipement prédéfini réduit aux panoplies (91 objets
et les recettes du forgeron supprimés) ; enclume `&` dans les maisons, `Forge` (`core/items/forge.gd`),
`ForgeWindow`, commande `forger` (protocole v10), objets forgés = modèle `forge_<type>` + champ `forge`
de l'entrée d'inventaire (`Item.entry_template`) ; ressources de monstres avec `caracteristique`,
`matiere`, palier ; plans (`type: recette`) ; données produites par `docs/design/forge/produire.py`.
Fenêtre refaite le 03/11/2026 : sac en icônes à gauche, clic ou glisser vers 8 cases de recette
(`Forge.MAX_SLOTS` ressources différentes, quantité libre), jet obtenu à droite ; 9e case : feuille de papier → patron
(`Forge.PAPER`, `Forge.PATTERN`) ; élément d'attaque des armes selon leurs lignes ; lignes `dommages_<élément>` et
`resistance_<élément>` ; matières récoltées orientées (`docs/design/forge/matieres.py`).
Plafonds selon le palier de réputation de forgeron (07/11/2026, sur `dev`, `Forge.tier`) : 20 points de score par ligne
et par palier (160 à 800 par objet) ; PA, PM et Portée (`Forge.FIXED_STATS` : 100, 80, 60 points) perdus avant leur palier.
Réputation de forgeron (13/11/2026, sur `dev`) : 2 par palier de ressource utilisée (au moins 25 × palier de l'objet),
× 0,5 sous son palier de forgeron, × 0,75 à son palier, × 0,25 au-dessus (`Forge.reputation_factor`, gain divisé par 2 pour les tests).
Plus tard : maîtres par catégorie (armurier, tailleur, cordonnier) qui donnent des plans par quêtes.
**Infusion d'essences et infusion miroir** (10/11/2026, sur `dev`, GDD § 10.4) : `Infusion` (`core/items/infusion.gd`),
commande `infuser` (protocole v15, v16 avec les paliers de monstres), onglets Essences et Infusion de `ForgeWindow` (11/11/2026, modèle : atelier d'objets HTML), modèle `essence`, champ `exo` des entrées
d'inventaire ; réussite 100 % − score ÷ 2 (10 à 95 %), miroir à score égal au palier Maître. Valeurs provisoires.
**Panoplies d'objets forgés** (11/11/2026, sur `dev`, GDD § 10.4) : jusqu'à 3 mots clés par nom (`Forge.MAX_KEYWORDS`,
`Forge.keywords` : adjectifs regroupés par panoplie, mots de famille `mot` des monstres et de zone `Forge.ZONES` à la
majorité des ressources, `famille`/`zone` des ressources), `mots_cles` du champ `forge`, bonus `Forge.set_bonus` (barème
validé, choix provisoires) ajoutés par `GameData.set_bonuses` ; données par `docs/design/forge/panoplies.py`.
**Outils et statistiques de métier** (11/11/2026, sur `dev`, GDD § 10.4) : emplacement `outil`, 6 types d'outils dans
`Forge.TYPES` (champ `metier`, modèles par `docs/design/forge/outils.py`), stat de métier à score égal (`Forge.job_stat`,
`TOOL_STATS`, `TOOL_SCORE_PER_TIER` 60), effets par `Character.tool_stat` (récolte, forge, infusion, réputation).
**Instances de métier** (11/11/2026, sur `dev`, GDD § 10.3) : `Plots` (`core/jobs/plots.gd`), état dans le métier du
personnage (`instance` : `debloquees`, `parcelles` « x,y » → [marqueur, mûre à l'horloge réelle `World.wall_clock`]),
commandes `debloquer` / `disposer`, événement `parcelles`, protocole v17 ; cartes à champ `metier` et `emplacements`
(`GameMap.plot_cells`, `apply_plots`), copie privée par joueur (`World._plot_instance`, clé `carte@joueur`) ; Cadastre
`hautepierre_0_0` et cartes par `docs/design/instances/produire.py` ; disposition dans `JobsWindow` (bouton Instance).
**Mode admin** (11/11/2026, sur `dev`, demande de l'auteur, GDD § 6) : commande `admin` (`World._admin`, mot de passe
`World.ADMIN_PASSWORD` « 1234 », `PlayerState.admin` pour la session, instantané `admin`) : objets, brumes, réputation et
points de métier et de classe, téléportation ; `AdminWindow` ouverte depuis les options en partie ou par F2
(`OptionsWindow.map_view`), double-clic sur la minicarte (`Minimap.teleport_to`) ; protocole v18.
**Donjons** (11/11/2026, sur `dev`, GDD § 12) : champ `donjon` des cartes (vestibule), instance « carte#chef »
(`World._dungeon_owner`, `_close_dungeon`, `DUNGEON_GRACE` 15 min, `PlayerState.dungeon`), pas de réapparition ni d'élite,
réveil au vestibule, PNJ `entree` à `salle_videe` ; plan d'objet tout fait (`recette.objet`) pour la clé forgée ;
Grange du Père Fauchard par `docs/design/donjons/produire.py` (gardien sur `brumerive_1_2`).
**Zones de chasse instanciées** (02/12/2026, GDD § 6.3, `tests/core/test_chasse.gd`) : une par famille de monstres (47),
cartes `chasse_<famille>_1` à `_4` (3 groupes de 2 à 5) et `_boss` (l'élite de la famille), instance de donjon ; PNJ à
`chasses` (un chasseur par zone), liste dans `TravelWindow`, `parler` avec `chasse` contre `World.HUNT_PRICE` (500) brumes,
protocole v32 ; `docs/design/chasses/produire.py` (relance `retouches/appliquer.py`). Instance de guilde : attend les guildes.
**Paliers de monstres** (11/11/2026, sur `dev`, demande de l'auteur, GDD § 8.1) : plus de niveau de monstre ;
`palier` 1 à 5 (1 = anciens niveaux 1–6, 2 = 7–12, 3 = 13–20, 4 = 21–30, 5 = 31+), stats figées au niveau moyen de
l'ancienne tranche, `Fighter.tier`, `GameData.monster_tier` / `map_tier_range`, difficulté = paliers des monstres
contre `Progression.player_tier` (palier de réputation, Inconnu = 1) ; protocole v16. Ressources aussi en paliers (11/11/2026) : leur `niveau` vaut 1 à 5 (même table), `Forge.value` = palier × poids,
`Forge.reveals` et la réputation de forge comparent au palier de forgeron, arme forgée × (1 + 0,4 × (palier − 1)).
**Lot 6 de la refonte** (03/12/2026) : interface et documents sans niveaux (bulle des ressources, palier de forge des métiers,
catalogue en paliers sans Conditions ni XP, guide et README des données ; champ `xp` des monstres supprimé et refusé) : **refonte terminée**.
**Lot 5 de la refonte** (10/11/2026, sur `dev`) : `niveau_min` des quêtes supprimé ; maîtres des Voies (PNJ à
`explication`, un par village de départ et à Hautepierre, dessins `art/manifestes/maitres.json`).

**Tour céleste réduite (04/11/2026, sur `dev`, reportée sur `main` le 06/11/2026 à la demande de l'auteur, GDD § 12.8 « Version réduite »)** : parvis `celeste_0_0`
(Pierre de Passage `tour_celeste`, Cupidon qui lâche la `cle_celeste`, portier Saint Pierrot : champ
`entree` des PNJ), étages `tour_celeste_1` à `_5` (champ `etage_suivant` : les vainqueurs montent),
monstres `donjon` sans élite, groupes de 4 (`GameMap.MAX_GROUP_SIZE`, 6 depuis le 25/11/2026), vol de vie (`"vol"` sur un
effet de dégâts), état `exorcisme`, IA `corps_a_corps` et `chasseur`, sorts remplacés quand un monstre reste seul (champ `seul`), bond des monstres à sort de
téléportation ; groupes revenus 5 à 10 s après le début du combat (`reapparition_au_combat`), clé `par_joueur`,
Gardien des marches (`entree` sans clé) à chaque étage, réveil au parvis (champ `reveil` des cartes), Chœur de Raphaël (PNJ `don` : Calice toujours ruisselant) ; easter egg `secret` de Saint Pierrot (4 légendaires contre 1 million de brumes, à retirer avant la sortie) ; vitrine de la bêta (08/12/2026, PNJ `vitrine` Ernest Prêtàporter près de la Pierre de Hautepierre : pièces des panoplies élémentaires gratuites, boutique sans vente, `World._in_showcase`, protocole v33, à retirer après les tests) ;
12 ressources à `valeur` fixe à la forge, lignes Soins (`Fighter.soins`, `element_soins`),
Dommages/Résistance Sacré et Impie, `degats_devastateurs` (`Combat._devastate`) ; données par `docs/design/tour_celeste/produire.py`. Valeurs provisoires.

Dernière session (retours de la passe de l'auteur) :

- Retours de test : bulle de dialogue sous le bandeau, suivi de quête repliable, ligne de vue sur
  7 sorts de monstres, garde-fou de la lecture des événements (`MapView._watch_playback`).
- **Catalogue** `docs/CATALOGUE.md` (généré, ne pas éditer) : objets et obtention, panoplies,
  répartition des éléments par zone (alerte au-delà de 60 % d'une zone ou 35 % du jeu), monstres
  avec stats par niveau, lieux et phases, sorts. À regénérer après tout changement de contenu.
- **Règles de monstres** (GDD § 8.1) : un monstre à moins de 3 PM a une menace (PM + portée) d'au
  moins 7, par ses sorts à distance (jamais en allongeant la mêlée) ; un élément de dégâts dominant
  par zone (Brumerive Tempête, Crasse-Roc Flamme, Sylvebrume Givre puis Acier, Hautepierre
  mélangée), Acier 33 % du jeu. Un sort qui change d'élément donne au monstre la caractéristique
  du nouvel élément à la valeur de l'ancienne.
- **Combat** : historique (`client/ui/message_log.gd`, canaux combat et commerce prêts pour le chat, touche H, signal `MapView.combat_logged`),
  dégâts, soins, boucliers et poisons à la couleur de leur élément (historique et chiffres
  flottants), survol des glyphes et des pièges alliés (sort, lanceur, tours restants).
- **Identité des Voies pour l'alpha 1** (GDD § 4.3, `tests/core/test_class_kits.gd`) : Arcaniste
  Flamme / Givre / Tempête, kit entièrement remplacé (effets `composition_etats` et `creer_sort` :
  *Composition*, qui ouvre une grille des combinaisons, `CombatHud.open_composition`, à la place de
  *Braise* et *Frimas* ; *Fusion arcanique* à 2 PA, 10 sorts créés à 4 PA, 2 places, le plus ancien part ;
  `Fighter.element_states`, `created_spells` ; anciens sorts supprimés le 12/11/2026 ;
  barre : orbes `CombatHud.ElementOrbs` et places vides « ? »), *Charge* du Guerrier (effet `charge`,
  `Combat.charge_path`), *Collet* du Rôdeur (piège), *Absolution* du Théologue (`retrait_etats` ;
  les effets des phases ont `retirable: false`). L'IA ignore les sorts de composition. Tempête de
  l'Arcaniste ajoutée le 12/11/2026 sur `dev` (6 fusions de plus, effet `rebond`, Agilité principale
  autant que l'Intelligence et la Perception, GDD § 4.3). Rangs de maîtrise de l'Arcaniste (14/11/2026, sur `dev`) : sorts créés
  maîtrisables (`GameData.masterable_spells`), `bonus_etats` et `places_crees` de `maitrise`
  (`Fighter.state_bonus`, `created_slots`), effets à `premier_lancer`.
- **Démoniste, Impie / Flamme** (20/11/2026, GDD § 4.3, `tests/core/test_demoniste.gd`) : 7e classe, 20 sorts `demoniste_*` et 7
  sorts de serviteurs, passif *Pacte de feu* (à revoir) ; serviteurs joués par le joueur (`Fighter.master`, `Combat._summon`,
  champ `serviteur` des commandes, `MapView.acting_id`), embrasement par dimension (`Combat.embers`, `_ember_variant`, `_ignite`,
  champs `embrase` / `calcinee`), protocole v20 ; données par `docs/design/demoniste/produire.py`, captures `docs/captures/demoniste/`.
- **Paladin, Sacré / Tempête** (21/11/2026, GDD § 4.3, `tests/core/test_paladin.gd`) : 8e classe, 20 sorts `paladin_*`,
  passif *Saint Paratonnerre* ; auras qui suivent leur lanceur (`Combat.auras`, `_refresh_auras` : bonus continus),
  balises et arcs (`Combat.beacons`, `arcs()`, `link_beacons` partagé avec `MapView._draw_paladin_marks`, coups d'arc une
  fois par arc et par tour, `_enter_cells`), projectiles renforcés (`arcs_crossed`), les monstres évitent les arcs
  (`reachable_cells`) ; protocole v21 ; données par `docs/design/paladin/produire.py`, captures `docs/captures/paladin/`.
- **Myrmidon, Acier / Givre** (21/11/2026, GDD § 4.3, `tests/core/test_myrmidon.gd`) : 9e classe, 20 sorts `myrmidon_*`, passif *Point de
  mire* (aura de provocation) ; états `provoque` (malus `valeur` %, `Combat.provoker_for_ai` pour l'IA), `assomme` (tour passé,
  une fois par cible, `Fighter.boss` : −3 PA), `garde`, `carapace_de_glace` ; crans `blindage` et `gelure` (`Fighter.stacks`,
  `Combat._stack`, champs `par_blindage` / `par_gelure`) ; terrain du combat (`Combat.terrain`, `walkable`, effets `demolition`
  et `gel`, charge `demolit` / `gele`, événement `terrain`) ; protocole v22 ; données par `docs/design/myrmidon/produire.py`,
  capture `docs/captures/myrmidon/`. Valeurs provisoires (propositions validées telles quelles, l'auteur ajustera).
- **Guerrier complet, Acier / Impie** (23/11/2026, GDD § 4.3, `tests/core/test_guerrier.gd`) : 20 sorts (3 Acier et 10 Impie
  ajoutés, plus de `sorts_rang_2`), passif *Rancune* (état `rancune`, `Fighter.RAGE_MAX`, `Combat._gain_rage`, champ `par_rancune`) ;
  Prix du sang (champ `cout_pv`, `Fighter.hp_cost`, raison `pv_insuffisants`), `vol` en %, champs `par_pv_manquant`,
  `execution`, `par_pv_payes`, rangs de maîtrise `cout_pv` et `valeurs` ; protocole v23 ; données par
  `docs/design/guerrier/produire.py`. Valeurs provisoires (propositions validées telles quelles).
- **Arcaniste complet** (23/11/2026, GDD § 4.3 « Arcaniste complet », `tests/core/test_arcaniste.gd`) : 8 utilitaires à
  `affinite` (`Spell.attuned`, appliquée par `Fighter.get_spell`), effets `recul`, `mur_de_glace` (`Combat.ICE_WALL` dans
  `terrain`), `conduction`, état `enracine`, *Écho arcanique* (2e `creer_sort`, rang `remise`, `Fighter.created_discounts`),
  passif *Virtuose* (`Combat._virtuoso`, crans `Fighter.VIRTUOSITY`), rangs 3 et 5 des sorts créés (rang `valeurs`,
  champ `voisins`) ; données par `docs/design/arcaniste/produire.py`. Valeurs provisoires.
- **Théologue complété, Sacré / Flamme** (23/11/2026, GDD § 4.3, `tests/core/test_theologue.gd`) : 20 sorts `theologue_*`
  (5 d'origine compris), passif *Faire la quête* (Foi : crans `Combat.FAITH`, `_faith_after_cast`) ; Terre consacrée (glyphe
  `consacree`, `Combat.consecrated`, `heal_boost`, soin `si_consacree`), crans `heresie` et dégâts `par_heresie` (Bûcher),
  état `commandement` (`Combat._penance` dans `_move`), effet `procession` (`_teleport`, `_swap_places`) ; protocole v24 ;
  données par `docs/design/theologue/produire.py`. Valeurs provisoires. `tools/screenshot.gd` ne lance plus de combat
  (constaté le 23/11/2026, déjà le cas avant) : pas de capture.
- **Rôdeur complet, Acier / Flamme** (23/11/2026, GDD § 4.3, `tests/core/test_rodeur.gd`) : 20 sorts (Flèche en Acier, plus de
  Tempête), passif *Rabatteur* (pièges renforcés quand on y pousse, `_trigger_trap` à `pushed`) ; Traces (effet `trace`,
  `Combat.TRACE_MAX`, `par_trace`), Mines et `detonateur` (`pieges_max`, `_traps_of`, `_rodeur_cast`), zone de piège `fil`
  (`declencheurs`), état `enchaine` (`Combat.beyond_chain`), glyphe `fumee` (`_blocks_sight`), `revelation` (`_reveal`),
  caractéristique `reduction_distance` ; rangs `pieges_max`, `zone_piege`, `duree`, `effets_au_sol`, `modifie`
  (`Spell._change_effects`) ; protocole v26 ; données par `docs/design/rodeur/produire.py`. Valeurs provisoires.
- **Ombre, Tempête / Acier** (20/11/2026, GDD § 4.3, `tests/core/test_ombre.gd`) : 6e classe, 20 sorts `ombre_*`, passif
  de classe *Coup en traître* (champ `passif` des Voies, débloqué à Apprenti, `GameData.class_passive`, `Fighter.passives`) ;
  images rémanentes (`Combat.images`, effets `image` / `court_circuit`, zone `ligne`), invisibilité (`Fighter.is_invisible`,
  `last_seen`, `Combat.hunt_cells` pour l'IA), armes d'obscurité (`arme_ombre`, `marked_by`), *Dans le dos*, Monde des ombres
  (`Fighter.shadow`, `Combat.dimension`, `_cross`, décor à 12 % de couleur, 62 % de luminosité, teinté de bleu, `Art.shadow`, 02/12/2026 ; en ligne, le serveur ne diffuse que ce que voient le camp et la dimension de chacun,
  `World.masked_events`, `Combat.masked_snapshot`) ; protocole v19. Toutes les
  classes à 50 PV et 100 d'initiative (demande de l'auteur). Valeurs des rangs provisoires ; captures `docs/captures/ombre/`.
- **Chronomancien complet, Impie / Givre** (23/11/2026, GDD § 4.3, `tests/core/test_chronomancien_temps.gd`) : 20 sorts et passif
  *Temps volé* (secondes volées `Combat.SECONDS`, `Fighter.pa_next`) ; pulsions différées (effet `pulsion`, `delai`), mémoire des
  cases et PV (`Fighter.past_cells` / `past_hp`), effets `retour`, `futur` (`Combat._send_to_future`), `arret_sur_image`, `sursis`,
  `permutation` à `tous`, compteur `Fighter.manipulations` (`Combat._manipulated`, champ `par_manipulation`), état `inamovible`,
  rangs `duree_horloge` / `par_tour`, effets `si_critique` ; protocole v23 ; données par `docs/design/chronomancien/produire.py`,
  captures `docs/captures/chronomancien/` (action `chronomancien_temps`). Valeurs provisoires (validées telles quelles).
- **Chronomancien, Voie Impie** (29/10/2026, demande de l'auteur, GDD § 4.3) : 5e Voie de l'alpha 1,
  effets `horloge` / `decalage_horaire` (`Combat.CLOCK_OFFSETS`, `clock_destination`, échange de
  place), état `insoignable`, carac `degats_infliges` ; protocole v9. Heures 3 h, 4 h et 9 h faites le
  10/11/2026 (sur `dev`) avec le tacle et l'esquive des retraits.
- **Statistiques de combat** (10/11/2026, sur `dev`, GDD § 4.4 et § 7.2, `Fighter.COMBAT_STATS`, `combat_stat`) :
  tacle / fuite (`Combat.TACKLE`, `tackle_ratio` : (fuite + 2) / (2 × (tacle + 2)), un point par 10 d'Agilité),
  retraits de PA / PM esquivés (`_landed_removal` : retrait de la cible − celui du lanceur, en %, 90 au plus),
  état `inblocable`, épines brutes et élémentaires fixes et % (`_thorns`), réduction de dégâts fixe, dégâts
  spectraux et dévastateurs fixes et % (`_part`), dommages de mêlée % (au contact) ; portés par l'équipement
  et les `caracteristiques` des monstres, lignes de forge (`Forge.STAT_WEIGHTS`) ; protocole v14. Valeurs du tacle,
  de la fuite et des retraits provisoires ; aucun monstre ni aucune ressource ne les porte encore.
- **Gabarit des classes** (15/11/2026, GDD § 4.3) : 2 Voies de 10 sorts jouables ensemble (Arcaniste : 12 + 8 utilitaires),
  passif de classe à 5 rangs à Apprenti, 2es Voies Guerrier Impie, Théologue Flamme, Rôdeur Flamme ; rythme de 30 points
  par palier, puis 1 par 800 après Légende, codé le 03/12/2026 (`Character.CLASS_POINTS_PER_TIER`) ; fiches par classe dans `docs/design/classes/`.
- Idées notées sans les faire : mana à la place des PA (GDD § 7.7, réflexion non validée) ; pistes des classes à venir et suite de la refonte de l'Arcaniste
  (GDD § 4.3) ; autres idées d'identité des classes (TODO, « Identité des classes ») ; Cape en peau d'ananas (forte résistance Flamme ; demande des
  bonus de résistance sur l'équipement, GDD § 9.2) ; PNJ qui appellent le joueur par son pseudo
  (balise `{joueur}` dans les dialogues, refusé pour l'instant).
- **Mode héros en solo** (04/11/2026, GDD § 4.6, sur `dev`) : 4 héros au plus, un contrôlé, les autres
  cachés sur sa case, toute l'équipe en combat (joué tour à tour), quête « Pour l'équipe », protocole v13.
  En ligne plus tard.
- **Export / import de la sauvegarde solo** (17/11/2026, GDD § 13.4) : menu principal, image PNG chiffrée
  (`SaveGame.to_png` / `from_png`, AES-256-CBC, clé tirée de `SaveGame.SECRET`, 3 octets par pixel).
- **Sorts et passifs du Nain et du Mycélien** (26/11/2026, GDD § 4.2) : Nain *Têtu comme une mule* (effets de passif
  `retrait_pa` / `retrait_pm`) et *Fureur des profondeurs* (champ de sort `sous_pv`, raison `pv_trop_hauts`) ; Mycélien *Sporée*
  (`Combat._spores`, `SPORES`) et *Ragot* ; 2e et 3e passifs codés le 01/12/2026 (ci-dessous).
- **Passifs de race codés** (01/12/2026, GDD § 4.2, `tests/core/test_passifs_race.gd`) : 2e et 3e passifs de chaque race
  (`passifs_suivants` des races, `GameData.race_passives` / `active_passive` / `passive_value(character, type)`),
  débloqués quand une classe atteint Compagnon puis Maître (`Character.RACE_PASSIVE_TIERS`, `unlocked_race_passives`),
  un seul actif (`Character.race_passive`, commande `choisir_passif`, protocole v30), choisi dans l'onglet Race de la
  fenêtre des sorts ; combat : `Combat.race_bonus`, `_race_turn_start`, `_racing_heart` ; Radio-mycélium : `World.radio_view`,
  `_radio_notice`. Valeurs provisoires.
- **Orc et Squelette jouables** (18/11/2026) : planches `sprites/orc.png` et `squelette.png` tirées des dossiers PixelLab
  de `assets/` (`planche_sprites.py` lit `Idle_rotations_8dir.gif`, `walking/` et `running/`), recoloriées par Voie ; départ à Crasse-Roc ; passifs
  `reduction_melee` et `deja_mort` (`Fighter.passives`), sorts `orc_cri_de_guerre` et `squelette_remonter_les_os`
  (soin `pourcent_pv`, `Combat.heal_value`) ; 2e et 3e passifs codés le 01/12/2026.
- **Géant et Arkhé jouables** (19/11/2026) : `sprites/geant.png` (cases de 144 px : `planche_sprites.py` agrandit la case
  quand l'idle fait 96 px, `Sprites.cell` / `Sprites.feet` la lisent dans la planche) et `arkhe.png` (Arkhé Flamme) ;
  départ à Brumerive et Sylvebrume ; Géant : *Carrure* (`pv_max`, `Character.max_hp`) et `geant_coup_de_semelle` ;
  Arkhé : *Cœur élémentaire* (`coeur_elementaire`, `Fighter.power` et résistance) et `arkhe_eruption`, en Flamme.
  PNJ en pixel art (20/11/2026) : planche de leur race en tunique brune réservée aux PNJ (`<race>_pnj.png`, `Rig.npc_look`).
  Variantes (20/11/2026) : une race par variante (`arkhe_acier`, `arkhe_givre`, `arkhe_tempete`, champ `variante_de`,
  boutons sous le carrousel, `_variants`), sort `arkhe_eruption_<élément>` ; Nain (`nain`, passif sans effet, pas de sort). Création : carrousel des races façon
  Dofus Rétro (`creation.gd`, `_carousel`, `_race_beside`). Prompt des Arkhés : `assets/arkhes/PROMPT.md`.
  Attaque en pixel art (19/11/2026) : 6 colonnes `strike` de plus dans la planche (`Sprites.STRIKE_FRAMES`, `has_strike`),
  pour toutes les attaques et les sorts ; toutes les races (humain et gobelin regénérés le 20/11/2026, `assets/PROMPTS_RACES.md`) ; prompts des
  autres animations : `assets/PROMPTS_ANIMATIONS.md` ; directions ouest absentes faites en miroir de l'est
  (`planche_sprites.py`, `MIRRORS`).
- **Barre de sorts rangée par le joueur** (25/11/2026, GDD § 14) : glisser-déposer sur n'importe quelle case, en combat
  (`CombatHud.bar_layout`, `_arrange_spell`), places par classe (`Character.arrange_spells`, champ `barre`), commande
  `ranger_sorts`, protocole v28 ; raccourcis par ligne ² & é " ' ( - è _ ç à ) =, Ctrl pour la 2e
  (`CombatHud.SPELL_KEYS` par position, `_key_place`).
- **Musique de fond** (22/11/2026, GDD § 14.2) : `art/musique/cobblestone_afternoon.mp3` en boucle (`Options.MUSIC`,
  lancée par `Options.apply` depuis le menu principal), volume `Options.music_volume` et `music_on` dans les options.
- **Zones de départ par camp** (GDD § 3.5, 19-24/11/2026) : une sous-zone par race, produites une à la fois et validées
  par l'auteur avant la suivante (`docs/design/sous_zones/produire_sous_zone.py <sous-zone>`, données `sz_<sous-zone>.py`,
  conception `crasse_roc.md`, `brumerive.md`, `sylvebrume.md`) ; Ossuaire des squelettes fait le 24/11/2026 (`crasse_roc_0_-1`
  à `1_-3`, Pierre `crasse_roc_ossuaire`, `maison_ossuaire`, 4 quêtes `ossuaire_*`, apparences et icônes provisoires reprises
  des dessins existants, fragment `art/manifestes/sous_zones.json`) ; Fosse aux Braillards des orcs faite le 24/11/2026
  (`crasse_roc_3_0` à `4_2`, Pierre `crasse_roc_braillards`, `maison_braillards`, 4 quêtes `braillards_*`) ;
  Hauts-Perchés des géants faits le 24/11/2026 (`brumerive_-1_0` à `-2_2`, Pierre `brumerive_hauts_perches`, `maison_hauts_perches`, 4 quêtes `hauts_perches_*`,
  agneau, os errant et taupe dessinés, `art/monstre/agneau.svgt`, `os_errant.svgt`, `taupe.svgt`) ; Comptoir de Barbe-Fendue des nains fait le 24/11/2026 (`brumerive_1_-1` à `2_-3`,
  Pierre `brumerive_barbe_fendue`, `maison_barbe_fendue`, 4 quêtes `barbe_fendue_*`) ; Bois-Farceur des mycéliens (`sylvebrume_3_0` à `4_2`,
  `maison_bois_farceur`, quête `bois_farceur_dementi`, 3 quêtes de race `bois_farceur_*` produites le 25/11/2026)
  et Sources primordiales des arkhés (`sylvebrume_0_-1` à `1_-3`, `maison_sources`, 4 quêtes `sources_*`) faits le 24/11/2026 ;
  **Mycéliens** (25/11/2026) : amanite (`mycelien`) et girolle (`mycelien_girolle`, `variante_de`) jouables, sans passif ni sort,
  départ `sylvebrume_3_0` ; sprites `assets/myceliens/<variante>/`, recoloration avec `sauf_sous` (lamelles de l'amanite gardées) ;
  condition de quête `race` remplie aussi par les variantes (`variante_de`, `QuestBook.is_available`).
- **Grandes Plaines** (24/11/2026, demande de l'auteur) : 15 cartes de steppe de plus au sud-ouest de Hautepierre
  (`grandesplaines_-4_0` à `0_3`, 17 en tout, toutes reliées entre voisines), relief, eau et récolte (agriculteur, herboriste,
  un peu de bois et de minerai) ; Courses d'Ampas (`grandesplaines_-1_0`) : 4 bandes de course et 2 enclos entre barrières (caractère `|`, obstacle `barriere`, `art/decor/barriere.svgt`) ; `docs/design/grandes_plaines/plaines.py`. **Ampas** (lot 1 de `docs/design/elevage/etapes.md`, 24/11/2026) : 8 ampas `ampa_<couleur>` et élites `grand_ampa_<couleur>`, sorts `ampa_*`, plumes `plume_d_ampa_<couleur>`, pixel art `assets/ampa/` → planche `art/sprites/ampa.png` recoloriée par robe en `ampa_<couleur>.png` par `ampas.py` (ancien dessin `art/monstre/ampa.svgt` gardé en secours ; fragment `art/manifestes/ampas.json`), groupes sur les 15 cartes (`docs/design/grandes_plaines/ampas.py`, relancé par `plaines.py`) ; valeurs provisoires. **Lot 2** (24/11/2026) : métier `eleveur` (artisanat, compétences propres `Profession.SKILLS["eleveur"]` via `Profession.skill_set`), Maître Plumard (marchand) aux Courses d'Ampas, objet `licol`. **Lot 3** (25/11/2026) : sort `apprivoiser` donné par le licol (`Combat.TAME_*`, `tame_blocker`, `tame_chance`, `_tame`),
  champ `monture` des ampas, `Fighter.tamed` (sans butin), objet `monture_sauvage` (champ `monture` de l'entrée, `Inventory.add`), `World._receive_mount`,
  événement `apprivoisement`, protocole v27. **Lot 4** (01/12/2026) : enclos (`Paddock`, `core/jobs/paddock.gd`, état `enclos` du métier
  d'éleveur), ouvert par Gaspard (PNJ à `enclos`), fenêtre `PaddockWindow`, commande `enclos`, événement `etat_enclos`, objets
  d'élevage, `monture` (dressée) et `fumier` (`fumier: true` de la commande `disposer`), protocole v29. **Lots 5 et 6** (01/12/2026) :
  monture portée (`Mount`, `core/items/mount.gd`, emplacement et type `monture`, bonus dans les `jets` par `Mount.refresh`,
  `after_fight` dans la fin de combat de `World`), commande `nature_monture`, action `nourrir` de l'enclos, `MountWindow` (bouton
  « Monture… » de l'inventaire), `MapView.RUN_FACTOR_MOUNT` et icône ; loup, cerf, grouilleur et olifant (`palier_eleveur`,
  `Fighter.breeder_tier`, raison `palier_eleveur`) apprivoisables ; protocole v31 ; lot 7 à faire.
- **Herbe et intérieurs en pixel art** (29/11/2026, zip PixelLab de l'auteur dans `assets/`) : herbe tirée par case
  (`art/sol/herbe_<palette>.png`, Cendre manque) et chemins en terre battue recolorée (`chemin_<palette>.png`), 9 maisons de race dessinées d'une image (`art/manifestes/interieurs.json`,
  plans refaits à 7 × 6 cases) ; script `docs/design/interieurs/produire.py`, à relancer après tout script qui recopie les
  plans des maisons ; `game/art/README.md`.
- **Pierre de Passage animée** (30/11/2026, zip PixelLab de l'auteur, décompressé dans `assets/pierre_passage/`) : planche de 7 images
  `art/decor/pierre_passage.png` (runes qui pulsent) à la place du SVG ; champ `images` du manifeste, défilé par `Art.draw`
  (`Art.FPS`) ; script `docs/design/pierre_passage/produire.py`.
- **Arbres du bûcheron en pixel art** (30/11/2026, zip PixelLab de l'auteur) : frêne, chêne, if, hêtre, malorme et leur souche
  (`art/recolte/`, `docs/design/recoltables/arbres.py`, `epuisees` par image dans `manifestes/arbres.json`, lu d'abord par
  `MapView._draw_resource`) ; zip intégrés décompressés dans `assets/` (`assets/README.md`). Prompts des récoltables :
  `assets/recoltables/PROMPTS.md`, des sols : `assets/sols/PROMPTS.md`.
- **Tailles des groupes** (25/11/2026, demande de l'auteur, GDD § 6) : hors donjons, chaque carte à monstres a un petit
  (1 à 2), un moyen (3 à 4) et un grand groupe (5 à 6), `GameMap.MAX_GROUP_SIZE` 6 ; `docs/design/groupes/tailles.py`
  (à relancer après tout script qui produit des cartes ; `test_petit_moyen_et_grand_groupe_par_carte`).
- Le pseudo choisi est déjà utilisé partout ; « Aventurier » (`World.DEFAULT_NAME`) n'apparaît
  que dans les tests et les captures, sans écran de création.

## Règles de design à respecter (détails dans le GDD)

- Zones de départ : monstres des paliers 1 et 2 (anciens niveaux 1–12), asymétriques entre zones (§ 3.5).
- Monstres : un palier de 1 à 5 (comme la forge, plus de niveau depuis le 11/11/2026), stats fixes ;
  élites au moins du palier de leur famille ; PA/PM fixes par famille sauf exception.
- Butin : limite par monstre partagée entre joueurs, tirage du plus prospecteur au moins prospecteur.
- Combat : cases de placement prédéfinies par carte, pour chaque camp (comme Dofus), calque
  `placement` obligatoire sur toute carte à groupes.
- Mini-boss : réapparition ≤ 60 s pendant l'alpha, phases de profils différents selon leur thème,
  jamais de soin à un changement de phase.
