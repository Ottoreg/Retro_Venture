# Retro Venture — Game Design Document (GDD)

> **Version :** 0.1 (document de cadrage)
> **Statut :** brouillon vivant, à faire évoluer à chaque jalon
> **Dernière mise à jour :** 2026-10-30

Tous les noms propres de ce document (monde, lieux, peuples, personnages) sont **provisoires**.
Voir [§ 15 Propriété intellectuelle](#15-propriété-intellectuelle) avant de les figer.

---

## Sommaire

1. [Vision](#1-vision)
2. [Piliers de design](#2-piliers-de-design)
3. [Univers et scénario](#3-univers-et-scénario)
4. [Personnage : races, classes, caractéristiques](#4-personnage--races-classes-caractéristiques)
5. [Système des Voies](#5-système-des-voies)
6. [Exploration et monde](#6-exploration-et-monde)
7. [Combat tactique](#7-combat-tactique)
8. [Monstres, butin et raretés](#8-monstres-butin-et-raretés)
9. [Équipement](#9-équipement)
10. [Métiers](#10-métiers)
11. [Quêtes](#11-quêtes)
12. [Donjons](#12-donjons)
13. [Multijoueur en ligne](#13-multijoueur-en-ligne)
14. [Direction artistique, audio, interface](#14-direction-artistique-audio-interface)
15. [Propriété intellectuelle](#15-propriété-intellectuelle)
16. [Architecture technique](#16-architecture-technique)
17. [Périmètre par phase](#17-périmètre-par-phase)
18. [Risques](#18-risques)
19. [Glossaire](#19-glossaire)
20. [Annexes : formats de données](#20-annexes--formats-de-données)

---

## 1. Vision

**Pitch :** un RPG tactique au tour par tour, vu en 2D isométrique, dans la lignée de *Dofus Rétro*,
plongé dans une **parodie affectueuse** du *Seigneur des Anneaux* : on en rit, mais on y croit. Les aventuriers
parcourent le monde à la recherche des **Reliques de l'Aube**, des objets légendaires dispersés depuis
des siècles, seules armes capables de vaincre le **Souverain Cendré** avant qu'il n'asservisse le monde.

| | |
|---|---|
| **Genre** | RPG tactique au tour par tour, puis MMORPG |
| **Vue** | 2D isométrique, carte découpée en écrans |
| **Plateforme cible** | PC (Windows / Linux / macOS) ; navigateur à étudier |
| **Mode** | Solo d'abord, puis en ligne sur serveur global avec instances |
| **Public** | Joueurs nostalgiques de Dofus Rétro et amateurs de fantasy épique, 15 ans et + |
| **Inspirations** | Dofus Rétro (gameplay, rendu), Wakfu (tactique), Le Seigneur des Anneaux (ton, thèmes), Final Fantasy Tactics |

**Ce qui doit rester vrai à chaque version :**

- Un combat se gagne par le placement et les choix, pas par les réflexes.
- Le monde donne envie d'aller voir l'écran d'à côté.
- Chaque objet rare a une histoire (lieu, monstre ou quête d'origine).

---

## 2. Piliers de design

1. **Tactique lisible.** Grille, PA/PM, portée, ligne de vue : toutes les règles se voient à l'écran.
   Aucune mécanique cachée en combat.
2. **Une quête épique, des histoires locales.** La quête principale (les Reliques) structure le monde ;
   chaque région a ses propres conflits et personnages.
3. **Progression horizontale autant que verticale.** Monter de niveau compte, mais apprendre les sorts
   les rangs de sa Voie, maîtriser des métiers et réunir des panoplies comptent autant.
4. **Économie portée par les joueurs.** Les ressources viennent des métiers et du butin ; les meilleurs
   objets non légendaires sont fabriqués, pas achetés à un PNJ.
5. **Conçu pour le multi dès le jour 1.** Même en solo, la logique de jeu tourne comme un serveur
   (voir [§ 16](#16-architecture-technique)).

---

## 3. Univers et scénario

### 3.1 Le monde : les Terres de Varn

Un continent ancien, marqué par une guerre oubliée. Les peuples libres (Humains, Elfes, Nains,
Géants, Arkhés, Mycéliens et d'autres) vivent séparés, méfiants les uns envers les autres. À l'est, au-delà des montagnes, s'étendent
les **Marches Cendrées**, une terre morte où quelque chose se réveille.

### 3.2 Histoire

- **L'Âge de l'Aube.** Les premiers peuples forgent ensemble huit **Reliques de l'Aube** : huit
  bagues, chacune porteuse d'une part de la lumière originelle.
- **La Première Ombre.** Vorhak, un roi-sorcier, veut s'approprier la lumière des Reliques pour régner
  sur toute chose. Les peuples s'unissent, le vainquent au prix d'une guerre terrible, et l'enferment
  dans sa citadelle de **Nocthrône**.
- **La Dispersion.** Pour qu'aucun peuple ne puisse un jour devenir à son tour un tyran, les Reliques
  sont séparées et cachées aux quatre coins du monde. Leur emplacement se perd dans les légendes.
- **Aujourd'hui.** Les cendres recommencent à tomber sur les terres de l'est. Des créatures corrompues
  descendent des montagnes. Vorhak, devenu le **Souverain Cendré**, s'éveille : ses servants ont
  retrouvé les huit bagues avant les peuples libres, et chacune est désormais portée par l'un de ses
  plus puissants sbires, les **Hérauts Cendrés**, dispersés aux quatre coins du monde.

### 3.3 Les Reliques de l'Aube (quête principale)

Les Reliques sont **huit bagues légendaires**. Chacune est liée à une région, un peuple, une chaîne de
quêtes et un donjon final, et elle est détenue par un **Héraut Cendré** (boss du donjon). Le joueur
les reprend une à une ; chacune donne un pouvoir unique.

**Gameplay :** les huit Reliques s'équipent **toutes en même temps**, dans huit emplacements
« Reliques » qui s'ajoutent aux deux anneaux de base du personnage (voir § 9.1). Ces emplacements
sont visibles dans l'inventaire dès le début, vides tant que la Relique n'a pas été reprise : ils
montrent au joueur ce qui reste à conquérir.

| # | Relique (bague) | Région | Peuple lié | Pouvoir envisagé |
|---|---|---|---|---|
| 1 | L'Anneau-Lanterne | Collines de Brumerive | *à réattribuer (liée aux Semi-hommes, remplacés par les Arkhés)* | Révèle les invisibles, bonus de prospection |
| 2 | La Chevalière Sans-Rouille | Hautepierre | Humains | Dégâts sacrés, brise les boucliers |
| 3 | L'Anneau de la Feuille d'Argent | Sylvebrume | Elfes | Soins de zone, résistance impie |
| 4 | L'Anneau-Enclume | Forges de Durhal | Nains | Améliore les objets, armure |
| 5 | La Bague des Cimes | Montagnes des Géants *(région à nommer)* | Géants | +PM aux alliés, poussée renforcée |
| 6 | Le Grelot Farfelu | Bois des Lutins *(région à nommer)* | *à réattribuer (liée aux Lutins, remplacés par les Mycéliens)* | Échange de place, esquive |
| 7 | Le Sceau du Contremaître | Fosses de Crasse-Roc *(à définir)* | Gobelins et Orcs | +PA au premier tour, intimidation |
| 8 | L'Anneau des Morts | Marais Gris | Squelettes | Domine les morts-vivants |

L'ordre d'obtention est libre pour les six premières, puis imposé pour les deux dernières ; les huit
sont requises pour affronter le Souverain Cendré à Nocthrône.

### 3.4 Les trois camps et l'arc de l'alliance

Au début du jeu, les peuples sont loin d'être unis. Chaque race jouable appartient à un **camp**, et
les premières quêtes des trois camps **s'opposent**. Elles se rejoignent quand tous les peuples
comprennent qu'ils veulent la même chose : abattre le Souverain Cendré.

| Camp | Race de l'alpha | Races de Phase 3 | Situation au départ |
|---|---|---|---|
| **Allié** | Humains | Nains, Géants | Défendent leurs terres contre les raids gobelins et pensent que les gobelins sont *le* problème. |
| **Ennemi** | Gobelins | Orcs, Squelettes (morts-vivants) | Main-d'œuvre corvéable du Souverain Cendré : raids et pillages sur ordre, contremaîtres tyranniques, aucune reconnaissance. |
| **Neutre** | Elfes | Arkhés, Mycéliens | « Ce n'est pas notre guerre. » Se tiennent à l'écart, observent, et ne s'en mêlent que si leur forêt est menacée. |

Trois races par camp : une dès l'alpha, deux en Phase 3. Orcs et Squelettes sont déjà jouables pour les tests
(18/11/2026 : sprites, départ à Crasse-Roc, 1er passif et sort racial ; valeurs validées par l'auteur :
Peau épaisse −10 % de dégâts de mêlée reçus ; Cri de guerre 3 PA, +10 % de dégâts aux alliés à 2 cases
pendant 2 tours, relance 4 ; Remonter les os 2 PA, relance 3). Géants et Arkhés (Flamme) aussi, depuis le
19/11/2026 (sprites, départ à Brumerive et Sylvebrume ; Géant : Carrure et Coup de semelle codés, 3 PA, Acier 5-8,
poussée 2, relance 2 ; Arkhé : Cœur élémentaire, +5 % de dégâts et de résistance dans l'élément de sa variante, et Éruption, 3 PA, dégâts
de son élément 4-7 aux ennemis à 1 case, relance 3). Depuis le 20/11/2026 : les 4 variantes de l'Arkhé (Flamme,
Acier, Givre, Tempête, choisies sous le carrousel) et le Nain (départ à Brumerive, passif affiché sans effet, pas de sort). **L'Arkhé remplace le Semi-homme** (décision de l'auteur
du 19/11/2026, le Semi-homme faisant trop « humanoïde classique »). Les Nains et les Orcs jouent leur
cliché attendu (bourrus, brutaux) ; les quatre autres peuples de Phase 3 :

- **Géants (allié)** : anciens gardiens des montagnes, alliés historiques des humains. Lents à se
  décider, impossibles à arrêter une fois lancés ; ils cognent les plafonds des maisons humaines.
- **Squelettes (ennemi)** : soldats de la Première Ombre relevés par le Souverain Cendré. Ils servent
  par habitude plus que par conviction, réclament en vain leur retraite et découvrent à l'acte II
  qu'on ne leur a jamais demandé leur avis… même pas pour mourir. Pas de choix mâle / femelle mais une
  **variante selon la race d'avant la mort** (décision de l'auteur du 23/11/2026) : deux variantes seulement,
  le **petit squelette** (taille humaine) et le **grand squelette** (taille du Géant).
- **Arkhés (neutre)** : élémentaires nés des forces du monde, quatre variantes à la place du choix
  mâle / femelle, une par élément du jeu (métal / Acier, feu / Flamme, orage / Tempête, glace / Givre) ;
  les quatre sont dessinées et jouables (20/11/2026).
- **Mycéliens (neutre)** : hommes-champignons, qui **remplacent les Lutins** (décision de l'auteur du
  23/11/2026). Trois formes à la place du choix mâle / femelle, comme les Arkhés : **cèpe**, **girolle** et
  **amanite**. Parodie (validée le 23/11/2026) : reliés par leurs racines, ils forment le réseau de commérages
  de la forêt, savent tout ce qui se passe partout et n'en font jamais rien ; ils renient les morilles
  grincheuses de Sylvebrume, cousines mal élevées. Neutres par paresse plus que par principe (« on n'était pas au courant »,
  alors qu'ils l'étaient), ils colportent les ragots d'un camp à l'autre.

**Arc narratif :**

1. **Acte I — Chacun pour soi** (niveaux 1 à ~12). Une zone de départ et une chaîne de quêtes par
   camp. Les objectifs se croisent et s'opposent : les humains doivent repousser le raid que les
   gobelins ont pour mission de mener, pendant que les elfes chassent les deux de leur lisière. On
   affronte des **PNJ** de l'autre camp, jamais d'autres joueurs.
2. **Acte II — La révélation** (~12 à 25). Chaque camp découvre, par son propre chemin, le vrai plan
   du Cendré : retrouver les Reliques et asservir tout le monde, ses propres troupes comprises. Les
   gobelins comprennent qu'ils seront sacrifiés les premiers, les elfes que la forêt ne sera pas
   épargnée, les humains que les raids gobelins n'étaient qu'un symptôme.
3. **Acte III — L'alliance** (25 et plus). Les chaînes de quêtes convergent à Hautepierre : naissance
   du **Conseil des Peuples Libres** (avec un siège pour les gobelins, au grand désarroi de tout le
   monde) et début de la vraie quête des Reliques.

Ressorts parodiques : le syndicat gobelin qui découvre ses droits, le conseil elfe qui délibère
depuis trois siècles sur l'opportunité de délibérer, les humains persuadés d'être les héros de
l'histoire.

**Conséquences de gameplay :**

- Chaque race porte un `camp` dans ses données ; la zone de départ et la chaîne de quêtes en dépendent
  (une zone par camp, une sous-zone par race, § 3.5).
- Avant l'acte III, les villes des autres camps sont hostiles (gardes PNJ agressifs) ; ensuite, libre
  accès.
- Réputation par camp : envisagée dès que les quêtes de l'acte I le demandent, sinon en Phase 3.
- Multijoueur : voir § 13.3 (groupes entre camps).

#### Antagoniste et factions

- **Le Souverain Cendré (Vorhak)** : boss final. Il n'apparaît que par ses lieutenants jusqu'à la fin.
- **Les Hérauts Cendrés** : les huit plus puissants sbires du Souverain, chacun porteur d'une Relique
  et boss de son donjon. Ce sont aussi les supérieurs directs des gobelins pendant l'acte I.
- **Les Corrompus** : monstres touchés par les cendres (versions plus fortes des monstres normaux).
- **Le Conseil des Peuples Libres** : formé à l'acte III, « hub » de la quête principale ensuite.

### 3.5 Régions (provisoires)

| Région | Ambiance | Niveaux | Phase |
|---|---|---|---|
| Collines de Brumerive | Campagne humaine, village de départ du camp allié | 1–12 | Alpha |
| Galeries de Crasse-Roc *(nom provisoire)* | Campement et mines gobelins au pied des montagnes, départ du camp ennemi | 1–12 | Alpha |
| Lisière de Sylvebrume | Avant-poste elfe en bordure de forêt, départ du camp neutre | 1–12 | Alpha |
| Sous-zones de race *(à nommer)* | Ajoutées aux trois zones de départ, une par race (voir ci-dessous) | 1–12 | Long terme |
| Hautepierre et ses environs | Cité humaine fortifiée ; terrain d'affrontement (acte II) puis de l'alliance (acte III) | 12–30 | Alpha |
| Grandes Plaines *(demande de l'auteur, 15/11/2026)* | Zone commune à toutes les races, comme Hautepierre : steppes où vivent les ampas, montures du jeu (§ 10.3, Éleveur) ; au sud-ouest de Hautepierre, 17 cartes (`grandesplaines_-4_0` à `0_3`, 15 ajoutées le 24/11/2026 par `docs/design/grandes_plaines/plaines.py` : relief, eau et récolte, sans monstres ni PNJ ; Courses d'Ampas refaite le même jour : 4 bandes de course entre barrières et 2 enclos ; ampas posés le même jour, lot 1 de `docs/design/elevage/etapes.md`) | à définir | Cartes en place |
| Sylvebrume (cœur de la forêt) | Forêt elfique ancienne et brumeuse | 25–40 | Long terme |
| Forges de Durhal | Montagnes et cités naines souterraines | 25–45 | Long terme |
| Montagnes des Géants *(à nommer)* | Cimes, forteresses taillées à la mesure des Géants | 30–50 | Long terme |
| Plaines d'Orvent | Steppes de cavaliers | 35–55 | Long terme |
| Marais Gris | Marécages hantés, ruines | 50–70 | Long terme |
| Marches Cendrées / Nocthrône | Terre désolée, citadelle | 70–100 | Long terme |

#### Une zone de départ par camp (décision de l'auteur du 19/11/2026)

Il n'y a plus une zone de départ par race (9 prévues) mais **une par camp** : toutes les races d'un
camp commencent dans la même zone, **agrandie** pour que chaque race y ait sa **propre sous-zone
thématique** (son village ou campement, son décor, ses monstres et PNJ à son image).

| Camp | Zone de départ | Sous-zones de race |
|---|---|---|
| Allié | Collines de Brumerive | Humains (zone actuelle), Nains, Géants |
| Ennemi | Galeries de Crasse-Roc | Gobelins (zone actuelle), Orcs, Squelettes |
| Neutre | Lisière de Sylvebrume | Elfes (zone actuelle), Mycéliens, Arkhés |

- Chaque race démarre sur la première carte de sa sous-zone (`carte_depart`), qui a **sa propre Pierre de
  Passage, sa maison et son enclume** (décision de l'auteur du 23/11/2026) ; les sous-zones sont reliées à pied.
- La chaîne de quêtes de l'acte I reste **par camp** ; chaque sous-zone peut ajouter ses quêtes de race.
- Chaque sous-zone respecte les règles des zones de départ (paliers 1 et 2, aucun palier vide), et les
  joueurs d'un même camp se croisent dès le début.
- Gabarit d'une sous-zone : environ 6 cartes, paliers 1 et 2, 3 familles de monstres et leurs élites (une par
  famille, règle du jeu), un mini-boss, 3 quêtes de race qui mènent à la chaîne commune du camp, une secondaire.
  Production une sous-zone à la fois, validée par l'auteur avant la suivante (24/11/2026) :
  `python3 docs/design/sous_zones/produire_sous_zone.py <sous-zone>` (données dans `sz_<sous-zone>.py`) ; les cartes
  gardent l'id de la zone (`crasse_roc_0_-1`), pour la carte du monde.

**Crasse-Roc agrandie** (validée par l'auteur le 19/11/2026 ; Ossuaire produit le 24/11/2026 ; Fosse aux Braillards produite le 24/11/2026, à valider) :

- **Orcs, à l'est** (depuis le Puits des Vampipistrelles ou le Poste avancé de la Milice) : cartes `crasse_roc_3_0` (départ) à `crasse_roc_4_2` (tribune du boss) : *la Fosse aux
  Braillards*, camp de guerre sur des coulées de scories ; arène où l'on se bat pour savoir qui crie le plus
  fort, fours à ferraille, chef de guerre qui tient des réunions… de hurlements. Flamme dominante.
- **Squelettes, au nord** (depuis l'Entrée des galeries et le Crassier ; l'ouest de Crasse-Roc est occupé par
  Hautepierre sur la carte du monde) : cartes `crasse_roc_0_-1` (départ) à `crasse_roc_1_-3` (crypte du boss) : *l'Ossuaire de la Première
  Ombre*, vieux champ de bataille et catacombes ; « Caisse de retraite des Trépassés » qui ne verse jamais
  rien, gradés morts qui font encore l'appel. Un peu de Givre ou d'Impie.

**Brumerive agrandie** (validée par l'auteur le 23/11/2026 ; Hauts-Perchés et Comptoir de Barbe-Fendue produits le 24/11/2026, à valider) :

- **Nains, au nord** (depuis les Champs de l'est ou le Verger des Pommeaux) : cartes `brumerive_1_-1` (départ) à `brumerive_2_-3` (salle du boss) : *le Comptoir de
  Barbe-Fendue*, mine à ciel ouvert dans les collines ; colonie naine venue « faire affaire » avec les
  humains, galeries, monte-charges, guilde des mineurs qui facture chaque coup de pioche, même ceux des
  autres. Un peu d'Acier.
- **Géants, à l'ouest** (depuis la Place du village ou les Rives de la Brume) : cartes `brumerive_-1_0` (départ) à `brumerive_-2_2` (aire du boss) : *les Hauts-Perchés*,
  corniches et falaises ventées au-dessus de la Brume ; maisons humaines où les Géants se plient en
  quatre, vieux gardien qui met trois jours à finir sa phrase, troupeaux de moutons géants. Tempête et Acier.

**Sylvebrume agrandie** (validée par l'auteur le 23/11/2026 ; Bois-Farceur et Sources primordiales produits le 24/11/2026, à valider) :

- **Mycéliens, à l'est** (depuis le Bosquet des Cerfs ou la Scierie de Brumerive) : cartes `sylvebrume_3_0` à `sylvebrume_4_2` (quêtes de race écrites, produites quand la race existera) : *le Bois-Farceur*
  (nom proposé pour les Lutins, à revoir), sous-bois de ronds de champignons et de mycélium où circulent
  les commérages de la forêt ; peut devenir le « Bois des Lutins » de la relique du Grelot Farfelu.
- **Arkhés, au nord** (depuis la Clairière de la Lisière ou la Futaie ancienne) : cartes `sylvebrume_0_-1` (départ de toutes les variantes) à `sylvebrume_1_-3` : *les Sources
  primordiales*, clairière où jaillissent les quatre éléments, une source par variante (forge, brasier,
  orage, glacier) ; monstres : élémentaires « mal éclos » qui se disputent sur le meilleur élément.
  Éléments mélangés, exception à la dominante de la zone.

#### Paliers de niveau des zones de départ

**Depuis le 11/11/2026** (demande de l'auteur) : les monstres n'ont plus de niveau mais un **palier de
1 à 5**, comme la forge (1 = anciens niveaux 1 à 6, 2 = 7 à 12, 3 = 13 à 20, 4 = 21 à 30, 5 = 31 et plus) et des caractéristiques fixes (§ 8.1). Les tranches 1–3 et 4–6
des zones de départ forment le palier 1, 7–9 et 10–12 le palier 2 ; ce qui suit sur les niveaux de
monstres décrit l'ancien système.

**Alpha 2 (§ 4.5)** : le personnage n'a plus de niveau ; ces paliers deviennent des **paliers de
difficulté**, mesurés par le niveau des monstres, qui reste leur menace. Ils guident le joueur
(affichés sur la carte du monde et dans la bulle des groupes) et règlent les gains de progression.

- Chaque zone de départ couvre **toute la plage 1–12**, par paliers de 3 niveaux : **1–3, 4–6, 7–9,
  10–12**. Chaque palier a des monstres dans chaque zone : un personnage peut toujours progresser
  dans sa zone, quelle que soit sa race.
- **Pas de symétrie imposée** : une zone peut compter plus ou moins de monstres (espèces, groupes,
  cartes) d'un palier que les autres. C'est voulu : chaque race a sa propre progression (une zone
  généreuse en bas niveau et rude à la fin, une autre l'inverse…). La seule règle est qu'aucun palier
  ne soit vide.
- Les élites restent au-dessus du palier de leur famille (environ +3 à +5 niveaux).
- **Niveaux variables dans une famille** : les membres d'une famille (élites exceptées) apparaissent
  à n'importe quel niveau de la tranche de leur palier, avec une **répartition propre à chaque
  famille**. Une famille « faible » du palier tire surtout des niveaux bas, une famille « forte »
  surtout des niveaux hauts. Exemple à Crasse-Roc (palier 1–3) :

  | Famille | Niveau 1 | Niveau 2 | Niveau 3 |
  |---|---|---|---|
  | Rat des galeries (faible) | souvent | un peu | parfois |
  | Grouilleur (fort) | rarement | un peu | souvent |

  Voir § 8.1 pour ce que le niveau change sur le monstre.
- **État actuel** : **Brumerive est produite** (lot du chantier 3) avec ses quatre paliers : loups
  1–3, frondeurs 4–6, pillards et épouvantails 7–9, briseurs 10–12, une élite par famille et le
  mini-boss Krasbouk (niveau 12). **Crasse-Roc aussi** : rats et grouilleurs 1–3, vampipistrelles
  4–6, miliciens de Hautepierre 7–9, contremaîtres zélés 10–12, élites et le Balourd des Abîmes
  (niveau 12). **Sylvebrume aussi** : morilles 1–3, cerfs et arbres vivants 4–6, bûcherons 7–9,
  tisseuses 10–12, élites et la Mère-Toile (niveau 12). Les trois zones de départ sont produites.
  **Hautepierre (13–30) aussi** : 19 cartes reliées aux zones de départ par trois portes et une
  Pierre de Passage (20 brumes), une famille par palier (détrousseurs, trolls, corbacs, gargouilles,
  Cendrillons, olifants), leurs élites, trois variantes corrompues et le boss Grondin (niveau 30).
  Le lot Métiers a posé les nouvelles ressources sur les cartes : **tout le contenu du chantier 3
  est produit**.

### 3.6 Ton

**Parodique, mais un minimum sérieux.** Le jeu détourne les codes du *Seigneur des Anneaux*
(la quête interminable, les prophéties, les elfes hautains, les nains bourrus, les géants pas très
fins, les hommes-champignons qui savent tout et ne font rien, les orcs braillards, les morts-vivants qui ne savent plus pourquoi ils se battent, les méchants très méchants), à la manière dont Dofus joue sur les mots et
les références.

- **L'humour** passe par les noms (jeux de mots, détournements, comme les classes de Dofus), les
  dialogues des PNJ, les quêtes secondaires, les descriptions d'objets.
- **Le sérieux** est réservé à la quête principale et aux enjeux du monde : le Souverain Cendré est
  une vraie menace, les combats et la progression ne sont jamais tournés en dérision.
- **Règle d'or :** on se moque des clichés, jamais du joueur ; une blague ne doit pas casser la
  cohérence du monde ni le gameplay.
- Parodier ne veut pas dire copier : aucun nom, personnage ou citation de Tolkien (voir § 15).

---

## 4. Personnage : races, classes, caractéristiques

> Chiffres actuels (stats des Voies, sorts, passifs, constantes de progression) : [CLASSES.md](CLASSES.md),
> généré par `game/tools/equilibrage.py`.

### 4.1 Création de personnage

Le joueur choisit : **race**, **Voie de départ** (classe), **sexe/apparence** (couleurs, quelques
variantes de tête), **nom**. Race et classe sont indépendantes : toute combinaison est autorisée.
Un personnage a **une seule classe active à la fois**, changée hors combat ; une autre classe
s'ouvre à un palier de réputation (refonte du 29/10/2026, § 4.5 et § 5). On commence sans
équipement, avec 20 brumes.

### 4.2 Races

Une race apporte un passif racial et un sort racial (plus de bonus de caractéristiques depuis le
29/10/2026, plus bas). Elle ne bloque aucune classe. L'impact doit rester modéré (environ 5 à 10 % de puissance) pour ne pas imposer de
combinaisons « optimales ».

**Trois passifs par race** (règle de l'auteur du 15/11/2026, pour toutes les races) : le 1er est
débloqué dès la création, le 2e quand une première classe du personnage atteint le palier Compagnon
(2/5), le 3e quand une première classe atteint le palier Maître (4/5). **Un seul passif actif à la
fois**, choisi par le joueur et changé **seulement hors combat**, comme le kit de sorts. Le passif du
tableau des races ci-dessous est le 1er ; les 2e et 3e (validés le 15/11/2026) suivent, un de combat et un hors
combat par race, tous du même ordre de puissance (5 à 10 %) : le choix reste une question de style.
Valeurs provisoires, passe d'équilibrage plus tard (demande de l'auteur). **Codés le 01/12/2026** : le choix se fait
dans la fenêtre des sorts (onglet de la race, bouton « Rendre actif », hors combat) ; une classe quelconque au palier
suffit. Précisions de codage : *Le dernier espoir* seulement si son camp comptait au moins 2 joueurs ou héros (sinon il
serait permanent en solo) ; *Rancunier* : le dernier ennemi qui lui a infligé des dégâts directs ; *Barbe protectrice* :
un coup critique reçu fait 10 % de moins ; *Repousse* : « n'a pas bougé » = n'a pas marché (être poussé ne compte pas) ;
*Syndiqué* : à l'achat seulement ; *Radio-mycélium* : un point rouge par groupe sur les cartes voisines de la minicarte (mis à
jour à chaque changement de carte), un message dans le chat quand un mini-boss de la zone réapparaît.

| Race | 2e passif (Compagnon) | 3e passif (Maître) |
|---|---|---|
| Humain | *Héros autoproclamé* : +5 % de réputation de classe | *Le dernier espoir* : +10 % de dégâts quand il est le dernier allié debout |
| Gobelin | *Syndiqué* : −10 % sur les prix des marchands (convention collective) | *Droit de retrait* : +1 PM au début de son tour s'il est au contact d'un ennemi |
| Elfe | *Lignée ancienne* : +10 % de réputation dans les métiers de récolte | *De haut* : +5 % de dégâts sur les cibles à 5 cases ou plus |
| Nain | *Naindustriel* : +10 % de réputation de forgeron | *Barbe protectrice* : −10 % de dégâts critiques reçus |
| Orc | *Rancunier* : +5 % de dégâts sur le dernier ennemi qui l'a frappé | *Brute* : +10 % de tacle finaux |
| Arkhé | *Brique première* : +5 % de score à la forge et à l'infusion sur les lignes de Dommages et de Résistance de son élément | *Cœur qui s'emballe* : chaque sort de son élément lancé donne +2 % de dégâts de cet élément, 5 fois au plus, tout le combat |
| Géant | *Grandes enjambées* : +20 % de vitesse de marche hors combat | *Inébranlable* : ne peut être ni poussé ni attiré |
| Squelette | *Pas d'estomac* : −50 % de dégâts de poison | *Sans muscles à fatiguer* : −10 % de temps de récolte |
| Mycélien | *Radio-mycélium* : voit sur la minicarte les groupes des cartes voisines et sait quand un mini-boss de la zone est réapparu | *Repousse* : régénère 3 % de ses PV max au début de son tour, 6 % s'il n'a pas bougé au tour d'avant |

**Les 9 races du jeu** (validées) : trois par camp (voir § 3.4). Une par camp dès l'alpha, les six
autres (Nains, Orcs, Arkhés, Géants, Squelettes, Mycéliens) en Phase 3.

| Race | Camp | Passif | Sort racial | Phase |
|---|---|---|---|---|
| **Humain** | Allié | *Polyvalence* : +10 % de réputation de métier | *Ralliement* : +2 PA ce tour (sur soi en solo ; sur un allié en multi) | Alpha |
| **Gobelin** | Ennemi | *Chapardeur* : +20 prospection et +20 % de brumes en fin de combat | *Coup bas* : dégâts Tempête au contact et −1 PM au prochain tour de la cible | Alpha |
| **Elfe** | Neutre | *Œil perçant* : +1 portée sur les sorts à distance | *Pas léger* : téléportation jusqu'à 3 cases | Alpha |
| **Nain** | Allié | *Têtu comme une mule* : +20 d'esquive des retraits de PA et de PM (à la place de *Peau de pierre*, 26/11/2026) | *Fureur des profondeurs* : +15 % de dégâts 2 tours, seulement sous 50 % de PV (2 PA, relance 4) | Phase 3 (jouable pour les tests) |
| **Orc** | Ennemi | *Peau épaisse* : réduction des dégâts de mêlée | *Cri de guerre* : bonus de dégâts aux alliés proches | Phase 3 |
| **Arkhé** (élémentaire) | Neutre | *Cœur élémentaire* : +5 % de dégâts et de résistance dans l'élément de sa variante | *Éruption* : dégâts de son élément 4-7 aux ennemis à 1 case (3 PA, relance 3) | Phase 3 (jouable pour les tests) |
| **Géant** | Allié | *Carrure* : +10 % de PV max | *Coup de semelle* : dégâts Acier au contact, repousse la cible de 2 cases | Phase 3 |
| **Squelette** (mort-vivant) | Ennemi | *Déjà mort* : une fois par combat, survit à un coup fatal avec 1 PV | *Remonter les os* : se soigne de 15 % de ses PV (relance tous les 3 tours) | Phase 3 |
| **Mycélien** (homme-champignon) | Neutre | *Sporée* : un ennemi qui le frappe au contact reçoit un poison Impie de 3 pendant 2 tours (une fois par ennemi et par tour) | *Ragot* : −1 PA et −10 % de dégâts infligés 1 tour à un ennemi (2 PA, portée 2 à 6, relance 3) | Phase 3 (amanite et girolle jouables pour les tests, 25/11/2026) |

**Plus de bonus de caractéristiques ni d'équipement de départ** (décision de l'auteur du 29/10/2026) :
une race se distingue par son passif, qui touche l'expérience de jeu (butin, métiers, portée,
esquive…) sans toucher aux caractéristiques de base, et par son sort racial ; on commence sans
équipement, avec 20 brumes. Le Semi-homme et le Lutin, remplacés par l'Arkhé (19/11/2026) et le Mycélien
(23/11/2026), avaient l'esquive des retraits de PA/PM et la fuite (*Farceur*, sort *Tour de passe-passe*).
Passifs et sorts du Mycélien, du Nain (révisé) et 2e et 3e passifs de l'Arkhé et du Mycélien validés le
26/11/2026 (le Mycélien partage tout entre ses variantes, l'Arkhé règle les siens sur l'élément de sa variante) ;
tous sont à équilibrer. Trois races par camp.

Graphisme : les Géants sont dessinés plus grands (environ 1,25×), mais toutes les races occupent une seule case en combat. Les Squelettes ont leur propre
assemblage (os, armure rouillée) plutôt qu'une couleur de peau, et leur taille suit la race d'avant la mort.

**Noms de peuple** — à la manière des classes de Dofus (jeux de mots, verlan, détournements),
le nom de race générique sert dans les règles et le nom de peuple dans le jeu. Propositions, à choisir :

| Race | Pistes de noms de peuple |
|---|---|
| Humain | **Lambdas** (les « gens normaux »), **Moyen-Terriens**, **Bonhommes** |
| Nain | **Barbichus**, **Naindustriels**, **Trapus** |
| Arkhé | **Arkhés** (nom validé le 19/11/2026) |
| Géant | **Grandiloques** (grand + grandiloquent), **Colossaux**, **Hauts-Perchés** |
| Mycélien | **Mycéliens** |
| Elfe | **Elfiers** (elfe + fier), **Éternelfes**, **Pointus** |
| Orc | **Grognards**, **Orcharnés** (orc + acharnés), **Bourrus** |
| Squelette | **Osseux**, **Squelettards**, **Désossés** |
| Gobelin | **Gobe-Tout**, **Chapardins**, **Ricaneurs** |

Plus de races qu'aujourd'hui n'est pas exclu à très long terme, mais la charge graphique (races ×
sexes × équipements × animations) impose de s'en tenir à ces 9.

### 4.3 Classes (Voies)

**Court terme (4 classes, plus le Chronomancien Impie ajouté le 29/10/2026 pour l'alpha 1) :**

| Classe | Rôle | Éléments principaux | Style |
|---|---|---|---|
| **Guerrier** | Mêlée, encaisse | Acier (Force) | Charges, coups de zone en mêlée, réduction de dégâts |
| **Rôdeur** | Distance, mobilité | Acier / Flamme (Force / Intelligence) depuis le 23/11/2026 | Arc, Traces, pièges, Mines et explosifs, poussée vers les pièges |
| **Arcaniste** | Dégâts magiques, contrôle, mobilité | Flamme / Givre / Tempête (Intelligence / Perception / Agilité, à parts égales) | États élémentaires et sorts créés selon leur combinaison : zones, ralentissements, bouclier, foudre, téléportation |
| **Théologue** | Soigneur sacré | Sacré / Flamme (Force + Intelligence / Intelligence) | Soins, boucliers, Terre consacrée ; inquisiteur : Hérésie, Bûcher, Commandements |
| **Chronomancien** | Contrôle, mi-distance | Impie (Agilité + Perception) / Givre (Perception) | Horloge : la cible tourne sur un cadran, chaque heure a son effet ; pulsions différées, retours dans le passé, envoi dans le futur (20 sorts depuis le 23/11/2026, détails plus bas) |

Le **Théologue** est jouable dans l'alpha (✅) : une classe de soin rend le solo plus confortable et
permet de tester le Sacré dès maintenant. Ses 5 sorts d'origine (*Châtiment*, *Imposition des mains*, *Rempart de foi*,
*Sermon*, *Absolution*) font partie de sa Voie Sacrée, complétée avec la Voie Flamme ci-dessous.

**Théologue : conception finale, codée le 23/11/2026** (fil « Compléter les sorts du Théologue », 20 propositions validées
telles quelles par l'auteur, à ajuster après ses tests ; valeurs provisoires ; fiche `docs/design/classes/theologue.md`,
données par `docs/design/theologue/produire.py`, tests `game/tests/core/test_theologue.gd`) :

- *Identité* : « Soigneur sacré. Bénit les alliés, sermonne les ennemis, et cite des textes que personne n'a lus. Le
  dimanche il soigne ; le reste de la semaine, il instruit des procès en hérésie. » Le seul vrai soigneur du jeu, famille
  distance ; toutes les races ; 50 PV, 6 PA, 3 PM, 100 d'initiative. Voie Sacrée (Force + Intelligence) : soin,
  protection et soutien à distance ; Voie Flamme (Intelligence) : l'inquisiteur, offensif à distance (portées 1 à 6), un
  seul petit soin. L'Intelligence sert les deux Voies (voulu).
- *Écart au gabarit* (Voie Sacrée, accepté pour un soigneur) : 1 signature, 3 dégâts (pas de gros coup cher), 2 contrôles,
  1 mobilité, 2 soins ou défenses, 1 soutien. La Voie Flamme suit le gabarit normal.
- *Passif* **Faire la quête** (Apprenti, 5 rangs) : chaque sort qui blesse un ennemi donne 1 **Foi** (5 au plus, tout le
  combat, affichée sur le Théologue) ; le soin ou le bouclier suivant la dépense toute : +6 % par Foi (+1 % par rang).
  Rang 3 : un ennemi qui désobéit à un Commandement donne aussi 1 Foi. Rang 5 : un soin lancé à 5 Foi soigne aussi de
  moitié les alliés au contact de ceux qu'il soigne. La Flamme remplit, le Sacré dépense.
- *Voie Sacrée — Terre consacrée* (signature) : glyphe dorée en croix de 5 cases, 3 tours, relance 3 ; les alliés dessus
  reçoivent **+20 % de soins et de boucliers** ; un ennemi qui y commence son tour perd 5 à 7 Sacré. Le *Sermon* est le
  sort combiné : son soin est × 1,5 quand le croisement de la croix est sur une Terre consacrée.
- *Voie Flamme — Hérésie* : crans sur un ennemi (5 au plus) posés par chaque sort Flamme qui le touche, qui durent tout le
  combat, ne sont pas retirables (Absolution comprise) et ne font rien seuls : le *Bûcher* les consomme (4 à 6 Flamme par
  cran, refusé sans Hérésie). La Flamme du Théologue vise des personnes, jamais le terrain : pas d'embrasement (réservé
  au Démoniste).
- *Commandement* « Tu ne bougeras point » (état de 2 tours) : chaque case que la cible **marche** lui coûte une
  **Pénitence** (3 Flamme du Théologue et 1 cran d'Hérésie) ; poussées et téléportations ne comptent pas. Les monstres
  l'ignorent (ils marchent et paient). Plus tard : d'autres commandements choisis dans une grille.

| Voie | Sort | Rôle | PA | Portée | Effet | Rang 3 | Rang 5 |
|---|---|---|---|---|---|---|---|
| Sacrée | *Terre consacrée* | Signature | 3 | 1–5 | Glyphe 3 tours (ci-dessus), relance 3 | +1 portée | croix de rayon 2 |
| Sacrée | *Châtiment* | Dégâts à distance | 4 | 2–5 | 8 à 12 Sacré, 2 par tour | +1 portée | +10 % critique |
| Sacrée | *Sermon* | Zone + soin, combiné | 4 | 1–5 en ligne | Croix latine : 4 à 7 Sacré aux ennemis, soin 4 à 7 aux alliés (× 1,5 consacré) | +1 portée | 3 PA |
| Sacrée | *Coup de goupillon* | Dégâts pas cher | 2 | 1–4 | 4 à 6 Sacré, 3 par tour | +1 portée | +10 % critique |
| Sacrée | *Imposition des mains* | Soin | 3 | 0–3 | Soin 12 à 18 | +1 portée | retire aussi les poisons |
| Sacrée | *Rempart de foi* | Défense | 2 | 0–3 | Bouclier 12 à 16, relance 2 | +1 portée | relance 1 |
| Sacrée | *Absolution* | Contrôle | 3 | 0–5 | Retire les bonus ennemis, les malus et poisons alliés ; relance 2 | +1 portée | relance 1 |
| Sacrée | *Génuflexion* | Contrôle | 3 | 1–4 | −2 PM et −15 % de dégâts infligés, 1 tour ; relance 2 | +1 portée | relance 1 |
| Sacrée | *Procession* | Mobilité | 2 | 1–4 | Téléporte sur une case libre ou échange avec un allié ; relance 2 | +1 portée | relance 1 |
| Sacrée | *Indulgence* | Soutien | 2 | 0–3 | Lui ou un allié : +1 PA et +1 PM, 2 tours ; relance 4 | +1 portée | relance 3 |
| Flamme | *Accusation* | Signature | 2 | 1–6 | +2 crans d'Hérésie, 2 par tour | +1 portée | +1 cran |
| Flamme | *Tison* | Dégâts pas cher | 3 | 1–5 | 6 à 9 Flamme, +1 cran, 3 par tour | +10 % critique | +1 portée |
| Flamme | *Autodafé* | Dégâts en zone | 4 | 2–5 | Croix de rayon 1 : 5 à 8 Flamme, +1 cran à chaque ennemi | +1 portée | 3 PA |
| Flamme | *Feu purificateur* | Gros coup | 5 | 2–5 | 18 à 24 Flamme, +1 cran | +10 % critique | 4 PA |
| Flamme | *Bûcher* | Combiné | 4 | 1–4 | 4 à 6 Flamme par cran d'Hérésie, tous consommés | +1 portée | +10 % critique |
| Flamme | *Commandement* | Contrôle | 3 | 1–5 | « Tu ne bougeras point », 2 tours ; relance 2 | +1 portée | relance 1 |
| Flamme | *La Question* | Contrôle | 3 | 1–3 | −2 PA 1 tour, +1 cran ; relance 2 | +1 portée | +1 cran |
| Flamme | *Saut des flammes* | Mobilité | 2 | 1–3 | Téléportation ; relance 2 | +1 portée | relance 1 |
| Flamme | *Expiation* | Soin modeste | 2 | 0–3 | Soin Flamme 6 à 9 (alliés) ; relance 2 | +1 portée | relance 1 |
| Flamme | *Zèle* | Soutien | 2 | 0–3 | Lui ou un allié : +40 Intelligence, 2 tours ; relance 3 | +1 portée | relance 2 |

Rangs : +10 % des valeurs par rang en plus des effets de rangs 3 et 5 (provisoires). *Monde des ombres* : la Terre
consacrée reste dans la dimension où elle a été posée (comme les glyphes) ; l'Hérésie et le Commandement suivent la
cible. *Résurrection* : pas dans les 20 sorts, reprise quand le multijoueur ou le mode héros en aura besoin. *Plus tard* :
sorts joués avec l'attaque de la race (planches recoloriées, robe blanche, étole pourpre et or) ; prompts PixelLab
`assets/theologue/PROMPTS.md` à écrire ; 3e Voie Lumière ou Ténèbres à trancher ; aucun monstre ne joue la classe.

Les soins des autres classes restent modestes (le Guerrier en a un petit, l'Arcaniste un bouclier)
pour que le Théologue garde son rôle.

**Identité des Voies pour l'alpha test 1** (fait) : une mécanique de plus par Voie, pour qu'elles
se jouent différemment et donnent envie de rejouer. Le reste de leur kit ne change pas, sauf pour
l'Arcaniste, dont le kit est entièrement remplacé.

| Voie | Ajout | Sort |
|---|---|---|
| **Arcaniste** | Version Flamme / Givre de la refonte (plus bas) : états élémentaires et *Fusion arcanique*, à la place de ses anciens sorts | *Composition* (1 PA rendu aussitôt : choisit ses 3 états Flamme / Givre dans une grille), *Fusion arcanique* (2 PA, 1 fois par tour) |
| **Guerrier** | Charge | *Charge* : 3 PA, 2 à 4 cases **en ligne**, ligne de vue, relance 2 tours ; fonce jusqu'au contact (ou jusqu'à la case si elle est libre ; un obstacle ou un combattant l'arrête avant) et frappe 6 à 9 Acier, seulement s'il arrive au contact |
| **Rôdeur** | Piège | *Collet* : 3 PA, 1 à 4 cases, relance 2 tours ; piège invisible, 7 à 10 Acier et −2 PM au prochain tour du premier ennemi qui y entre |
| **Théologue** | Retrait des états | *Absolution* : 3 PA, 0 à 5 cases, relance 2 tours ; retire aux ennemis leurs bonus, aux alliés leurs malus et leurs poisons |

**Chronomancien de l'alpha 1** (Voie Impie seulement, demandé par l'auteur le 29/10/2026 ; la Voie
Givre viendra plus tard) : *Horloge* vise un ennemi **à exactement 3 cases en ligne** (la 3e case
dans l'une des 4 directions, jamais en diagonale ; portée non modifiable, champ `portee_fixe`) et pose
un **cadran** au sol autour de lui (les 12 cases à 2 pas, sans les coins du carré 5 × 5). Le cadran
**s'oriente selon le lanceur** : 12 h est dans la direction où il regarde en lançant (s'il regarde
vers le sud-est, 12 h est au sud-est de la cible), puis les heures tournent dans le sens des aiguilles
d'une montre vu à l'écran (`Combat.CLOCK_RING`, `clock_noon`) ; les chiffres sont écrits droits. La
cible est **aussitôt envoyée sur 12 h** (l'effet de 12 h s'applique déjà) et passe dans l'état **Manipulation du
temps** (3 tours, ne peut pas être retiré). Ses autres sorts font des dégâts Impie **avec ou sans
cadran**, et décalent la cible sur son horloge à partir de la **dernière heure atteinte** (même si elle a été poussée hors du cadran depuis) ; leur portée de 6
cases atteint tout le cadran, jusqu'à 11 h et 1 h. Si
la case d'arrivée est occupée par un combattant, ils **échangent leurs places** ; si c'est un
obstacle (ou hors de la carte), la cible va à l'heure suivante dans le sens du décalage. L'heure
atteinte applique son effet à la cible :

| Heure | Effet | Heure | Effet |
|---|---|---|---|
| 12 h | −1 PA (1 tour) | 6 h | −1 PM (1 tour) |
| 1 h | 10 dégâts Givre | 7 h | 10 dégâts Tempête |
| 2 h | Poison Givre 5 (2 tours) | 8 h | Poison Tempête 5 (2 tours) |
| 3 h | −10 Retrait PA (2 tours) | 9 h | −10 Retrait PM (2 tours) |
| 4 h | Inblocable (1 tour, ne tacle pas non plus) | 10 h | Insoignable (1 tour) |
| 5 h | +10 % de dégâts Impie subis (1 tour) | 11 h | −10 % de dégâts infligés (1 tour) |

3 h, 4 h et 9 h sont codées depuis le 10/11/2026 (sur `dev`) avec le tacle et l'esquive des retraits
(§ 7.2) : −10 de Retrait vaut −10 % d'esquive. Les sorts (valeurs de départ, à équilibrer d'après les
retours) :

| Sort | PA | Portée | Effet |
|---|---|---|---|
| *Horloge* | 3 | 3 exactement, en ligne, ligne de vue, non modifiable | 3 à 5 Impie, horloge 3 tours, cible envoyée à 12 h (1 fois par tour, sans relance ; refusé sur une cible déjà dans l'état Manipulation du temps) |
| *Tic* / *Tac* | 2 | 1 à 6, ligne de vue | 4 à 6 Impie, +1 h / −1 h (2 fois par tour) |
| *Avance rapide* / *Retour en arrière* | 4 | 1 à 6, ligne de vue | 9 à 12 Impie, +3 h / −3 h (1 fois par tour) |
| *Contretemps* | 3 | 1 à 6, ligne de vue | 6 à 8 Impie, +6 h, de l'autre côté du cadran (+6 h et −6 h mènent à la même heure ; relance 2 tours) |

En combat : les heures sont écrites sur la glyphe, et le survol d'une cible avec un sort de
décalage montre sa case d'arrivée et l'heure (« vers 3 h »).

**Arcaniste de l'alpha 1** : les états élémentaires Flamme, Givre et Tempête (Tempête ajoutée le 12/11/2026,
demande de l'auteur ; l'Agilité devient une caractéristique principale de l'Arcaniste, autant que
l'Intelligence et la Perception). Ses anciens sorts (*Boule de feu*, *Éclat de givre*,
*Étincelle*, *Soin mineur*) ont été supprimés le 12/11/2026 (demande de l'auteur). Son kit : *Composition* (1 PA rendu aussitôt, sans limite par
tour) ouvre une **grille flottante** des combinaisons de 3 états (les 10 combinaisons de Flamme, Givre et Tempête, chacune avec le nom du sort qu'elle donnera ; celle en cours encadrée) :
au-dessus du sort quand on le clique, au-dessus de la souris quand on le lance par raccourci ; un
clic sur une case, ou sa touche (1 à 0), la choisit, Échap ou un clic ailleurs referme la grille.
Le choix remplace d'un coup les 3 états, permanents (+4 % de dégâts dans leur élément chacun, ne
peuvent pas être retirés). Elle remplace *Braise* et *Frimas* (un état par lancer, 3 lancers pour
une combinaison), jugés fastidieux par les testeurs (supprimés le 12/11/2026). Avec 3 états, *Fusion arcanique* (2 PA, 1 fois par tour) donne le sort de la
combinaison, qui prend l'une des **2 places** de sorts créés de la barre ; quand les deux sont
prises, le nouveau chasse le plus ancien (chaque sort créé garde ses propres relances). Tous les
sorts créés coûtent **4 PA** pendant l'alpha 1 (équilibrage ensuite). Dès le premier tour : 3 états
(Composition, 0 PA), création (2 PA), sort créé (4 PA). Dans la barre du bas : **3 petites orbes** à côté des
jauges, à la couleur de ses états (grises quand la place est libre), et les **2 places de sorts
créés** au bout des sorts, marquées « ? » tant qu'elles sont vides.

| Combinaison | Sort | Effet |
|---|---|---|
| Flamme ×3 | *Fournaise* | 4 PA, 2 à 6 cases, cercle de 1 : 9 à 13 Flamme aux ennemis et glyphe brûlante 2 tours (3 à 5 Flamme) |
| Flamme ×2 + Givre | *Choc thermique* | 4 PA, 1 à 5 cases : 7 à 10 Flamme, 4 à 6 Givre, −10 % de résistance Flamme 2 tours |
| Givre ×2 + Flamme | *Armure de givre* | 4 PA, 0 à 3 cases, relance 1 tour : bouclier Givre 14 à 20 et +20 Intelligence 2 tours à un allié |
| Givre ×3 | *Blizzard* | 4 PA, 1 à 5 cases, cercle de 1 : 6 à 9 Givre et −2 PM au prochain tour aux ennemis |
| Tempête ×3 | *Foudre en chaîne* | 4 PA, 1 à 6 cases : 9 à 12 Tempête, puis l'éclair saute sur l'ennemi le plus proche à 2 cases au plus (6 à 8), puis sur un troisième (3 à 5), jamais deux fois le même (effet `rebond`) |
| Tempête ×2 + Flamme | *Fulgurance* | 4 PA, 2 à 4 cases, case libre, relance 1 tour : téléportation, puis 7 à 10 Tempête et 3 à 5 Flamme aux ennemis à 1 case |
| Tempête ×2 + Givre | *Vent arrière* | 4 PA, 0 à 4 cases, relance 1 tour : +2 PM 1 tour, +20 Agilité 2 tours et état *inblocable* 1 tour à un allié |
| Flamme ×2 + Tempête | *Feu de brousse* | 4 PA, 2 à 6 cases, cercle de 1 : 7 à 10 Flamme, 3 à 4 Tempête et brûlure (poison Flamme 3 à 4, 2 tours) aux ennemis |
| Givre ×2 + Tempête | *Bourrasque glacée* | 4 PA, 1 à 5 cases en ligne : 6 à 9 Givre, 2 à 3 Tempête, poussée de 3 cases et −1 PM |
| Flamme + Givre + Tempête | *Cataclysme* | 4 PA, 2 à 5 cases, cercle de 1, relance 2 tours : 5 à 7 Flamme, 5 à 7 Givre, 5 à 7 Tempête, −1 PM et poussée d'1 case aux ennemis |

La **Tempête** (12/11/2026, propositions validées par l'auteur) : les 10 combinaisons sont ouvertes
dès le départ pendant l'alpha (le déblocage par paliers, plus bas, attend la suite de la refonte) ;
la grille de Composition en montre 10 (touches 1 à 0), l'orbe Tempête est verte (couleur de
l'élément). Elle penche vers la vitesse, le déplacement et la foudre. Les effets des phases des boss ne peuvent
pas être retirés par *Absolution*. L'IA ne sait pas encore composer les états : dans
`tools/simulation.gd`, l'Arcaniste joue sans ses sorts créés.

**Rangs de maîtrise de l'Arcaniste** (demande de l'auteur, 14/11/2026, sur `dev`) : tous ses sorts
reçoivent des points de maîtrise, **les 10 sorts créés compris** (ils arrivent dans la barre à leur
rang). *Composition* : chaque rang ajoute **+1 %** au bonus de chaque état élémentaire (4 % → 9 % au
rang 5, valeur provisoire) ; au **rang 3**, le premier lancer du tour rend **2 PA** au lieu d'1, au
**rang 5**, **3 PA** (les lancers suivants en rendent toujours 1). *Fusion arcanique* : **1 PA** au
rang 3, **3e place** de sort créé au rang 5.

**Arcaniste complet** (23/11/2026, fil « Compléter les sorts de l'Arcaniste », propositions validées telles quelles par
l'auteur ; valeurs provisoires, à ajuster après ses tests ; fiche `docs/design/classes/arcaniste.md`, données par
`docs/design/arcaniste/produire.py`, `game/tests/core/test_arcaniste.gd`). 20 sorts : *Composition*, *Fusion arcanique*,
les 10 sorts créés et **8 sorts utilitaires** lancés directement (toujours dans la barre, sans place de sort créé). Chaque
utilitaire a un élément ; avec au moins un état de cet élément, il gagne son **affinité** (champ `affinite`). Ils font peu
ou pas de dégâts (les dégâts viennent des sorts créés).

| Rôle | Sort | Élément | PA | Portée | Effet | Affinité | Rang 3 | Rang 5 |
|---|---|---|---|---|---|---|---|---|
| Mobilité | *Clignement* | Tempête | 2 | 1–3, case libre | Téléportation ; relance 2 tours | +1 portée | relance 1 | +1 portée |
| Mobilité | *Rétropropulsion* | Flamme | 2 | 1 | 3 à 5 Flamme, il recule de 3 cases à l'opposé ; relance 2 tours | recule de 4 | 1 PA | ennemis à son contact au départ : 3 à 5 Flamme |
| Contrôle | *Pieds gelés* | Givre | 2 | 1–5 | −2 PM (esquive comprise) ; 2 fois par tour | −3 PM | +1 portée | état *enraciné* 1 tour (ni poussé, ni attiré, ni déplacé sur une horloge) |
| Contrôle | *Appel d'air* | Tempête | 3 | 2–6 en ligne | Attire de 3 cases ; relance 1 tour | attire de 4 | 2 PA | les ennemis au contact de la cible sont attirés d'1 case |
| Défense | *Mur de glace* | Givre | 3 | 1–4, case libre | 3 cases de glace en travers, 2 tours : bloquent passage et vue ; relance 3 tours | +1 tour | 5 cases | relance 2 |
| Défense | *Manteau de braises* | Flamme | 2 | soi | 2 tours : −4 dégâts subis, 3 à 5 épines Flamme fixes ; relance 3 tours | −6 dégâts | 1 PA | +1 tour |
| Soutien | *Conduction* | selon ses états | 2 | 0–4, soi ou allié | 2 tours : +15 dans la caractéristique de chacun de ses états (Flamme ×2 + Givre : +30 Intelligence, +15 Perception) ; relance 3 tours | — | +1 portée | relance 2 |
| Lié aux états | *Écho arcanique* | — | 2 | soi | Crée le sort de la combinaison actuelle, comme *Fusion arcanique*, même si elle a déjà servi ce tour ; relance 3 tours | — | relance 2 | le sort créé coûte 1 PA de moins à son 1er lancer |

Le **mur de glace** est un état du terrain du combat (comme l'eau gelée du Myrmidon) : obstacle qui bloque la vue sur
une case libre, jamais sur une case occupée ; un Myrmidon peut le démolir ; il fond au début du tour de l'Arcaniste
quand ses tours sont écoulés. Les épines du *Manteau de braises* sont renvoyées à qui le blesse (comme toutes les épines).

**Passif de classe *Virtuose*** (Apprenti, 5 rangs) : chaque sort créé lancé dont la combinaison diffère de celle du sort
créé précédent donne **1 cran de Virtuosité** (3 au plus, jusqu'à la fin de son tour suivant) : **+3 % de dégâts par
cran** (+1 % par rang, 8 % au rang 5). Rang 3 : à 3 crans, *Fusion arcanique* coûte 0 PA. Rang 5 : le 3e cran donne +1 PM
pour le tour. Il pousse à jongler entre les combinaisons, sans doubler le bonus des états.

**Rangs 3 et 5 des sorts créés** (en plus du +10 % par rang) :

| Sort | Rang 3 | Rang 5 |
|---|---|---|
| *Fournaise* | glyphe brûlante 3 tours | +1 portée |
| *Choc thermique* | −15 % de résistance Flamme | +10 % critique |
| *Armure de givre* | +1 portée | +20 Perception aussi |
| *Blizzard* | −3 PM | cercle de 2 |
| *Foudre en chaîne* | rebonds jusqu'à 3 cases | 4e touché |
| *Fulgurance* | +1 portée | sans relance |
| *Vent arrière* | +3 PM | sans relance |
| *Feu de brousse* | brûlure 3 tours | +1 portée |
| *Bourrasque glacée* | poussée de 4 cases | −2 PM |
| *Cataclysme* | relance 1 tour | −2 PM |

Décisions du même jour : les points de maîtrise de l'Arcaniste vont dans ses **sorts**, comme les autres classes (le
paragraphe « Points de maîtrise de l'Arcaniste » de la refonte, plus bas, n'est plus d'actualité) ; le déblocage des
fusions par paliers reste reporté après les tests (tout est ouvert) ; l'IA qui compose les états sera un lot à part, plus
tard, sur demande ; pas de 3e Voie pour l'instant. Planche et animations : celles de la race (comme les autres classes).

**Gabarit commun des classes** (validé par l'auteur le 15/11/2026, fil « Concevoir les classes du jeu » ;
fiches de travail par classe dans `docs/design/classes/`) :

- **20 sorts de base par classe**, sans compter le passif : **deux Voies de 10 sorts**, jouables **en même
  temps** (tous les sorts des deux Voies dans la barre, la spécialisation vient des points de maîtrise et
  des caractéristiques). **Arcaniste** à part : une seule Voie multi-élément, ses 12 sorts (Composition,
  Fusion arcanique, 10 sorts créés) + **8 sorts utilitaires** (2 mobilité, 2 contrôle, 2 défense,
  1 soutien, 1 lié aux états). Une 3e Voie Lumière ou Ténèbres, si elle est validée : 10 sorts de plus.
- **Composition d'une Voie** : 1 sort signature (la mécanique de la Voie), 4 sorts de dégâts (un de base
  pas cher, un à distance ou en zone, un gros coup cher, un qui se combine avec la signature), 2 de
  contrôle (placement ou entrave), 1 de mobilité, 1 de défense ou de soin (modestes hors Théologue),
  1 de soutien utile en solo. Écart possible de 1 ou 2 sorts si la mécanique le demande.
- **Rangs** : 5 rangs, 15 points par sort (§ 4.5) ; sorts à valeurs +10 % par rang et un effet propre aux
  rangs 3 et 5, à écrire pour **tous** les sorts ; sorts utilitaires : leur chiffre principal (durée,
  cases, PM, bonus) monte à chaque rang, sinon un effet propre aux rangs 1, 3 et 5.
- **Passif de classe** : un seul par classe (hors des 20 sorts), qui sert les deux Voies, débloqué au
  palier **Apprenti**, **5 rangs** comme un sort (15 points).
- **Points** : une classe complète = 20 × 15 + 15 = **315 points** (465 avec une 3e Voie) ; rythme
  décidé en § 4.5 (30 points par palier).
- **Déblocage** : tout reste ouvert pendant les tests ; à terme, piste de 4 sorts par Voie au départ puis
  2 de plus par palier (à trancher après les tests).
- **Deuxièmes Voies décidées le 15/11/2026** : Guerrier **Acier + Impie** (chevalier maudit), Théologue
  **Sacré + Flamme** (inquisiteur, bûchers), Rôdeur **Acier + Flamme** (la Tempête de sa Flèche
  disparaîtra).
- **Fiche de conception** de chaque classe : rôle et fantaisie, passif, pour chaque Voie l'élément, la
  signature et les 10 sorts (PA, portée, effet, relance, rangs 3 et 5), mécaniques à coder, IA,
  contrôles (jouable en solo, Voies différentes, répartition des éléments).

**Long terme (9 Voies)** : trois familles de trois classes, selon la distance de combat.

| Famille | Classe | Rôle | Éléments principaux | Style |
|---|---|---|---|---|
| **Corps à corps** | **Guerrier** | Mêlée polyvalente | Acier / Impie (Force / Agilité + Perception) | *(voir plus haut)* ; Voie Impie : chevalier maudit, Prix du sang (codée le 23/11/2026, voir plus bas) |
| | **Paladin** | Guerrier sacré ou électrique : mêlée, soutien, distance | Sacré / Tempête (Force + Intelligence / Agilité) | Voie Sacrée : coups bénis, glyphes en aura qui le suivent et renforcent les alliés. Voie Tempête : sorts électrisants à distance, balises reliées par des arcs électriques |
| | **Myrmidon** | Guerrier tank | Acier / Givre, chacun pur (Force / Perception), Vitalité | Bouclier, provocation (attire les coups), réduction de dégâts, poussée, garde un allié |
| **Mixte** | **Rôdeur** | Distance et mobilité | Acier / Flamme (Force / Intelligence) | *(voir plus haut)* ; Voie Acier : Traces et flèches ; Voie Flamme : pièges, Mines et explosifs (codée le 23/11/2026, voir plus bas) |
| | **Ombre** | Assassin | Tempête / Acier (Agilité / Force) | Voie Tempête : mobilité, frappe et repli, clones de foudre qui explosent. Voie Acier : invisibilité, cumul de bonus et de malus, armes d'obscurité à retardement. Les deux : entrer dans l'ombre d'un combattant |
| | **Chronomancien** | Maître du temps : contrôle, mi-distance | Impie / Givre pur (Agilité + Perception / Perception) | Voie Impie : glyphe Horloge, cible téléportée sur le cadran, un effet par heure. Voie Givre : retour à une position passée, envoi dans le futur, pulsions temporelles |
| **Distance** | **Arcaniste** | Dégâts magiques, contrôle | Flamme / Givre / Tempête (Intelligence / Perception / Agilité) | *(voir plus haut)* ; après la refonte : états élémentaires cumulés et sort créé selon leur combinaison |
| | **Théologue** *(dès l'alpha)* | Soigneur sacré | Sacré / Flamme (Force + Intelligence / Intelligence) | Soins, boucliers, retrait des états, Terre consacrée ; Voie Flamme : inquisiteur, Hérésie, Bûcher, Commandement (codée le 23/11/2026, voir plus haut) |
| | **Démoniste** | Dégâts impies ou ardents | Impie / Flamme (Agilité + Perception / Intelligence) | Voie Impie : armée de serviteurs invoqués (offensif, tank, soutien). Voie de Flamme : embrasement du terrain (niveaux 1 à 3 puis calciné), sorts qui varient selon l'embrasement |

Le Sacré et l'Impie sont des éléments à part entière (voir § 4.4) : le Sacré s'appuie sur l'Acier et
la Flamme, l'Impie sur la Tempête et le Givre.

**Répartition des éléments entre les classes** (à terme, Arcaniste refondu) :

| Classe | Acier | Tempête | Flamme | Givre | Sacré | Impie |
|---|:-:|:-:|:-:|:-:|:-:|:-:|
| Guerrier | ● | | | | | ● |
| Paladin | | ● | | | ● | |
| Myrmidon | ● | | | ● | | |
| Rôdeur | ● | | ● | | | |
| Ombre | ● | ● | | | | |
| Chronomancien | | | | ● | | ● |
| Arcaniste | | ● | ● | ● | | |
| Théologue | | | ● | | ● | |
| Démoniste | | | ● | | | ● |
| **Total** | **4** | **3** | **4** | **3** | **2** | **3** |

Par caractéristique (le Sacré compte pour la Force et l'Intelligence, l'Impie pour l'Agilité et la
Perception) : Force 6 classes, Intelligence 6, Perception 6, Agilité 6 depuis les 2es Voies du Guerrier
(Impie) et du Théologue (Flamme), choisies le 15/11/2026 pour cet équilibre. L'Acier garde une classe de
plus que les autres éléments simples, en accord avec ses 33 % chez les monstres (§ 8.1).

Dans l'alpha 1 (5 classes) : Acier 2 (Guerrier, Rôdeur), Tempête 2 (la Flèche du Rôdeur, l'Arcaniste depuis le 12/11/2026), Flamme 1
et Givre 1 (Arcaniste), Sacré 1 (Théologue), Impie 1 (Chronomancien, depuis le 29/10/2026 ; avant, Impie 0). Points à suivre : aucune classe de l'alpha 1 ne
joue l'Impie (la Panoplie du Mauvais Œil ne sert encore à personne) ; quand le Rôdeur passera de la
Tempête à la Flamme, la Tempête n'aura plus de classe de départ en attendant l'Arcaniste refondu, le
Paladin et l'Ombre. (Fait le 23/11/2026 : la Tempête reste jouée par l'Arcaniste, le Paladin et l'Ombre.)

Mécaniques à ajouter pour ces classes : invisibilité, poisons et dégâts sur la durée, provocation,
auras, invocations, sacrifice de PV, résurrection (multi).

#### Pistes de l'auteur pour les classes à venir (idées, non validées)

Chaque classe aurait **deux Voies principales**, une par élément, qui se jouent différemment (le
tableau ci-dessus en tient compte : Paladin Tempête au lieu d'Acier, Démoniste Flamme au lieu de
Givre, Rôdeur Flamme au lieu de Tempête, Myrmidon Acier pur ou Givre pur, Chronomancien (qui
remplace le Venomancien) Impie ou Givre pur). Ces pistes recoupent les Voies Miroir (§ 5.3), à articuler le moment venu.

**Paladin — Sacré ou Tempête**

- *Paladin Sacré* : dégâts Sacrés et soutien. Il booste ses alliés par des **glyphes autour de lui
  qui le suivent comme une aura**.
- *Paladin Tempête* : sorts électrisants à distance. Ses sorts déposent des **balises** : des
  sortes de pièges qui ne se déclenchent pas au passage (allié ou ennemi) mais servent de points
  d'ancrage pour créer des **arcs électriques** entre elles (comme les lignes de bombes du Roublard
  de Dofus 2.0). Un ennemi qui touche ou traverse un arc subit des dégâts. Un sort de projectile du
  Paladin qui passe par un arc est **renforcé**. Les ennemis peuvent **casser** une balise en
  marchant dessus ou en lui infligeant 1 point de dégâts.

**Myrmidon — Acier pur ou Givre pur**

Un tank dans ses deux Voies. Il a beaucoup de moyens d'**arriver au contact**, mais peu ou pas pour
en sortir. Il peut **forcer les ennemis à l'attaquer** (par exemple une aura de provocation autour
de lui). Il n'a pas de rôle de soutien : il ne partage pas ses résistances avec ses alliés, comme
pourrait le faire un Paladin.

- *Myrmidon Acier* : force brute et résistances élémentaires. Il inflige plus de dégâts que la Voie
  Givre et augmente ses propres résistances. Sa force lui permet de **modifier le terrain** en
  démolissant certains obstacles (arbres, rochers…, mais pas les gros obstacles sur plusieurs cases
  comme les bâtiments), pour rejoindre le combat encore plus vite.
- *Myrmidon Givre* : il entrave ses ennemis, surtout en leur **retirant des PM**, tout en encaissant
  correctement les coups. Il peut **assommer** un ennemi pour l'empêcher de jouer son prochain tour
  (avec un temps de relance important). Il peut **geler l'eau ou l'air d'un trou** de la carte pour
  y passer en marchant.

**Myrmidon : conception finale, codée le 21/11/2026** (fil « Ajouter la classe Myrmidon au jeu », propositions validées
telles quelles par l'auteur, à ajuster après ses tests ; valeurs provisoires ; fiche `docs/design/classes/myrmidon.md`) :

- *Identité* : « Myrmidon de la Légion des Boucliers Réglementaires. A juré de ne jamais reculer, surtout parce qu'on ne
  lui a jamais appris la marche arrière. » Tank, famille corps à corps ; tenue gris acier à liseré bleu glacier ; toutes
  les races ; 50 PV, 6 PA, 3 PM, 100 d'initiative. Force (Acier pur) et Perception (Givre pur), aucun sort multi-élément ;
  rien de spécial pour la Vitalité (il en gagne plus parce qu'il encaisse plus). Beaucoup de moyens d'arriver au
  contact (Bélier, Glissade, Défi qui attire), aucun pour s'éloigner ; pas de partage de résistances.
- *Provocation* : état **Provoqué** (`provoque`). L'IA d'un monstre provoqué vise le Myrmidon s'il peut le frapper, sinon
  marche vers lui ; tout provoqué (joueur compris, qui reste libre de ses clics) fait −20 % de dégâts à tout autre que
  le Myrmidon. Un boss ou mini-boss est provocable mais le malus est divisé par 2 et son IA reste libre.
- *Passif* **Point de mire** (Apprenti, 5 rangs) : aura de 2 cases ; un ennemi qui y commence son tour est provoqué pendant
  ce tour ; malus −20 % (+2 % par rang). Rang 3 : aura de 3 cases. Rang 5 : un provoqué qui le frappe au contact subit
  un contrecoup de 10 % des dégâts.
- *Assommer* (Voie Givre, *Coup sur le casque*) : la cible passe son prochain tour (ses effets de début de tour
  s'appliquent), relance 5 tours, une fois par cible et par combat ; un boss perd 3 PA à la place.
- *Terrain* : démolir les arbres et les rochers d'une case (jamais murs, blocs de bâtiments, coffres, ressources, eau)
  pour le reste du combat, ligne de vue comprise ; la carte d'exploration ne change pas. Geler l'eau (pas les coins de
  pêche) : praticable 3 tours du lanceur, pour tout le monde ; au dégel, qui est dessus va sur la case libre la plus
  proche. Les « trous » viendront avec les cartes qui en auront.
- *Voie Acier — Blindage* : chaque sort de dégâts Acier donne 1 cran de Blindage (5 au plus, 3 tours, rafraîchis) : +4 %
  de résistance à tous les éléments par cran. *Serrer les rangs* (signature, 1 PA, +2 crans), *Coup de bouclier*,
  *Bouclier lancé* (rebond), *Écrasement*, *Retour à l'envoyeur* (+20 % par cran, tous dépensés), *Coup d'épaule*
  (poussée de 2), *Démolition* (contrôle : un arbre ou rocher, débris autour), *Bélier* (charge qui renverse le premier
  obstacle démolissable), *Peau de fer* (réduction de dégâts fixe), *Garde* (soutien : 2 tours, la moitié des dégâts de
  sort de l'allié va au Myrmidon, avec ses résistances ; seulement en groupe ou en mode héros).
- *Voie Givre — Gelures* : chaque sort Givre pose 1 Gelure (3 au plus, 3 tours) ; au début de son tour la cible perd 1 PM
  par Gelure (esquive comprise) ; à 3 Gelures elle est gelée (0 PM ce tour) et elles retombent à 0. *Morsure du froid*
  (signature), *Coup glacé*, *Souffle hivernal* (ligne, gèle l'eau), *Avalanche*, *Bris de glace* (+25 % par Gelure,
  qui tombent), *Entrave* (−2 PM), *Coup sur le casque* (assomme), *Glissade* (glisse jusqu'au contact en gelant l'eau),
  *Carapace de glace* (bouclier ; qui le frappe au contact prend une Gelure), *Défi* (soutien : attire de 2 et provoque
  2 tours).
- *Plus tard* : aucun monstre ne joue la classe (pas d'IA propre) ; sorts joués avec l'attaque de la race (planches
  recoloriées) ; 3e Voie Lumière ou Ténèbres à trancher.

**Guerrier : conception finale, codée le 23/11/2026** (fil « Compléter les sorts du Guerrier », 25 propositions validées
telles quelles par l'auteur le 23/11/2026, à ajuster après ses tests ; valeurs provisoires ; fiche
`docs/design/classes/guerrier.md`, données `docs/design/guerrier/produire.py`, tests `tests/core/test_guerrier.gd`) :

- *Identité* : mêlée polyvalente, famille corps à corps ; 50 PV, 6 PA, 3 PM, 100 d'initiative (la fiche disait 60 PV,
  corrigée). Voie Acier : Force ; Voie Impie : Agilité et Perception (règle de l'Impie), chacune pure. Voie Impie :
  « Chevalier d'un ordre dissous pour faute grave. Son épée est maudite, son assurance aussi : il paie chaque coup de son
  propre sang, puis se rembourse sur l'adversaire. » Même planche, sorts joués avec l'attaque de la race.
- *Passif* **Rancune** (Apprenti, 5 rangs, effet `rancune`) : chaque tranche de 5 PV perdus (coups reçus ou PV payés)
  donne un cran (état `rancune`, gardé tout le combat, sans perte avec le temps) ; +3 % de dégâts par cran. Crans au
  plus : 5 (rangs 0 et 1), 6, 8, 9, 10 (`Fighter.RAGE_MAX`). Rang 3 : les dégâts absorbés par un bouclier comptent aussi.
  Rang 5 : au 10e cran, son prochain coup de mêlée est critique (une fois). *Fendoir* (Acier) et *Rage du damné* (Impie)
  dépensent tous les crans pour +6 % de dégâts par cran (champ `par_rancune`).
- *Prix du sang* (signature de la Voie Impie, champ `cout_pv` des sorts) : la plupart des sorts Impie coûtent 3 à 15 % des
  PV max en plus des PA ; ce coût passe à travers boucliers et résistances, ne compte pas comme des dégâts reçus (ni
  épines ni pratique de Vitalité) mais nourrit la Rancune ; un sort dont le coût atteint les PV restants est grisé
  (« Pas assez de PV pour payer le prix du sang »). Vol de vie (champ `vol`, vrai ou %) sur *Lame impie* (30 %, 40 % au
  rang 3) et *Étreinte de la tombe* (100 %).
- *Voie Acier* (10) : *Charge* (signature), *Frappe*, *Lancer de hache*, *Tourbillon*, *Fendoir* (combo Rancune),
  *Second souffle*, *Cri de guerre* (soutien), et depuis le 23/11/2026 *Croc-en-jambe* (contrôle : 2 PA, mêlée, 3–5,
  −2 PM ; rang 3 −3 PM, rang 5 relance 1), *Crochet* (contrôle : 3 PA, 2–4 en ligne, attire de 3 jusqu'au contact,
  combo de placement avec Tourbillon, Frappe et Fendoir ; rang 3 +1 portée, rang 5 4–6 Acier) et *Recul stratégique*
  (mobilité vers l'arrière : 2 PA, 1–3, saut sans tacle ; rang 3 +1 portée, rang 5 relance 2). Cri de guerre et Fendoir
  ne sont plus des sorts de rang II (tout est ouvert dès le début).
- *Voie Impie* (10, « PV » = coût en % des PV max) : *Serment de sang* (signature : 1 PA, 15 %, +2 PA ce tour, 1 par tour,
  relance 2 ; rang 3 12 %, rang 5 relance 1), *Lame impie* (3 PA, 3 %, mêlée, 7–11, vole 30 %, 2 par tour), *Onde
  funèbre* (4 PA, 5 %, 2–4, cercle de 1, 6–9, alliés compris), *Exécution* (5 PA, 8 %, mêlée, 15–21, +30 % contre une
  cible sous 30 % de ses PV, champ `execution`), *Rage du damné* (combo : 4 PA, sans PV, mêlée, 10–14, +1 % par % de PV
  manquant, 60 % au plus, 70 % au rang 3, champ `par_pv_manquant`, et dépense la Rancune), *Regard du damné* (2 PA, 3 %,
  1–4, −2 PA au prochain tour de la cible, −3 au rang 3), *Étreinte de la tombe* (3 PA, 5 %, 1–2, attire d'une case,
  −3 PM, 4–6 volés), *Pas du spectre* (2 PA, 5 %, 1–4, téléportation sans ligne de vue ; rang 5 sans PV), *Armure de
  sang* (défense : 2 PA, bouclier d'au moins 8 ou 2 × les PV payés ce tour, × 2,5 au rang 3, champ `par_pv_payes` ;
  comme tous les boucliers il tient jusqu'au prochain tour de son porteur, et non 2 tours comme proposé), *Malédiction*
  (soutien utile en solo : 3 PA, 5 %, 1–5, −15 % de résistance Acier et Impie 2 tours, 20 % au rang 3, 3 tours au rang 5).
- *Maîtrise* : nouveau changement de rang `valeurs` (champ d'effet remplacé, ex. `{"vol": 40}`) et `cout_pv`.
- *Plus tard* : aucun monstre ne joue la classe (pas d'IA propre) ; 3e Voie Lumière ou Ténèbres à trancher.

**Rôdeur : conception finale, codée le 23/11/2026** (fil « Compléter les sorts du Rôdeur », 21 propositions validées
telles quelles par l'auteur le 23/11/2026, à ajuster après ses tests ; valeurs provisoires ; fiche
`docs/design/classes/rodeur.md`, données `docs/design/rodeur/produire.py`, tests `tests/core/test_rodeur.gd`) :

- *Identité* : distance et mobilité, famille mixte ; 50 PV, 6 PA, 3 PM, 100 d'initiative. Voie Acier : Force (l'archer
  pisteur) ; Voie Flamme : Intelligence (le poseur de pièges et d'explosifs), chacune pure. La **Tempête disparaît** du
  Rôdeur : *Flèche* passe en Acier (5 à 8). *Collet* reste dans la Voie Acier. Même planche, sorts joués avec l'attaque
  de la race. Pondération de `tools/simulation.gd` : Force et Intelligence à parts égales.
- *Passif* **Rabatteur** (Apprenti, 5 rangs, effet `rabatteur`) : un ennemi **poussé ou attiré sur un piège** du Rôdeur
  (de n'importe quel sort à piège) subit **+20 % de dégâts du piège, +4 % par rang** (40 % au rang 5). Rang 3 : il est
  aussi **immobilisé** (0 PM) à son prochain tour. Rang 5 : le Rôdeur récupère **1 PA**, une fois par tour. Il lie les
  deux Voies : la Voie Acier pousse (*Flèche de rabat*), la Voie Flamme pose.
- *Signature Acier* **Traces** (effet `trace`, crans, 3 au plus, 3 tours) : *Pister* en pose 2, *Flèche*, *Tir perçant*
  et *Flèche de rabat* une ; *Coup de dague* les consomme toutes (+30 % de dégâts par Trace, champ `par_trace`).
- *Signature Flamme* **Mines et Détonateur** : *Mine* pose 2 pièges explosifs à la fois (le 3e chasse le plus ancien,
  champ `pieges_max` des sorts) ; *Détonateur* (effet `detonateur`) les fait toutes sauter d'un coup, +10 % de dégâts
  par Mine qui saute ; sans Mine posée, il est grisé (« Aucun piège à faire sauter »). Les Mines touchent les ennemis
  dans un cercle de 1 autour d'elles.
- *Voie Acier* (10, « relance » = tours entre deux lancers ; Traces notées T) :

| Rôle | Sort | PA | Portée | Effet | Rang 3 | Rang 5 |
|---|---|---|---|---|---|---|
| Signature | *Pister* | 2 | 1–8, sans ligne de vue | +2 T ; 1 par tour | +2 portée | +1 T de plus |
| Dégâts de base | *Flèche* | 3 | 2–6 | 5 à 8 Acier, +1 T ; 2 par tour | +1 portée | 3 par tour |
| Dégâts | *Tir perçant* | 4 | 3–7 | 8 à 11 Acier, +1 T ; 1 par tour | l'ennemi juste derrière la cible prend 10 à 14 (`derriere`) | ignore 20 % de la résistance (`perce_resistance`) |
| Gros coup | *Tir de grâce* | 5 | 3–7 | 15 à 20 Acier ; 1 par tour | +30 % contre une cible sous 30 % de ses PV (`execution`) | relancé aussitôt s'il tue (`relance_si_tue`) |
| Combo | *Coup de dague* | 2 | mêlée | 3 à 5 Acier, +30 % par T (consommées) ; 2 par tour | +40 % par T | −1 PM par T consommée (`pm_par_trace`) |
| Contrôle | *Collet* | 3 | 1–4 | piège invisible : 7 à 10 Acier et −2 PM ; relance 2 | −3 PM | 2 Collets à la fois |
| Contrôle | *Flèche de rabat* | 3 | 2–6 | 3 à 5 Acier, poussée de 2, +1 T ; 1 par tour | poussée de 3 | une cible à plus de 3 cases est attirée (d'autant) au lieu d'être poussée (`attire_au_dela`) |
| Mobilité | *Roulade* | 2 | 1–2, case libre | téléportation ; relance 2 | +1 portée | relance 1 |
| Défense | *Couvert* | 2 | soi | −25 % de dégâts reçus à distance (2 cases ou plus, caractéristique `reduction_distance`) 2 tours ; relance 3 | −35 % | aussi les alliés à 1 case |
| Soutien | *Œil de faucon* | 2 | 0–5, soi ou allié | +2 portée et +10 % de critique 2 tours ; relance 4 | 3 tours | +5 % de critique de plus, 3 tours |

- *Voie Flamme* (10) :

| Rôle | Sort | PA | Portée | Effet | Rang 3 | Rang 5 |
|---|---|---|---|---|---|---|
| Signature | *Mine* | 2 | 1–5, sans ligne de vue | piège invisible : 6 à 8 Flamme, cercle de 1 ; 2 à la fois ; 2 par tour | 3 Mines à la fois | cercle de 2 |
| Signature | *Détonateur* | 3 | soi | toutes ses Mines sautent, +10 % par Mine ; 1 par tour | +15 % par Mine | +1 PA par Mine qui touche (`pa_par_piege`) |
| Dégâts de base | *Flèche enflammée* | 3 | 2–6 | 5 à 8 Flamme ; 2 par tour | +1 portée | fait sauter ses Mines à 1 case de la cible (`rayon`) |
| Zone | *Bombe artisanale* | 4 | 2–5, sans ligne de vue | 7 à 10 Flamme, cercle de 1 ; 1 par tour | +1 portée | 2 par tour |
| Gros coup | *Flèche explosive* | 5 | 3–7 | 7 à 9 Flamme sur le cercle de 1, encore 7 à 9 sur la cible seule (`centre_seul`) ; 1 par tour | les voisins sont poussés d'1 case depuis la cible (`depuis_centre`) | +20 % de dégâts (`bonus_pct`) |
| Contrôle | *Mâchoire de loup* | 3 | 1–4 | piège invisible : 6 à 9 Flamme et état **enchaîné** 3 tours (ne finit aucun déplacement à plus de 3 cases du piège, 5 pour un boss ; marche, poussée, téléportation et charge comprises) ; relance 2 | 4 tours | poison Flamme 3 par tour, 4 tours |
| Contrôle | *Piège à fil* | 4 | 2–5 | 2 fils perpendiculaires au Rôdeur et un explosif à chaque bout (4 cases) : traverser un fil ou marcher sur un explosif fait sauter les deux explosifs (8 à 11 Flamme, cercle de 1 autour de chacun) ; relance 2 | −1 PM aussi | 4 fils (6 cases) |
| Mobilité | *Saut à la poudre* | 3 | 2–4, case libre | téléportation, 4 à 6 Flamme aux ennemis à 1 case de la case de départ (`au_depart`) ; relance 2 | +1 portée | laisse une Mine sur la case de départ (compte parmi ses Mines) |
| Défense | *Écran de fumée* | 2 | soi | glyphe de fumée (cercle de 1) 2 tours : **coupe la ligne de vue** dans les deux sens (champ `fumee`) ; relance 3 | 3 tours | −1 PM aux ennemis qui y sont |
| Soutien | *Fusée éclairante* | 2 | 1–7, sans ligne de vue | cercle de 3 : **révèle** les pièges ennemis (montrés au camp du Rôdeur) et les invisibles (effet `revelation`), −15 % de résistance Flamme 2 tours aux ennemis ; relance 2 | cercle de 4 | −10 % de plus |

- *Adaptations faites en codant* (signalées à l'auteur) : *Flèche de rabat* au rang 5 attire au lieu de pousser une
  cible à plus de 3 cases (plutôt que « choisir le sens ») ; *Bombe artisanale* au rang 3 gagne +1 portée ; le
  Rabatteur monte de 4 % par rang (20 % à Apprenti, 40 % au rang 5) ; *Tir de grâce* reprend le champ `execution` du
  Guerrier. Le Piège à fil pose ses cases sur une ligne perpendiculaire à la direction lanceur → case visée, centrée sur
  elle ; les cases infranchissables sont sautées.
- *Mécaniques nouvelles* : pièges à plusieurs cases de déclenchement (champ `declencheurs` de l'événement `piege_pose`),
  zone de piège `fil`, nombre de pièges par sort, glyphe de fumée qui bloque la vue, révélation des pièges ennemis (le
  client les montre en rouge, infobulle « Piège ennemi »), état `enchaine`, raisons de refus `enchaine` et
  `aucun_piege` ; changements de rang `pieges_max`, `zone_piege`, `duree` (au sol compris), `effets_au_sol`
  (effets ajoutés dans un piège ou une glyphe) et `modifie` (`{ type d'effet : { clé : valeur } }`) ; protocole v26.
  L'IA des monstres sait se servir du Détonateur (pour un Rôdeur joué par l'IA dans les simulations).
- *Plus tard* : aucun monstre ne joue la classe ; 3e Voie Lumière ou Ténèbres à trancher (pistes plus bas).

**Démoniste — Impie ou Flamme**

- *Démoniste Impie* : il **invoque des serviteurs** qui l'aident à se battre, de plusieurs types
  (offensif, tank, soutien…), qui viennent renforcer les rangs de son armée de démons.
- *Démoniste de Flamme* : sorts à cumul. Chaque sort lancé **embrase le terrain** des cases
  touchées : niveaux d'embrasement 1 à 3, puis la case devient **calcinée** si elle est embrasée
  une 4e fois. Chaque sort a des **variantes selon l'embrasement** de la ou des cases touchées.
  Exemple : *Mur de flammes* dure un tour par niveau d'embrasement ; sur une case calcinée, il ne
  dure pas et inflige seulement des dégâts supplémentaires dans la zone du sort.

**Démoniste : conception finale, codée le 20/11/2026** (fil « Ajouter la classe Démoniste au jeu », réponses de
l'auteur ; valeurs provisoires ; fiche `docs/design/classes/demoniste.md`) :

- *Identité* : « Démoniste agréé, ancien sous-traitant du Mordor. Ses démons pointent à l'heure (pas une minute de
  plus, la convention collective des Enfers est formelle) ; lui brûle tout ce qui refuse de signer. » Famille
  distance, il se cache derrière ses serviteurs et tient le terrain par le feu. Tenue orange à liseré noir. Toutes
  les races. 50 PV, 6 PA, 3 PM, 100 d'initiative.
- *Passif* **Pacte de feu** (Apprenti, 5 rangs ; **à revoir**, il ne convient pas complètement à l'auteur) : +6 % de
  dégâts (+1 % par rang), pour lui et ses serviteurs, contre une cible sur une case embrasée ou calcinée ; rang 3 : un
  serviteur invoqué sur une case embrasée a +20 % de PV ; rang 5 : un 3e serviteur en même temps.
- *Serviteurs* (Voie Impie) : **joués par le joueur** (pas par l'IA), juste après leur Démoniste, sans initiative
  propre, en solo, en mode héros comme en ligne ; 2 en même temps ; PV en % des PV max du Démoniste (Diablotin 30 %,
  Molosse 80 %, Succube 40 %), PA et PM fixes par type, les caractéristiques du Démoniste, leurs sorts au rang du sort
  qui les invoque (rang 3 : +1 PM, rang 5 : un sort de plus). Ils disparaissent à la mort du Démoniste et à la fin du
  combat ; un camp où il ne reste que des serviteurs a perdu ; ils taclent, sont taclés, soignés et frappés comme tout
  combattant ; leurs actions font progresser le Démoniste (pratique Impie, réputation), sans butin ni XP pour eux.
  Les monstres n'invoquent pas (pour l'instant). Dessins : monstres existants recoloriés en attendant des planches
  PixelLab (prompts dans `assets/demoniste/PROMPTS.md`).
- *Voie Impie* : Appel du Diablotin (signature, offensif à distance), Trait impie, Nuée de chauves-souris (zone), Main
  du Malin (+20 % par serviteur vivant), Sacrifice (fait exploser un de ses serviteurs : dégâts autour de lui, plus la
  moitié de ses PV restants), Chaînes infernales (−2 PM), Effroi (repousse, −1 PA), Permutation (échange de place avec
  un serviteur), Appel du Molosse (tank, tacle), Appel de la Succube (soins, bonus de dommages).
- *Embrasement* (Voie Flamme) : chaque sort de la Voie Flamme du Démoniste embrase toutes les cases de sa zone, vides
  ou non (+1 niveau ; niveaux 1 à 3, puis **calcinée** à la 4e fois), pour tout le combat ; seule *Explosion de
  cendres* les remet à 0. Les sorts Flamme des autres classes n'embrasent pas. L'embrasement est **séparé entre le
  monde normal et le Monde des ombres**. Chaque sort lit la case visée : **+10 % par niveau**, et un effet propre sur
  une case calcinée. Un ennemi qui **commence son tour** sur une case embrasée (pas calcinée) perd 2 × niveau PV
  (Flamme). Cases teintées d'orange de plus en plus vif, noires une fois calcinées ; l'infobulle de la case donne
  son niveau.
- *Voie Flamme* : Mise à feu (signature, +2 niveaux), Escarbille (calcinée : rend 1 PA), Pluie de soufre (calcinée :
  brûlure 2 tours), Fournaise (calcinée : +50 %), Explosion de cendres (0,4 à 0,6 dégât par niveau de la zone, puis tout
  s'éteint), Mur de flammes (glyphe en travers, 1 tour + 1 par niveau ; calcinée : dégâts tout de suite, sans mur),
  Fumées âcres (−2 PM ; calcinée : −2 de portée), Pas de braise (téléportation, portée 6 vers une case embrasée ;
  calcinée : +1 PM), Peau de cendre (bouclier ; calcinée : épines Flamme), Feu de camp (soins ; calcinée : doublés,
  sans rallumer).

**Paladin : conception finale, codée le 21/11/2026** (fil « Ajouter la classe Paladin au jeu », propositions validées
telles quelles par l'auteur, à ajuster après ses tests ; fiche `docs/design/classes/paladin.md`) :

- *Identité* : « Paladin breveté de l'Ordre du Saint Paratonnerre. Béni par les dieux, foudroyé par eux aussi (souvent).
  Persuadé d'être l'Élu, comme les 214 autres Élus de sa promotion. » Famille corps à corps : la Voie Sacrée (Force +
  Intelligence) se joue en mêlée et en soutien autour de lui, la Voie Tempête (Agilité) à mi-distance (portées 2 à 6) en
  piégeant le terrain. Aucun soin (rôle du Théologue). Tenue blanche et or à liseré bleu électrique. Toutes les races.
  50 PV, 6 PA, 3 PM, 100 d'initiative.
- *Passif* **Saint Paratonnerre** (Apprenti, 5 rangs) : +6 % de dégâts (+1 % par rang) pour lui et ses alliés dans son
  aura ou debout sur un de ses arcs ; rang 3 : rayon de l'aura +1 ; rang 5 : une 4e balise en même temps.
- *Auras* (Voie Sacrée) : un cercle de rayon 2 centré sur le Paladin, glyphe dorée qui le **suit** (marche, poussée,
  téléportation) ; **une seule aura** par Paladin (une nouvelle remplace l'ancienne, pas de relance) ; 3 tours (4 au
  rang 5) ; effet **continu** tant qu'un allié est dedans, Paladin compris, perdu en sortant ; deux Paladins : une même
  aura ne se cumule pas, la plus forte compte. Deux auras : Bravoure (+15 % de dégâts) et Protection (+10 % de
  résistance à tous les éléments).
- *Voie Sacrée* : Aura de bravoure (signature), Coup béni, Marteau lancé, Jugement, Onde sacrée (frappe chaque ennemi
  dans son aura, 1 case sans aura), Coup de bouclier (repousse de 2), Sceau de pénitence (−2 PM), Ruée sainte (fonce en
  ligne sans frapper, l'aura suit), Aura de protection, Bénédiction (+30 Force et Intelligence, 2 tours).
- *Balises et arcs* (Voie Tempête) : *Balise* en pose une sur une case libre ; 3 par Paladin (4 au rang 5 du passif),
  pour tout le combat, la plus ancienne part ; *Saut d'éclair* les déplace. Deux balises d'un même Paladin **alignées**
  (ligne ou colonne) à 6 cases au plus, sans obstacle entre elles, forment un **arc** (les combattants ne le coupent
  pas). Un ennemi qui **entre** sur une case d'arc (marche, poussée, attirance, téléportation), qui **y commence son
  tour** ou qui s'y trouve quand l'arc se forme subit 6 à 9 Tempête, **une fois par arc et par tour** ; l'arc n'arrête
  pas la marche et ne touche jamais les alliés. Les sorts **projectiles** (Étincelle, Foudre céleste) gagnent **+25 % par
  arc** que traverse leur ligne (2 au plus). Un ennemi **casse** une balise (et ses arcs) en entrant sur sa case ou en
  frappant sa case ; visible de tous, elle ne bloque pas la case. Les monstres **évitent** les cases d'arc quand un autre
  chemin existe. Aura et balises restent dans leur dimension (Monde des ombres) ; l'aura suit le Paladin.
- *Voie Tempête* : Balise (signature), Étincelle, Chaîne d'éclairs (rebond à 2 cases), Foudre céleste, Surtension (les
  arcs de la balise visée et ses voisins × 1,5), Aimantation (attire de 3, à travers les arcs), Électrocution (−2 PM,
  −1 PA de plus sur un arc), Saut d'éclair (échange avec une de ses balises), Bouclier statique (bouclier et épines),
  Paratonnerre vivant (la cible sert de balise 2 tours, +1 PM).
- Rangs 3 et 5 des sorts proposés par Claude, provisoires. 3e Voie (Lumière ou Ténèbres) : plus tard. Dessins : planches
  des races recoloriées ; aura dorée, balise en piquet bleu, arc en trait bleu qui crépite. Prompts PixelLab plus tard.

**Ombre — Tempête ou Acier**

- *Ombre Tempête* : s'appuie sur l'Agilité et la vitesse de déplacement, le repositionnement,
  l'engagement rapide : appliquer des dégâts puis repartir en lieu sûr. Elle crée des **images
  rémanentes** : en quittant une case, elle laisse derrière elle un clone à son image, fait de
  foudre, qui **explose au contact d'un ennemi** ou après être resté un tour complet sur le terrain.
- *Ombre Acier* : s'appuie sur l'**invisibilité fréquente** ; elle cumule les bonus sur elle et
  les malus sur l'adversaire pour lui infliger de très lourds dégâts. Une fois dans la mêlée et
  révélée, elle a moins d'échappatoires que l'Ombre Tempête. Elle crée des **armes faites
  d'obscurité** qu'elle cache dans l'ombre d'un ennemi : l'arme le suit et il en subit les effets
  **à son prochain tour** (dégâts à retardement).
- *Les deux Voies* : l'Ombre peut **entrer dans l'ombre d'un allié ou d'un ennemi** et en ressortir
  au moment de son choix.

**Monde des ombres** (nom provisoire, sort de classe de l'Ombre, validé par l'auteur le 17/11/2026, codé le 20/11/2026 avec la
classe, filtre d'ambiance le 02/12/2026) :

- Le sort cible le **lanceur, un allié ou un ennemi**. Lancé hors de la dimension, il **envoie** la cible dans le
  monde des ombres ; lancé dedans, il l'en **fait sortir**.
- Le monde des ombres reprend **exactement la carte du combat** ; seules les entités d'une **même dimension**
  interagissent entre elles. Il n'y a **qu'une dimension**, partagée par toutes les Ombres du combat.
- Une entité envoyée y reste **2 tours** ; une Ombre peut écourter ce séjour avec son sort (sur elle ou une autre
  entité). S'il n'y a **aucune Ombre** dans la dimension, tous en sortent au bout d'**un seul tour**.
- **Visibilité** (révisée le 17/11/2026) : depuis dehors, rien ne se voit en permanence ; quand une entité de la
  dimension **lance un sort**, son **ombre est projetée** dans le monde extérieur, sur sa case. Depuis dedans, des
  **lueurs** marquent **en permanence** les cases occupées dehors, sans qu'on puisse savoir qui est qui ; un invisible
  (de l'autre camp) n'a pas de lueur, comme un invisible qui lance un sort depuis les ombres ne projette pas d'ombre (03/12/2026).
- Les **armes d'ombre à retardement** (accrochées aux entités) sont placées et **visibles dans le monde des
  ombres** : elles servent à « marquer » une cible pour la suivre.
- **Sortie sur une case occupée** : la sortante **échange de place** avec l'entité de cette case hors de la
  dimension, alliée ou ennemie (échange forcé, utilisable pour faire entrer un ennemi en se plaçant sur sa case).
  Un seul échange par case et par entité et par tour ; l'entité entrée par échange ne peut pas ressortir tout de
  suite par effet de sort. Si l'entité de la case a le **buff anti-retour**, pas d'échange : la sortante va sur la
  case libre la plus proche et l'autre reste dehors.
- **Ambiance** (codée le 02/12/2026 : `Art.shadow`, `MapView.SHADOW_GROUND` / `SHADOW_SCENERY` ; réglage validé le 17/11/2026) : un **filtre d'ambiance** posé sur la carte du combat pour
  ceux qui sont dans la dimension des ombres, qui l'assombrit et la passe presque en noir et blanc : **12 % de
  couleur**, **luminosité à 62 %**, **légère teinte bleue** (aperçu sur `brumerive_1_0`). Seulement en combat, puisque
  la dimension n'existe qu'en combat : pas de version hors combat ni de cas particulier pour le placement.
- **Buff anti-retour** à la sortie : **2 tours** (1 tour pour les Ombres).
- Les **effets durables** d'un personnage sont conservés d'une dimension à l'autre.
- **Fin du combat** seulement quand tous les personnages d'un camp sont morts, **ceux des ombres compris** (les
  tuer dedans ou attendre qu'ils sortent).
- Les **boss** sont envoyables, sauf certains, à définir au cas par cas.
- Difficulté de programmation estimée **moyenne** : un filtre de dimension partout (ciblage, zones, cases
  partagées, ligne de vue, tacle, IA, affichage, et masquage côté serveur en multijoueur).

**Ombre : conception finale, codée le 20/11/2026** (fil « Ajouter la classe Ombre au jeu », réponses de l'auteur ;
valeurs provisoires ; fiche `docs/design/classes/ombre.md`) :

- *Identité* : « Assassin à la pige de la Confrérie des Ombres (cotisation non remboursable). Frappe dans le dos et
  repart avant l'addition. » Tenue noire à liseré argent. Toutes les races. Base commune à toutes les classes depuis
  ce jour (demande de l'auteur) : **50 PV, 100 d'initiative**, 6 PA, 3 PM ; seule l'évolution des statistiques les
  distingue ensuite.
- *Passif* **Coup en traître** (Apprenti, 5 rangs) : +6 % de dégâts (+1 % par rang) invisible ou pendant le tour où
  elle sort de l'invisibilité ou du Monde des ombres ; rang 3 : son premier sort de ce tour coûte 1 PA de moins ;
  rang 5 : +1 PM à la sortie.
- *Voie Tempête* (images rémanentes) : *Survoltage* crée une image d'elle-même sur sa case (une fois par tour, comme
  une glyphe en 3D) et chaque sort de mobilité de la Voie en laisse une à son point de départ ; 3 images au plus (la
  4e fait exploser la plus ancienne), **empilables** sur une case ; une image occupe sa case sans rien bloquer ; un
  ennemi qui arrive à son contact ou dessus la fait exploser (un allié la traverse), sinon elle explose au début du
  tour suivant de l'Ombre ; explosion : dégâts propres (8 à 11 Tempête) en croix d'une case, ennemis seulement.
  Sorts : Survoltage, Lame-éclair, Shuriken d'orage (rebond), Coup de tonnerre, Court-circuit (fait exploser ses images
  d'une case, +25 %), Rafale (poussée), **Foudroiement** (en ligne : traverse jusqu'à la case visée, dégâts à tous les
  ennemis traversés, image au départ), Pas de l'éclair, Corps électrique, Vent porteur.
- *Voie Acier* (invisibilité) : invisible, l'Ombre n'est ni vue ni visée directement par l'adversaire (une zone la
  touche), ni taclée ni tacleuse ; un sort de dégâts non discret la révèle ; l'IA l'ignore et, s'il ne reste qu'elle,
  la cherche à sa dernière position connue. Pas de nouveau compteur : bonus et malus cumulables. Sorts : Fondu au noir,
  Surin (+25 % invisible), Lame de jet, Exécution (+5 % par malus de la cible), Arme d'obscurité (discrète, frappe au
  début du prochain tour de la cible, 2 par cible), Coupe-jarret, Entaille (−10 % de résistance Acier, 3 fois), **Dans
  le dos** (derrière la cible ; portée 7 sur un ennemi marqué d'une arme d'obscurité), **Monde des ombres** (sort de
  la Voie Acier, à la place de Feinte : 2 PA, portée 0 à 4, relance 2 tours après un ennemi), Affûtage (+20 Force, 3 fois).
- *Monde des ombres*, réglages : IA limitée à sa dimension (sans cible : vers les lueurs ou la dernière ombre
  projetée) ; glyphes, pièges et images n'agissent que dans la dimension de leur lanceur ; l'arme d'obscurité suit
  sa cible ; en solo, la vue suit la dimension du personnage joué ; l'entrée sur une case occupée de l'autre
  dimension suit la même règle d'échange que la sortie. En ligne (02/12/2026), le serveur ne
  diffuse à chaque joueur que ce que voient son camp et sa dimension (`World.masked_events`, `Combat.masked_snapshot` /
  `masked_event`) : vu de dehors, la case des combattants des ombres est leur dernière ombre projetée (`last_seen`) ; celle
  des invisibles adverses, leur dernière case vue ; pas leurs déplacements, ni le sol (glyphes, pièges, images, braises) de
  l'autre dimension, ni les pièges adverses non révélés, ni les armes d'obscurité sur son camp hors des ombres. Vu des
  ombres, les cases du dehors restent connues (lueurs) ; l'ordre de jeu montre toujours tout le monde (comme Dofus avec
  les invisibles). Le solo n'est pas filtré. Animations propres (PixelLab) plus tard : les sorts jouent l'attaque de la race.

**Rôdeur — Voie Flamme : pièges et explosifs** (idée d'origine ; conception finale codée le 23/11/2026, plus haut)

La Voie Flamme s'articule autour de **pièges explosifs** qui se déclenchent au passage. Le Rôdeur
de Flamme doit prévoir à l'avance le chemin des ennemis, tout en cachant l'emplacement exact de ses
pièges pour être efficace. Pièges principaux :

- *Mâchoire de loup* : piège sur une case. Le personnage qui passe dessus subit des dégâts et se
  retrouve relié au centre du piège par une **chaîne** qui l'empêche de s'en éloigner de plus de
  3 cases.
- *Piège à fil* : piège sur **4 cases en ligne**, perpendiculaire au Rôdeur. Les deux cases
  extérieures contiennent des explosifs, qui sautent si un combattant traverse les fils (les deux
  cases du centre) ou marche directement sur un explosif.

**Chronomancien — Impie ou Givre pur** (remplace le Venomancien)

- *Chronomancien Impie* : il utilise les pouvoirs impies pour dérégler le temps. Un sort spécial
  pose une **glyphe Horloge** au sol autour de la cible, qui passe dans l'état **Manipulation du
  temps**. Ses autres sorts **téléportent** la cible sur les cases du cadran, en la faisant
  **avancer ou reculer** d'un certain nombre d'heures. Chaque heure applique un **effet propre** à
  la cible téléportée sur sa case (exemples : 1 h, −1 PA ; 2 h, poison Impie pendant 2 tours ;
  etc.). Le cadran : les 12 cases à 2 cases de la cible, sans les coins du carré 5 × 5 (C = la
  cible ; 12 h vers le haut de la grille, sens d'affichage en isométrique à fixer) :

  ```
  .  11 12  1  .
  10  .  .  .  2
   9  .  C  .  3
   8  .  .  .  4
  .   7  6  5  .
  ```

- *Chronomancien Givre* : l'entrave par le déplacement des cibles **dans le temps**. Des sorts
  ramènent une cible à **sa position d'il y a X tours**. D'autres l'**envoient dans le futur** : ses
  temps de relance diminuent, mais ses effets en cours s'écoulent d'un coup (bonus retirés) et les
  poisons qu'elle aurait subis lui sont **infligés en une fois**. Il fait surtout ses dégâts par des
  **pulsions temporelles**, qui frappent à chaque tour ou une seule fois à un moment du futur ou du
  passé. Exemple : une pulsion de Givre « passé » inflige des dégâts pour chaque manipulation
  temporelle que la cible a subie dans le passé.

**Chronomancien : conception finale, codée le 23/11/2026** (document de 22 questions du 21/11/2026, propositions
validées telles quelles par l'auteur le 23/11/2026, à ajuster après ses tests ; valeurs provisoires ; fiche
`docs/design/classes/chronomancien.md`, données par `docs/design/chronomancien/produire.py`, tests
`test_chronomancien.gd` et `test_chronomancien_temps.gd`) :

- *Identité* : « Dérègle le temps avec des pouvoirs impies. Toujours en avance, ou en retard, mais jamais à l'heure. »
  Contrôle à mi-distance ; 50 PV, 6 PA, 3 PM, 100 d'initiative (base commune). Voie Impie (Agilité + Perception) : le
  contrôle par le cadran de l'Horloge, portée 6. Voie Givre (Perception) : le temps comme entrave, dégâts différés
  (pulsions) et retours de position. Pas de vrai soin dans le kit.
- *Manipulation temporelle* : chaque heure atteinte sur un cadran (la pose de l'Horloge à 12 h comprise), chaque pulsion
  posée, chaque retour à une case passée et chaque envoi dans le futur. Compteur par cible pour tout le combat
  (`Fighter.manipulations`), affiché dans le cadre de la cible (« Manipulé 4 fois ») ; l'explosion d'une pulsion, *Écho du
  passé* et *Arrêt sur image* ne comptent pas.
- *Passif* **Temps volé** (Apprenti, 5 rangs) : chaque manipulation infligée à un ennemi lui vole une seconde (5 au plus,
  jusqu'à la fin de son prochain tour) ; +2 % de dommages par seconde (+1 % par rang, 6 % au rang 5). Rang 3 : à 5
  secondes, il les dépense pour +1 PA au début de son prochain tour (une fois par tour). Rang 5 : 7 secondes au plus.
- *Mémoire du temps* : le jeu retient la case et les PV de chaque combattant au début de ses 3 derniers tours
  (`Fighter.past_cells`, `past_hp`). « Il y a 1 tour » = sa case au début de son dernier tour commencé (pour le lanceur
  pendant son tour : le début de ce tour). Un retour sur une case occupée échange les places (comme l'Horloge) ; un
  obstacle, une case devenue impraticable ou un occupant inamovible : la case libre la plus proche. Un retour ne change
  pas l'heure du cadran et n'applique aucun effet d'heure.
- *Pulsion temporelle* : charge posée sur la cible, qui explose une seule fois au début de son 2e tour après la pose
  (dégâts Givre, avec la Perception du lanceur au moment de l'explosion) ; 3 au plus par cible ; ne peut pas être
  retirée ; affichée « Pulsion 14 Givre (dans 2 tours) ».
- *Envoi dans le futur* : la cible « saute » N tours sans perdre son tour : ses relances baissent de N, ses poisons
  s'écoulent (les tours de poison infligés d'un coup), ses pulsions de ce délai explosent, ses malus (et ses bonus si elle
  est ennemie) s'écoulent de N tours. Les états non retirables ne bougent pas. Un boss ou mini-boss n'écoule que ses
  poisons et ses pulsions.
- *Inamovible* (état `inamovible`, *Cristal du temps*) : ni poussé, ni attiré, ni échangé, ni déplacé sur un cadran.
- *Voie Impie — l'Horloge* : *Horloge* (signature), *Tic* et *Tac* (±1 h), *Avance rapide* et *Retour en arrière* (±3 h),
  *Contretemps* (+6 h, gros coup et contrôle), *Arrêt sur image* (contrôle : la dernière heure atteinte rejoue son effet,
  sans bouger ; 2 PA, 1 à 6, relance 1), *Rendez-vous* (mobilité : échange de place avec un combattant, allié ou ennemi ;
  2 PA, 1 à 5, relance 2), *Sursis* (défense : rend 50 % des PV perdus depuis le début de son tour précédent ; 3 PA,
  relance 3), *Accélération* (soutien : +1 PM, +20 Agilité et +20 Perception pendant 2 tours ; 2 PA, 0 à 3, relance 3).
- *Voie Givre — le temps comme entrave* : *Pulsion temporelle* (signature, 3 PA, 1 à 6, 12 à 16 Givre, 2 fois par tour),
  *Seconde glacée* (2 PA, 4 à 6, 3 fois par tour), *Hiver éternel* (4 PA, 2 à 6, cercle de 1, 6 à 8), *Fin des temps*
  (5 PA, 1 à 4, 18 à 24), *Écho du passé* (combiné à la signature : 3 à 4 Givre par manipulation déjà subie, 6 au plus),
  *Déjà-vu* (contrôle : ramène à sa case d'il y a 1 tour et −1 PM ; relance 2), *Saut dans le futur* (contrôle : un
  ennemi 2 tours dans le futur ; relance 3), *Point de départ* (mobilité : revient à sa case du début de ce tour, 1 PA,
  relance 2), *Cristal du temps* (défense : bouclier Givre 12 à 16 et inamovible jusqu'à son prochain tour ; relance 2),
  *Heure d'avance* (soutien utile en solo : lui ou un allié avance de 1 tour, relances −1, malus et poisons écoulés de
  1 tour, bonus gardés ; relance 3).
- *Rangs 3 et 5* (+10 % par rang aux valeurs) : Horloge cadran 4 tours / portée 3 ou 4 en ligne ; Tic et Tac 3 fois par
  tour / une heure de plus en coup critique ; Avance rapide et Retour en arrière +10 % de critique / 3 PA ; Contretemps
  relance 1 / 2 PA ; Arrêt sur image 1 PA / sans relance ; Rendez-vous +1 portée / relance 1 ; Sursis 2 PA / relance 2 ;
  Accélération +1 portée / relance 2 ; Pulsion temporelle +10 % de critique / 2 PA ; Seconde glacée +10 % de critique /
  +1 portée ; Hiver éternel 3 PA / −1 PM ; Fin des temps +1 portée / 4 PA ; Écho du passé +10 % de critique / 2 PA ;
  Déjà-vu relance 1 / −1 PA ; Saut dans le futur +1 portée / relance 2 ; Point de départ relance 1 / +1 PM ; Cristal du
  temps 1 PA / +10 % de résistance Givre ; Heure d'avance +1 portée / relance 2. Champs de maîtrise ajoutés pour cela :
  `duree_horloge`, `par_tour`, effets `si_critique`.
- *Monde des ombres* : un retour ne fait pas changer de dimension ; les pulsions suivent leur cible.
- *Plus tard* : aucun monstre ne joue ces mécaniques (l'IA ignore le cadran et ne fuit pas les pulsions) ; planches des
  races recoloriées (violet impie, bleu givre), prompts PixelLab à écrire ; 3e Voie Lumière ou Ténèbres à trancher.

**Arcaniste — refonte : une seule Voie multi-élément** (version Flamme / Givre dans l'alpha 1,
voir plus haut ; la Tempête après)
(inspirée du kit de l'Invoker de Dota)

- Trois petits **sorts d'état élémentaire** (Flamme, Tempête, Givre), « gratuits » : ils coûtent
  1 PA, remboursé aussitôt (le coût empêche seulement de les lancer sans PA).
- Lancer un sort d'état donne un **effet élémentaire permanent** (sans limite de durée). On en
  garde **3 au plus**, identiques ou mélangés dans n'importe quelle combinaison des trois
  éléments, soit **10 combinaisons**.
- Chaque effet élémentaire donne un passif de **+4 % de dégâts dans son élément**.
- Un quatrième sort de classe, *Fusion arcanique*, donne un sort qui dépend de la combinaison
  d'effets : toujours le même sort pour une même combinaison, avec des effets qui reflètent les
  éléments qui le composent.
- **Progression par niveau** : l'Arcaniste a déjà 4 sorts dès le départ (*Composition* et *Fusion
  arcanique*), plus ses sorts créés ; il n'apprend donc pas un sort tous les X niveaux comme les autres
  Voies. Ses niveaux débloquent les **fusions**, en 4 paliers (niveaux à fixer avec la progression
  de l'alpha 2). À la création, le joueur choisit **2 éléments sur 3** (A et B) ; le troisième (C)
  arrive ensuite par petites touches, et reste secondaire une bonne partie de la progression.

  | Palier | Débloque | Sorts créables |
  |---|---|:-:|
  | Niveau 1 | A et B : AAA, BBB, AAB, ABB | 4 |
  | Palier 2 | C en appoint, seulement en « +1 » : AAC, BBC | 6 |
  | Palier 3 | C en élément principal : CCC, CCA, CCB | 9 |
  | Palier 4 | La fusion 1 + 1 + 1 : ABC | 10 |

  L'alpha 1 correspond au premier palier, avec Flamme et Givre imposés.
- **Points de maîtrise** de l'Arcaniste (§ 4.5, *abandonné le 23/11/2026 : les points vont dans les sorts, voir
  « Arcaniste complet »*) : l'Arcaniste les place dans ses **éléments** (Flamme,
  Tempête, Givre). Le niveau d'un élément renforce son passif (+4 % de dégâts par état au départ,
  davantage ensuite) et les sorts créés qui contiennent cet élément, comme les trois orbes de
  l'Invoker. Chaque niveau reste un choix, et les éléments de départ peuvent rester les plus forts.

**Effets et états qu'on ne peut pas retirer.** Certains effets et états ne peuvent pas être
retirés (ni par un sort de retrait des états, comme ceux du Théologue, ni par un envoi dans le
futur du Chronomancien Givre), entre autres les états élémentaires de l'Arcaniste et l'état
Manipulation du temps. Chaque effet ou état dira s'il peut être retiré.

**Troisième Voie Lumière ou Ténèbres** (idée de l'auteur du 12/11/2026, propositions de Claude non
validées, aucune classe tranchée ; éléments notés dans la TODO, « Lumière et Ténèbres ») : chaque classe pourrait gagner une Voie
d'un double élément, **Lumière** (Flamme + Givre) ou **Ténèbres** (Tempête + Acier), *complémentaire*
(il contient un élément déjà joué par la classe) ou *miroir* (il n'en contient aucun).

| Classe | Voies principales | Proposition | Idée de jeu | Contre-proposition |
|---|---|---|---|---|
| Guerrier | Acier | Ténèbres (complémentaire) | Chevalier noir : lames d'ombre, entrave au contact | Lumière (miroir) : champion radieux, frappes qui éblouissent (portée réduite), aura qui révèle les invisibles |
| Rôdeur | Acier / Flamme (depuis le 23/11/2026) | Ténèbres (complémentaire) | Chasseur nocturne : tir depuis l'obscurité, pièges d'ombre qui immobilisent | Lumière (miroir dans l'alpha, complémentaire avec la Flamme) : fusées éclairantes qui révèlent pièges et invisibles, tirs guidés par une source de lumière posée |
| Arcaniste | Flamme / Givre / Tempête | Lumière (complémentaire) | Prismes et rayons ; recoupe les fusions Flamme + Givre de *Composition* | Ténèbres (complémentaire par la Tempête) : le vide, trou noir qui attire, absorbe les états élémentaires et les relâche |
| Théologue | Sacré | Lumière (complémentaire du thème) | Auréoles et rayons qui soignent selon la ligne de vue | Ténèbres (miroir) : inquisiteur, soins par vol de vie, ombres qui retiennent les ennemis loin des alliés |
| Chronomancien | Impie / Givre | Lumière (complémentaire) | « Lumière d'étoiles mortes » : voir et rejouer le passé, reflets décalés dans le temps | Ténèbres (complémentaire par la Tempête de l'Impie) : nuit éternelle, cibles figées hors du temps dans l'ombre, tours sautés |
| Paladin | Sacré / Tempête | Ténèbres (complémentaire) | Paladin déchu, parodie du héros sacré : auras qui affaiblissent au lieu de bénir | Lumière (complémentaire du thème) : paladin radieux, marteau éblouissant, aura de lumière qui suit les alliés ; recoupe la Voie Sacrée |
| Myrmidon | Acier / Givre | Lumière (complémentaire) | Bouclier-miroir qui renvoie les sorts et éblouit | Ténèbres (complémentaire par l'Acier) : rempart d'ombre, ombres qui agrippent qui frappe un allié gardé, provocation par l'entrave |
| Ombre | Tempête / Acier | Lumière (miroir) ou Ténèbres (fusion de ses deux Voies) | Ombres projetées depuis une source de lumière, ou entrave par les ombres (façon Naruto) | Ténèbres (fusion de ses deux Voies) : entrave par les ombres façon Naruto, ombres qui immobilisent et rapprochent |
| Démoniste | Impie / Flamme | Ténèbres (complémentaire) | Démons d'ombre qui agrippent, serviteurs tapis dans l'obscurité | Lumière (complémentaire par la Flamme) : Lucifer, « porteur de lumière » déchu, flammes froides, serviteurs lumineux qui aveuglent |

Avec la Lumière pour l'Ombre : 5 classes Lumière, 4 Ténèbres ; avec toutes les contre-propositions : 4 Lumière, 5 Ténèbres.

Mécaniques que ces pistes demandent : glyphes qui suivent leur lanceur (aura), balises et arcs
entre deux cases (dégâts à la traversée, renfort des projectiles), état du terrain cumulable
(embrasement, calciné), clones qui explosent, armes à dégâts différés, entrée dans l'ombre d'un
combattant, états élémentaires cumulables et sort généré selon une combinaison ; aura de
provocation, assommer (tour passé), terrain modifiable (obstacles démolis, eau et trous gelés),
piège qui enchaîne sa victime (rayon de 3 cases), piège sur plusieurs cases déclenché par un fil ; glyphe cadran et téléportation d'une heure à
l'autre, mémoire des positions passées, avance du temps sur une cible (relances, durées, poisons),
pulsions temporelles différées.

### 4.4 Caractéristiques

| Carac. | Effet |
|---|---|
| **Vitalité** | Points de vie |
| **Force** | Dégâts, soins et boucliers Acier (physique) |
| **Intelligence** | Dégâts, soins et boucliers Flamme |
| **Perception** | Dégâts, soins et boucliers Givre (ancienne Chance, sans effet sur la prospection) |
| **Agilité** | Dégâts, soins et boucliers Tempête ; esquive, initiative |

**Refonte du 29/10/2026 (§ 4.5, faite sur `main`)** : la **Chance devient la Perception** (même
rôle pour le Givre et l'Impie ; `perception` dans les données et le code depuis le lot 1) et **ne
donne plus de prospection** ; la **Sagesse est supprimée** (ses lignes d'objets converties en
prospection au lot 1) ; la résistance au retrait de PA/PM qu'on lui prévoyait deviendra une
statistique d'objet. Les mentions de la Sagesse qui restent dans la conception des métiers et des
chefs-d'œuvre (§ 10.3, § 10.4) sont à remplacer, au choix de l'auteur.
La prospection vient de sa base (100), de l'équipement, du passif de race et d'autres mécaniques à
définir (Fétiches § 7.6, consommables). Les caractéristiques se gagnent par la pratique, avec un
plafond (§ 4.5).

**Les 6 éléments :** 4 éléments de base et 2 éléments composés, chacun appuyé sur deux éléments de
base.

| Élément | Caractéristique | Résistance de la cible |
|---|---|---|
| Acier | Force | Acier |
| Flamme | Intelligence | Flamme |
| Givre | Perception | Givre |
| Tempête | Agilité | Tempête |
| **Sacré** | Force + Intelligence | (Acier + Flamme) / 2 + Sacré |
| **Impie** | Agilité + Perception | (Tempête + Givre) / 2 + Impie |

**Règle :** chaque effet chiffré a un élément (dégâts, soins, boucliers, et plus tard poisons,
pièges, invocations…) et grandit avec la caractéristique de cet élément, jamais avec une
caractéristique fixe : un soin Sacré profite de la Force et de l'Intelligence, un bouclier Tempête de
l'Agilité, un soin Acier de la Force. Chaque point d'une caractéristique donne 1 % à tous les effets
qui en bénéficient. Un sort Sacré profite donc autant de 100 d'Intelligence seule que de 50 de Force et 50
d'Intelligence (10 à 20 de base → 20 à 40 dans les deux cas) ; le second profil aura en plus des
bonus sur les sorts d'Acier, le premier plus de bonus en Flamme : c'est au joueur de choisir.

**Résistances combinées :** la résistance au Sacré est la moyenne des résistances à l'Acier et à la
Flamme, plus la résistance propre au Sacré. Exemples : 10 % Flamme, 5 % Acier et 5 % Sacré donnent
(10 + 5) / 2 + 5 = 12,5 % ; avec une faiblesse, 10 % Flamme, −5 % Acier et 15 % Sacré donnent
(10 − 5) / 2 + 15 = 17,5 %. Idem pour l'Impie avec la Tempête et le Givre. Les demi-points sont
gardés.

**Statistiques dérivées :** PV, PA (6 de base), PM (3 de base), Initiative, Portée (+0), Prospection
(100 de base), **Dommages** (+0), Coups critiques %, Résistances % par élément, Soins, Invocations max.

**Dommages :** bonus de dégâts **brut**, sans élément, surtout apporté par les objets. +5 Dommages
ajoutent 5 dégâts à chaque ligne de dégâts de n'importe quel sort ou arme, quel que soit son
élément ; ils ne sont multipliés par aucune caractéristique et ne sont réduits par aucune résistance
élémentaire. Ils ne s'appliquent pas aux soins.

**Formules en place (alpha) :**

- Dégâts = base du sort × (100 + caractéristique de l'élément) % × (100 − résistance de la cible) %
  + Dommages. Pour le Sacré et l'Impie : somme des deux caractéristiques ; résistance = moyenne des
  deux résistances de base + résistance propre à l'élément composé.
- Soins et boucliers = base × (100 + caractéristique de leur élément) % (somme des deux pour le
  Sacré et l'Impie). Ni résistance ni Dommages ne s'y appliquent.
- Bouclier : points qui absorbent les dégâts reçus avant les PV ; plusieurs boucliers s'additionnent ;
  ce qui reste disparaît au début du prochain tour du porteur.
- PV max = PV de la Voie + Vitalité (plus de PV par niveau depuis la refonte, § 4.5).
- Initiative = initiative de la Voie + Force + Intelligence + Perception + Agilité (pas la Vitalité)
  + bonus d'équipement.
- Prospection = 100 + bonus d'équipement + passif de race (Gobelin : +20) ; aucune caractéristique
  ne la change (`Character.prospection`).
- Les bonus des objets équipés s'ajoutent aux caractéristiques (et à PA, PM, portée, initiative,
  prospection).
- Les races ne donnent plus de caractéristiques (29/10/2026) : seulement leur passif et leur sort.

#### Épines, dégâts spectraux et dégâts dévastateurs (conception de l'auteur du 03/11/2026, codé le 10/11/2026 sur `dev`)

**Codé** (`Combat._thorns`, `_part`, `damage_value`) : toutes les règles ci-dessous, avec les dommages de
mêlée (§ 10.4, au contact : × (100 + %) sur les dégâts finaux, avant la réduction fixe), comme statistiques
d'équipement (`epines_<sorte>` en %, `epines_<sorte>_fixes`, `reduction_degats`, `degats_spectraux(_fixes)`,
`degats_devastateurs(_fixes)`, `dommages_melee`), lignes de forge aux plafonds ci-dessous et
`caracteristiques` des monstres. **Reste** : choisir les monstres qui les introduisent et les ressources qui
les portent (demande de l'auteur).

**Épines** : renvoi à l'attaquant d'une partie des dégâts subis. Elles ne réduisent pas les dégâts
reçus, elles renvoient seulement un montant. Chaque épine existe en **fixe** (par coup subi) et en **%**
(des dégâts subis), en **brut** ou par **élément** (Acier, Flamme, Givre, Tempête, Sacré, Impie).

- **Base** : les dégâts **subis** après tous les bonus, résistances et boucliers ; un coup entièrement
  absorbé par un bouclier ne renvoie rien. Tout dégât d'un adversaire compte, à toute distance (sorts,
  armes, poisons et pièges, renvoyés à leur lanceur) ; pas les dégâts d'un allié.
- **Un jet par type** : le fixe et le % d'un même type s'additionnent en un jet ; le brut et chaque
  élément font des jets séparés. 10 épine brute fixe et 10 épine Flamme fixe sur un coup à 20 renvoient
  10 brut et 10 Flamme ; 10 Flamme fixe et 20 % Flamme sur 100 renvoient un jet de 30 Flamme.
- **Plafond** : le total renvoyé (brut et éléments) ne dépasse pas **60 % des dégâts subis**. Au-delà,
  chaque jet est ramené au prorata de son montant calculé, avant la réduction par l'attaquant.
- **Réduction chez l'attaquant** : l'épine brute ignore les résistances, seule la **réduction de dégâts
  fixe** la baisse ; l'épine élémentaire est réduite par la résistance de l'élément (Sacré et Impie :
  résistance combinée, ci-dessus) puis par la réduction fixe. 20 % d'épine Flamme sur 100 renvoient 20
  Flamme, 18 contre 10 % de résistance Flamme.
- **Montant pur** : ni caractéristique, ni Dommages, ni critique n'augmentent une épine.
- **Pas d'épine sur épine** : un renvoi ne déclenche jamais les épines de l'attaquant. Le renvoi peut
  tuer l'attaquant et compte pour sa progression comme dégâts subis.

**Réduction de dégâts fixe** (nouvelle statistique, 12 points par point, +8 au plus par objet) : retire un montant fixe à
chaque coup reçu ; c'est la seule défense contre l'épine brute.

**Dégâts spectraux** (fixe et %) : contre les épines. Ils n'augmentent pas les dégâts : ils rendent
**spectrale** une partie des dégâts infligés, sans lien avec leur élément, et cette part ne compte pas
pour les épines de la cible. Fixe et % s'additionnent, plafonnés à **50 % des dégâts infligés**. Un coup
à 100 dont 50 sont spectraux ne compte que pour 50 : 60 % d'épine renvoient 30 au lieu de 60.

**Dégâts dévastateurs** (fixe et %) : contre les profils tout épines et soins. Même principe : une part
des dégâts infligés (fixe + %, au plus **50 %**) baisse aussi les **PV max** de la cible, d'autant ; ces
dégâts retirent normalement des PV, et on ne soigne plus au-dessus du nouveau maximum. Une cible ne perd
pas plus de **60 % de ses PV max** du début du combat (Vitalité et équipement compris) ; les PV max
reviennent à la fin du combat. Les dégâts dévastateurs ne changent pas les renvois d'épines.

**Plafonds par objet et score** (§ 10.4, toutes les lignes sous 100 points) : épine brute 14 points par
point fixe (+7 au plus) et 20 par % (+5 %) ; épine élémentaire 11 par point fixe (+9) et 16 par %
(+6 %) ; dégâts spectraux et dévastateurs 20 par point fixe (+5) et 10 par % (+10 %). Une pièce peut
porter l'épine brute et des épines de plusieurs éléments à la fois, chacune avec son plafond, dans la
limite de 8 lignes.

**Introduction** : des monstres font découvrir ces mécaniques (épines, dégâts spectraux et dévastateurs,
sans le plafond d'équipement) et donnent des ressources de forge qui les portent.

### 4.5 Progression : réputation et maîtrises

**Refonte décidée par l'auteur le 29/10/2026, cible de l'alpha test 2 ; lots 0 à 3 déjà faits sur
`main` (le personnage n'a plus de niveau dans le jeu actuel, les métiers gardent le leur jusqu'au
lot 4).** Il n'y a plus de niveau de personnage, ni de niveau d'arme, ni de niveau de métier. Un personnage se distingue par ses
**maîtrises** et sa **réputation** dans chaque classe et chaque métier qu'il pratique, par ses
caractéristiques et par son équipement. L'ancien système (niveaux 1 à 30) est décrit en fin de
section ; partout où ce document parle encore du niveau du personnage, d'un niveau requis ou d'un
niveau de métier, il décrit cet ancien système ; les monstres ont un **palier** (1 à 5, § 8.1), mesure de
leur menace. Les chiffres ci-dessous sont des
**pistes à équilibrer** avec `tools/simulation.gd`, pas des règles fixées.

#### Principes (décisions de l'auteur)

- **Activités** : chaque classe et chaque métier est une activité, avec sa **réputation** et ses
  **points de maîtrise**, propres à cette activité et conservés pour toujours.
- **Réputation** : total cumulé de ce qu'on a accompli dans l'activité ; elle ne baisse jamais. Elle
  **débloque** : sorts (rangs, § 5.1), compétences et recettes spéciales de métier, chef-d'œuvre
  (§ 10.4), et l'accès à une nouvelle activité.
- **Points de maîtrise** : gagnés en même temps que la réputation, ils se **répartissent** dans les
  sorts de la classe (ou les compétences du métier) pour les faire monter. Un sort ne monte **pas**
  parce qu'on le lance souvent : on peut jouer une spécialisation pour accumuler des points, puis les
  placer dans d'autres sorts pour en commencer une nouvelle. Pas de remise à zéro des points placés,
  donc pas de coût de nouvelle répartition : les points d'une classe restent acquis quand elle est
  inactive, et chaque classe accumule les siens.
- **Une seule classe active à la fois**, changée librement **hors combat**. Commencer une autre
  classe, c'est repartir de zéro en réputation et en maîtrises dans cette classe ; seules les
  **caractéristiques** suivent le personnage.
- **Nouvelle activité** : un personnage commence avec sa classe ; un palier de réputation dans une
  activité ouvre le droit d'en commencer une autre (autre classe ou métier). Les **maîtres de classe et
  de métier** (PNJ des capitales) expliquent la réputation, les maîtrises et ce changement.
- **Équipement sans condition** : toute arme et tout objet s'équipe dès le départ ; seule la
  difficulté d'obtention (ressources rares, monstres difficiles, prix) les rend moins accessibles.
  Recevoir du matériel de ses amis est accepté.
- **Caractéristiques plafonnées** et gagnées par la pratique (plus bas). Un personnage ancien a toutes
  ses caractéristiques au plafond et garde cet avantage sur un nouveau : c'est un choix assumé.

#### Difficulté d'un combat : la pièce centrale

Toutes les montées (réputation, maîtrise, caractéristiques) passent par un **facteur de
difficulté**, qui compare la menace des monstres à la force du joueur, pour qu'on ne progresse pas en
écrasant des monstres faciles :

- **Menace** du combat : paliers des monstres (1 à 5, leur mesure de puissance depuis le 11/11/2026) ;
  en groupe, comparée à la force de tout le groupe.
- **Force** du joueur : tirée de sa réputation et de ses maîtrises dans la classe active (un « niveau
  équivalent », interne au calcul, jamais affiché comme un niveau de personnage).
- **Facteur** (piste) : monstre bien au-dessus de la force du joueur ×1,5 ; à sa mesure ×1 ; un peu
  en dessous ×0,5 ; très en dessous ×0,1 (presque rien). **Formule du lot 2** (`Progression`) : rapport
  = somme des paliers des monstres du combat / somme des paliers de réputation des joueurs dans leur
  classe active (Inconnu compté 1, `Progression.player_tier`, depuis le 11/11/2026) ; facteur
  interpolé entre les points (0,4 → ×0,1), (1 → ×0,5), (2 → ×1), (3 et plus → ×1,5). Le niveau
  équivalent (ancienne courbe d'XP sans le ×3,5) ne sert plus qu'aux métiers (récolte, lecture des
  ressources à la forge).

#### Ce qui fait progresser en combat

| Action | Réputation de classe | Points de maîtrise | Caractéristiques |
|---|---|---|---|
| Sort qui a un **effet réel** : dégâts infligés à un ennemi, soins de PV réellement perdus, bouclier qui absorbe | principale source | oui (une part de la réputation) | la caractéristique de l'élément du sort, ou de chacun de ses éléments à égalité (Sacré : Force et Intelligence par moitié ; Impie : Agilité et Perception par moitié) |
| Sort utilitaire qui touche une cible (déplacement, bonus, malus) | oui, moins | oui | aucune (pas d'élément) |
| Monstre vaincu | un peu (partagé par le groupe) | oui | aucune |
| **Coups reçus** (PV réellement perdus) | non | non | **Vitalité** (endurance) |

- Le gain d'un sort dépend des **PA dépensés** et du facteur de difficulté, pas des dégâts : un gros
  équipement ne fait pas progresser plus vite.
- Lancer un sort dans le vide, sur un allié à pleine vie ou sur un monstre très facile ne rapporte rien
  ou presque. Les gains d'un même combat sont plafonnés (contre les combats sans fin).
- En groupe, chacun gagne par ses propres actions ; le facteur de difficulté est celui du groupe.

#### Caractéristiques

- Cinq caractéristiques : **Vitalité, Force, Intelligence, Perception** (ancienne Chance) et
  **Agilité** ; la **Sagesse est supprimée** (§ 4.4).
- Elles montent **par la pratique** (tableau ci-dessus) et plus lentement à l'approche du
  **plafond** : **300 points gagnés pour chaque caractéristique**, Vitalité comprise (décision de
  l'auteur du 29/10/2026, `Character.STAT_CAP`) ; équipement et panoplies s'ajoutent au-dessus du
  plafond, les races ne donnent rien.
- Elles appartiennent au **personnage**, pas à la classe : passer d'un Guerrier (Acier) à un Rôdeur
  (Acier / Tempête) garde la Force, il faut monter l'Agilité ; passer à un Arcaniste (Flamme / Givre)
  repart de zéro pour l'Intelligence et la Perception.
- Plus de points de caractéristique à répartir ni de bouton « Réinitialiser » : la fiche montre les
  points gagnés et le plafond.
- **PV max** = PV de la Voie + Vitalité (plus de PV par niveau).

#### Réputation de classe : paliers (piste)

| Palier | Réputation | Débloque |
|---|---|---|
| Inconnu | 0 | sorts de rang I (le kit actuel) |
| Apprenti | 1 000 | passif de classe (5 rangs, gabarit du 15/11/2026, § 4.3) |
| Compagnon | 5 000 | sorts de rang II ; droit de commencer une autre activité |
| Vétéran | 13 000 | derniers sorts de rang II |
| Maître | 29 000 | quête de Voie : rang III, Voie Miroir (§ 5.3) |
| Légende | 61 000 | titre, apparence (prestige, pas de puissance) |

Pour l'instant (demande de l'auteur du 12/11/2026), **aucun sort ne se débloque par palier** : tous
les sorts de la Voie, rang II compris, sont disponibles dès le début (`sorts_rang_2` à 0).

Noms provisoires ; chaque camp pourra avoir les siens (« Délégué syndical » chez les gobelins). Le
palier Compagnon vise la fin des zones de départ (≈ 4 à 5 h de jeu).

#### Maîtrise des sorts

- Chaque sort a **5 rangs de maîtrise** (0 au départ). Monter au rang n coûte n points (15 points
  pour un sort au rang 5).
- Chaque rang donne **+10 % aux valeurs de base** du sort (dégâts, soins, boucliers ; +50 % au
  rang 5) ; les rangs **3 et 5** ajoutent un effet propre au sort (portée, relance, coût, effet en
  plus). Voie pilote : le Guerrier (ci-dessous) ; les autres Voies suivront une fois le modèle
  validé en jeu.
- Aperçu des rangs (25/11/2026, demande de l'auteur) : la fiche d'un sort liste, pour chaque rang au-dessus du rang
  actuel, les lignes qui changent (valeurs, coût, portée, effet en plus ; `SpellsWindow.rank_preview`) ; les
  compétences de métier montrent leurs valeurs aux rangs suivants. Les passifs décrivent leurs rangs dans leur texte.
- Nombre total de points d'une classe : **non plafonné** (décision de l'auteur du 12/11/2026 : on doit
  pouvoir maxer sa classe, mais pas trop vite). La fenêtre des sorts montre 20 cases par Voie (sorts
  à venir compris) : 20 sorts au rang 5 = 300 points, 315 avec le passif de classe (gabarit du 15/11/2026, § 4.3).

#### Rythme des points de maîtrise (décidé et codé le 12/11/2026)

Constat (calcul sur `Progression`, 3 monstres de son palier, ~24 PA utiles et ~2 min par combat) :
avec 1 point par 500 de réputation et la réputation des monstres vaincus tirée de leur ancienne XP
(×23 entre un palier 1 et un palier 4), Apprenti en ~10 combats, Compagnon en ~50, Légende en ~200
(~7 h, 200 points) : trop lent au tout début, beaucoup trop rapide ensuite. Décisions :

- **Points par palier, rapides au début** : 20 points dans chaque palier, **100 points à Légende**
  (12/11/2026 ; 30 par palier depuis le 03/12/2026, voir plus bas).

  | Palier atteint | Réputation | Réputation par point | Points cumulés |
  |---|---|---|---|
  | Apprenti | 1 000 | 50 | 20 |
  | Compagnon | 5 000 | 200 | 40 |
  | Vétéran | 13 000 | 400 | 60 |
  | Maître | 29 000 | 800 | 80 |
  | Légende | 61 000 | 1 600 | 100 |

  Au-delà de Légende, la réputation continue de donner des points, un par 1 600 pour l'instant (rythme
  à fixer, voir plus bas).
- **Réputation d'un monstre vaincu selon son palier** (plus son ancienne XP) : 10 × palier ×
  facteur de difficulté, partagée par le groupe.
- **Écart entre deux paliers ×2 à partir de Compagnon** (validé le 12/11/2026 après la simulation,
  paliers à 1 000, 5 000, 13 000, 29 000 et 61 000 ; avant : 15 000, 40 000 et 100 000) : ne pas allonger
  artificiellement la progression d'une classe. La table est commune aux classes et aux métiers.
  Simulation (`tools/simulation.gd`, 6 combats par Voie et par groupe, combats contre son palier,
  ~20 s par tour + 30 s de déplacement) : 64, 88, 134 et 159 de réputation par combat gagné contre les
  paliers 1 à 4 (6,5 / 10 / 11 / 26 tours), soit ~1 400, ~1 350, ~1 900 et ~1 050 par heure. Temps cumulé :
  Apprenti 0 h 45, Compagnon 3 h 30, Vétéran 9 h 20, Maître 18 h, **Légende ~49 h** (82 h avec les
  anciens paliers).
- **À réfléchir : réputation reposée** (×2 sur les premiers gains de la journée), qui inciterait aussi
  à se connecter chaque jour.
- **Décidé le 15/11/2026 (gabarit des classes, § 4.3), codé le 03/12/2026** : une classe complète vaut
  **315 points** (20 sorts et le passif au rang 5). **30 points par palier**, **150 à Légende** (une Voie
  complète, ou deux à moitié), puis **1 point par 800** de réputation : la classe complète demande
  ~193 000 de réputation, **~140 h** à ~1 400 par heure (Légende ~49 h, puis ~90 h). Réputation par point :
  33, 133, 267, 533 puis 1 067 selon le palier. Codé : `Character.CLASS_POINTS_PER_TIER` (30) et
  `CLASS_REPUTATION_PER_POINT_AFTER_LEGEND` (800). Les métiers gardent 1 point par 500.

| Sort du Guerrier | Base | Rang 3 | Rang 5 |
|---|---|---|---|
| Frappe | 3 PA, mêlée, 8–12 Acier, 2 par tour | +5 % de critique | retire 1 PM à la cible (1 tour) |
| Lancer de hache | 4 PA, portée 2–5, 6–9 Acier | portée 2–6 | coûte 3 PA |
| Tourbillon | 4 PA, autour de soi, 7–10 Acier | repousse d'une case | zone de taille 2 |
| Second souffle | 2 PA, soin Acier 12–18, délai 3 | délai 2 | bouclier Acier égal à la moitié du soin |
| Charge | 3 PA, portée 2–4, 6–9 Acier, délai 2 | portée 2–5 | délai 1 |
| Cri de guerre (rang II jusqu'au 23/11/2026) | 3 PA, Dommages +4–6 aux alliés à 2 cases pendant 2 tours, délai 4 | délai 3 | zone de taille 3 |
| Fendoir (rang II jusqu'au 23/11/2026) | 5 PA, mêlée, 16–22 Acier, +6 % par cran de Rancune (dépensés) | +5 % de critique | coûte 4 PA |

**Chronomancien** : rangs 3 et 5 réécrits le 23/11/2026 (un effet propre par sort, voir « Chronomancien : conception
finale » plus haut et `docs/CLASSES.md`). L'Arcaniste, le Rôdeur et le Théologue ont leurs rangs 3 et 5 depuis le
23/11/2026 (§ 4.3).

#### Métiers

Voir § 10.2 : pas de niveau de métier, réputation et maîtrise de métier sur le même modèle, la
difficulté venant de la rareté des ressources.

#### Où en est la refonte (29/10/2026)

**Lot 1 fait, sur `main` (décision de l'auteur)** : plus de niveau, d'XP ni de points à répartir ;
`Character.classes` (réputation, points de maîtrise et rangs des sorts par classe), `earned`
(caractéristiques gagnées, plafonds 100 et 300 pour la Vitalité), paliers et points de maîtrise
(un par 500 de réputation à l'époque ; 20 par palier du 12/11/2026, 30 depuis le 03/12/2026, `Character.earned_points`) ; commandes `changer_voie`
(hors combat ; elle donnait aussi l'équipement de départ de la nouvelle classe, supprimé au lot 3)
et `maitriser` (rang de
maîtrise d'un sort, sans effet en combat avant le lot 2) ; protocole v8. Chance renommée Perception
dans les données et le code ; Sagesse supprimée (ses lignes d'objets converties en prospection, le
bonus des Humains en Force) ; prospection sans caractéristique ; aucune condition d'équipement.
Jusqu'au lot 2, la réputation venait de l'XP des monstres vaincus. Les vieilles sauvegardes
sont converties (XP / 3,5 en réputation, points investis en points gagnés, `chance` → `perception`).
Les niveaux de métier sont restés jusqu'au lot 4, `niveau_min` des quêtes n'est plus vérifié (lot 5).

**Lot 2 fait (29/10/2026, sur `main`)** : gains par action (`core/character/progression.gd`). Le
combat note la pratique de chaque joueur (`Combat.practice`) : PA d'un sort à effet réel par
élément (dégâts qui retirent des PV à un ennemi, soin de PV perdus, bouclier posé sur un allié quand
il absorbe, une fois ; un sort à plusieurs éléments qui a un effet réel partage ses PA à égalité
entre tous ses éléments de dégâts, soins et poisons, même si la cible meurt à la première instance :
13/11/2026, demande de l'auteur), PA d'un sort utilitaire qui touche quelqu'un, PV réellement perdus. Un poison
et une glyphe comptent les PA de leur sort répartis sur leurs tours, à chaque tour qui blesse ; un
piège, à son déclenchement. À la fin du combat (victoire ou défaite), au facteur de difficulté du
groupe : **2 de réputation par PA** à effet réel, la moitié pour un sort utilitaire, plus un quart de
l'XP des monstres vaincus partagé entre les joueurs ; **0,015 point de caractéristique par PA** dans
la caractéristique de l'élément (Sacré et Impie par moitié ; relevé à **0,03** au lot 3) ;
**0,02 Vitalité par PV perdu** ;
plafond de 60 PA et 200 PV comptés par combat. Les caractéristiques montent plus lentement près du
plafond (× (1 − points / plafond), au moins ×0,2), les fractions se gardent (`Character.practiced`,
sauvegardées). Simulation (Brumerive, joueur au niveau des monstres) : 13 à 150 de réputation par
combat gagné, ≈ 50 en moyenne, soit Compagnon en une centaine de combats. Rangs de maîtrise
appliqués en combat (`Spell.mastered`, champ `maitrise` des sorts) : +10 % par rang, effets des
rangs 3 et 5 du Guerrier comme dans le tableau ci-dessus (Frappe : rang 5, retrait d'1 PM ; Second
souffle : rang 5, bouclier Acier 9–14). Sorts de rang II (`sorts_rang_2` des Voies, débloqués par la
réputation) : **à valider par l'auteur**, deux propositions pour le Guerrier, *Cri de guerre*
(Compagnon : 3 PA, Dommages +4–6 aux alliés à 2 cases pendant 2 tours, délai 4) et *Fendoir*
(Vétéran : 5 PA, mêlée, 16–22 Acier). Fenêtre des sorts : rang de maîtrise et bouton pour placer
des points ; écran de fin de combat : difficulté et caractéristiques gagnées. Les quêtes donnent
toujours leur réputation telle quelle (lot 5). **Sorts de rang II validés par l'auteur** le
29/10/2026 (à revoir si les tests montrent un souci).

**Lot 3 fait (29/10/2026, sur `main`)** : objets sans conditions, niveau affiché comme **palier**
dans les fenêtres (inventaire, boutique, infobulles, atelier), prix d'achat selon le palier (§ 9.2).
La pratique d'une caractéristique passe à 0,03 point par PA : un Compagnon (≈ 100 combats) a
≈ 50 points dans son élément, comme l'ancien niveau 13. **Demande de l'auteur intégrée au lot 3** :
plafond de **300 par caractéristique** (Vitalité comprise), le reste venant de l'équipement ; plus
de bonus de caractéristiques de race (les passifs et sorts raciaux restent) ni d'équipement de
départ (20 brumes seulement ; `bonus` des races et `equipement_depart` des Voies refusés par la
validation). Les bonus des panoplies 15 et 30 sont gardés (à revoir avec les retours : un
personnage au plafond y gagne 300 + 200). **Menace affichée** : la bulle d'un groupe
dit sa menace pour le personnage (« Menace : faible (gains × 0,5) » : négligeable sous ×0,2, faible
sous ×0,75, à votre mesure sous ×1,25, redoutable au-delà ; `Progression.threat_name`,
`MapView.threat_line`), et la carte du monde, au survol d'une carte visitée, les paliers
de ses monstres et la menace de deux monstres du palier moyen (`GameData.map_tier_range`). La
Sagesse avait déjà quitté toutes les données au lot 1 (pas de race Squelette ni de monture dans le
jeu pour l'instant). La menace ne compte que le personnage, pas son groupe (le client ne connaît
pas la réputation des autres).

**Lot 4 fait (02/11/2026, sur `main`)** : métiers sans niveau, réputation, points de maîtrise et
compétences de métier, récolte ouverte, gains selon la difficulté du palier (détails en § 10.2).

**Lot 5 fait (10/11/2026, sur `dev`)** : quêtes sans condition de niveau (`niveau_min` supprimé des données et
de la validation) ; maîtres des Voies (Dame Prudence à Brumerive, Grizzla à Crasse-Roc, Aerendil à Sylvebrume,
Maître Polyvalent à Hautepierre) qui expliquent réputation, maîtrise, caractéristiques et changement de classe
(au palier Compagnon, `Character.NEW_CLASS_REPUTATION`) ; les forgerons, maîtres de métier, expliquent la
réputation de métier et l'infusion. Les métiers restent tous ouverts (confirmé par l'auteur le 10/11/2026). 

**Lot 6 fait (03/12/2026, sur `main`)** : interface et documents sans niveaux. Fiche, fenêtre des sorts,
des métiers, carte du monde et infobulles montraient déjà paliers, réputation et maîtrise ; restaient la bulle
des ressources sur la carte (« palier » au lieu de « niv. ») et le palier de forge lu dans la fenêtre des
métiers (`Forge.tier`, plus le niveau équivalent). Le catalogue donne le palier des objets (comme `Item.tier`),
sans colonne Conditions ni XP des monstres ; guide des testeurs et `game/data/README.md` parlent en paliers.
Le champ `xp` des monstres est supprimé et refusé (réputation d'un monstre vaincu = 10 × palier, § 4.5 ; plus de `xp`
dans l'événement de fin de combat) ; le `niveau`
des quêtes reste, non affiché, pour l'ordre du journal et la réputation donnée.

#### Ancien système (avant le 29/10/2026)

- Niveau max 30 ; par niveau, 5 points de caractéristique à répartir et 1 point de sort ; PV max +5
  par niveau au-delà du 1er.
- Courbe d'XP : passer du niveau n à n+1 coûte 60·n + 20·n² XP. L'XP de combat est multipliée par
  3,5 (`Character.XP_RATE`) pour finir tout le contenu (1 → 30) en 4 à 5 h.
- Bouton « Réinitialiser » gratuit sur la fiche (touche C) : tous les points investis sont rendus.
- L'ancienne cible de l'alpha 2 (1 → 30 en ≈ 15 h, rendement décroissant des caractéristiques) est
  remplacée par la refonte ci-dessus.

### 4.6 Mode héros (demande de l'auteur, 04/11/2026)

Un joueur contrôle **plusieurs personnages à la fois** (comme un groupe joué seul). Solo d'abord,
pour tester la mécanique ; en ligne à terme.

- **4 héros au plus**, de toutes les races et de tous les camps. « Nouveau héros » (bande droite, sous
  le résumé) ouvre la création ; le héros arrive sur la case du héros contrôlé.
- **Un seul héros contrôlé** à la fois ; les autres sont **invisibles** et partagent toujours sa carte
  et sa case (pas de suivi à l'écran). Un clic sur un nom de la liste « Héros » change de héros hors
  combat : il apparaît là où était le précédent.
- **Tout est propre à chaque héros** (classe, réputation, sac, brumes, coffre, quêtes, métiers), pour
  pouvoir le jouer seul. Une quête proposée peut être acceptée **« Pour l'équipe »** : aussi pour
  les héros qui peuvent la prendre.
- **Combat** : toute l'équipe entre en combat avec le héros contrôlé ; « Prêt » vaut pour tous, un clic
  sur un héros pendant le placement le choisit pour le placer. Le joueur joue **chaque héros à son
  tour** (toujours lui, jamais l'IA) : la barre passe d'elle-même au héros dont c'est le tour.
- **Gains comme en groupe** (§ 16.5, M2) : brumes partagées, butin tiré pour chacun selon sa
  prospection, réputation au facteur de difficulté du groupe ; les monstres ne sont pas renforcés.
- **Objectifs de quête** : un combat (vaincre) ou un dialogue (parler) compte pour tous les héros qui
  ont l'objectif ; une récolte ou un butin reste à chacun (« apporter » : les objets de son propre sac).
- **Donner** (06/11/2026) : à côté de chaque autre héros, ouvre la fenêtre d'échange tout de suite (pas de
  proposition à accepter) ; une seule validation suffit, le joueur jouant les deux héros.
- **Receveur du butin** (06/11/2026) : « Butin : partagé » ou un héros, qui reçoit alors tout le butin
  et toutes les brumes des combats de l'équipe (la réputation reste à chacun) ; commande `receveur_heros`.
- Sauvegarde : l'équipe entière, dans l'ordre, avec le héros contrôlé et le receveur (`heros`,
  `heros_controle`, `heros_receveur`).
- Code : `PlayerState.heroes` / `hidden`, `World.add_hero`, commande `changer_heros`, événement
  `heros_change` (protocole v13), `MapInstance.add_player(..., listed)`, `MapView.control_hero`.
- **Plus tard, en ligne** : un client par compte qui commande plusieurs personnages (serveur : un pair
  pour plusieurs personnages, personnages multiples par compte dans Supabase, temps de tour de chacun).

---

## 5. Système des Voies

**Décision de l'auteur (29/10/2026, alpha 2) : une seule classe active à la fois**, changée
librement hors combat ; chaque classe a sa réputation et ses maîtrises, conservées quand elle est
inactive ; une nouvelle classe s'ouvre à un palier de réputation et repart de zéro, seules les
caractéristiques suivent (§ 4.5). On n'apprend toujours pas les sorts d'une autre classe dans la
classe active (§ 5.2 reste écartée).

*Décision précédente, remplacée (25/10/2026) : un personnage = une seule classe.* On reste sur du classique :
un personnage n'apprend que les sorts de sa Voie, jamais ceux des autres classes (pour le moment).
La profondeur vient des rangs des sorts de sa Voie, de sa Voie Miroir (§ 5.3), des caractéristiques
et de l'équipement.

### 5.1 Règles

1. Chaque sort appartient à une **Voie** et a un **rang** :
   - **Rang I — Fondamentaux** : connus dès qu'on commence la Voie.
   - **Rang II — Avancés** : plus puissants, débloqués par la réputation de classe (paliers
     Compagnon et Vétéran, § 4.5).
   - **Rang III — Maîtrise** : débloqués par une quête de Voie (palier Maître).
   Le **rang** d'un sort (I à III) dit quand on l'obtient ; ses **rangs de maîtrise** (0 à 5, § 4.5)
   disent combien de points de maîtrise on y a placés.
2. Une seule Voie active à la fois, changée hors combat (§ 4.5) ; la Voie Miroir (§ 5.3) change
   l'élément de ses sorts.
3. **Barre de sorts limitée** (par ex. 12 emplacements actifs) : on choisit ce qu'on emporte au combat,
   le nombre de sorts connus n'est pas limité. Chaque classe garde sa propre barre.

### 5.2 Option écartée : apprendre les sorts des autres classes

L'objectif long terme initial (tout personnage apprend les Fondamentaux de toutes les Voies, seule
la Voie de spécialisation donne les rangs II et III) est **écarté pour l'instant**. Gardé comme piste :

- **Pour** : beaucoup de builds et de liberté (rétention des joueurs expérimentés), moins de reroll,
  un objectif de progression horizontale (quêtes, maîtres de Voie, coût en brumes), un solo plus
  confortable (un peu de soin ou de mobilité pour tous).
- **Contre** : les classes perdent leur identité ; le jeu en groupe compte moins si chacun fait tout ;
  équilibrage bien plus dur (combos imprévus, méta « meilleurs sorts » où tout le monde a la même
  barre) ; combat moins lisible (on ne devine plus ce qu'un adversaire peut faire) ; plus de sorts à
  produire et un grimoire plus lourd.
- **Compromis possibles si on y revient** : 1 ou 2 emplacements seulement pour les sorts d'autres
  classes ; puissance réduite hors de sa classe (pas de montée de rang) ; seulement des sorts
  utilitaires de base, les sorts emblématiques restant à leur classe ; ou seulement dans les combats
  d'essai (§ 7.5), pour tester. Garde-fous alors prévus : Fondamentaux modestes, états incompatibles
  plutôt qu'interdictions, passif de Maîtrise de Voie, détection des combos par
  `game/tools/simulation.gd`.

### 5.3 Voies Miroir (long terme)

À terme, chaque Voie aura une **spécialisation opposée** qui retourne son élément, comme son reflet
dans un miroir : la **Voie Miroir**. Exemples :

- une classe sacrée (Paladin, Théologue) devient impie, et le Démoniste devient sacré ;
- une classe de Givre joue avec la Flamme, et inversement ;
- une classe d'Acier passe à la Tempête, et inversement.

La Voie Miroir garde le rôle de la classe (un Théologue Miroir soigne toujours) mais change
l'élément de ses sorts, et donc les caractéristiques et l'équipement à privilégier. Elle se débloque
par une quête de Voie, comme le rang III.

### 5.4 Implication court terme

Les sorts restent **propres à leur classe** (pas d'apprentissage croisé, § 5.2) ; **le modèle de données prévoit déjà
`voie` et `rang` sur chaque sort** pour les rangs (alpha 2) et, si on y revient un jour, l'option
écartée.

---

## 6. Exploration et monde

- Le monde est découpé en **cartes** (un écran chacune), reliées par leurs bords et par des portes ou
  escaliers. Chaque carte extérieure a des coordonnées sur la carte du monde, tirées de son id
  (`<zone>_<x>_<y>`) ; les intérieurs n'en ont pas. Les cases praticables du bord qui mènent à la
  carte voisine portent un **halo blanc léger** ; la flèche jaune de chaque sortie se place en face
  de l'une d'elles (jamais devant une case bloquée).
- Le monde **continue de tourner sans le focus** (fenêtre en arrière-plan, onglet caché) : le temps
  réel écoulé est rattrapé au retour (10 min au plus) ; seul le menu pause arrête le temps.
- **Déplacement au clic** sur une grille isométrique ; recherche de chemin (A*).
- Sur une carte : PNJ, groupes de monstres visibles qui errent, ressources récoltables, éléments
  interactifs (portes, coffres, panneaux).
- **Tailles des groupes** (demande de l'auteur du 25/11/2026) : hors donjons, chaque carte à monstres a un
  **petit groupe (1 à 2 monstres)**, un **moyen (3 à 4)** et un **grand (5 à 6)** ; 6 au plus
  (`GameMap.MAX_GROUP_SIZE`). Les mini-boss, les groupes rares (Onyx, Cristal) et les variantes d'après le
  boss ne comptent pas et ne changent pas ; les autres règles d'apparition non plus. Fait le 25/11/2026 :
  le plus grand groupe d'une carte devient le grand, le suivant le moyen (tirés parmi leurs propres monstres),
  et les groupes manquants sont tirés parmi les espèces de la carte (`docs/design/groupes/tailles.py`).
- **Pierres de Passage** (les zaaps du jeu) : une sur la première carte de chaque zone de départ
  (Brumerive, Crasse-Roc, Sylvebrume) ; c'est pour l'instant le seul lien entre les zones.
  - *Fait :* une pierre se **découvre** en la touchant (clic dessus, à pied ; arriver par un voyage
    ne compte pas). On ne voyage que vers une pierre découverte, et le voyage se **paie** en brumes,
    au prix de la pierre d'arrivée (10 brumes vers une zone de départ). La pierre de la zone de départ
    du camp de la race est connue dès la création ; la carte d'élite de test (Trône de Cendre) est gratuite
    et connue de tous (`toujours_connue`). La fenêtre de voyage montre le prix de chaque
    destination et grise les pierres pas encore découvertes.
  - **Phase de test** (en place) : tant que les zones ne sont pas reliées à pied, **toutes les
    pierres sont connues dès le début** (`World.ALL_PASSAGES_KNOWN`) ; le voyage reste payant.
    Toucher une pierre en fait toujours le point de résurrection. On repassera à la découverte quand
    les zones seront reliées (par Hautepierre).
  - **Mode admin** (tests, codé le 11/11/2026 sur `dev`, protocole v18) : dans les options en partie, bouton
    « Mode admin » (ou touche F2) et mot de passe (`World.ADMIN_PASSWORD`, 1234 pendant les tests) ; on se donne n'importe quel
    objet, des brumes, de la réputation et des points de maîtrise de métier et de classe (commande `admin`), et un
    double-clic sur une carte de la minicarte y téléporte. Valable pour la session, jamais sauvegardé ; à retirer
    (ou réserver aux comptes d'équipe) avant la sortie.
  - *À venir :* des pierres dans les autres zones (Hautepierre…), des prix qui grandissent avec la
    distance.
- **Carte du monde** et **minicarte** consultables. *Fait :* le personnage retient les cartes où il
  est allé (`cartes_visitees` dans la sauvegarde). La carte du monde (touche M), comme dans
  Dofus, **montre tout le monde dès le début** (décision de l'auteur), **sur un seul panneau**
  (27/10/2026, en prévision des zones reliées) : toutes les zones ensemble, chacune à sa place
  dans le monde (`WorldMapLayout.ZONE_ORIGINS` : Hautepierre au milieu, Brumerive à l'ouest,
  Sylvebrume au nord, Crasse-Roc à l'est, collées par leurs portes ; une zone sans place est posée
  dessous), sans cadre entre elles : au survol d'une carte, les cartes de sa zone sont entourées
  d'un liseré doré ; son nom en grand quand on dézoome ; les coordonnées d'une carte
  viennent de son id (`<zone>_<x>_<y>`, x vers l'est, y vers le sud), décalées de l'origine de sa
  zone. Chaque carte garde **toujours la forme d'une carte** (`MAP_RATIO`, 1,6), quitte à faire
  défiler : **molette** pour zoomer (6 niveaux, `Options.world_map_zoom`, le point sous la souris
  reste en place), **glisser** pour se déplacer, un bouton par zone pour y aller ; en haut, la zone
  survolée et ses cartes visitées. Les Pierres de Passage y figurent ; les
  intérieurs, sans coordonnées, n'y sont pas. (`WorldMapLayout` sait encore cacher les cartes non
  visitées, en « ? » pour leurs voisines, si l'on en veut un jour.) La minicarte, comme dans Dofus
  Rétro, est la carte du monde en réduit : une fenêtre fixe de 5 × 3 cartes centrée sur la carte
  actuelle (cadre doré, point bleu), avec les cartes, les chemins et les Pierres de Passage ; une
  carte tient sur un écran, inutile de la redessiner en petit. Survol : le nom de la carte ; un clic ouvre la carte du monde. Elle
  est dans la barre du bas, jamais sur la zone de jeu (§ 14).
  *Refaite façon Dofus Rétro le 27/10/2026* (demande de l'auteur) : chaque carte y est une
  **vignette** de son plan (`MapThumbnail` : sol, chemins, eau, arbres, bâtiments vus d'en haut),
  en cases jointives plus larges que hautes ; **molette** de 3 × 3 à 9 × 9 cartes
  (`Options.minimap_radius`), **glisser** pour se déplacer (un clic recentre, puis ouvre la carte
  du monde ; elle montre le même monde d'un seul tenant, les zones voisines au bord) ; **icônes** (`MapIcons` : Pierres de Passage, ateliers A, marchands M, coffres C,
  repaires de mini-boss B, quêtes à prendre ou à rendre !), masquables dans la légende de la carte
  du monde (`Options.hidden_icons`), qui montre aussi les vignettes ; **drapeaux** : clic droit sur
  une carte de la minicarte ou de la carte du monde (le même le retire), Maj + clic droit le montre
  au groupe ; sous la minicarte, une flèche vers le repère et sa distance en cartes.
- **Point de résurrection** : la dernière Pierre de Passage touchée (au départ, celle de la zone de
  départ). *Fait :* après une défaite, on se réveille à côté d'elle avec 1 PV, même si elle est sur
  une autre carte que le combat ; la fenêtre de voyage la rappelle. *À venir :* les temples.
- **Maison du joueur** : chaque personnage a la sienne (une porte du village mène à une carte
  personnelle, instanciée par joueur en multijoueur). Elle contient un **coffre** (stockage, 100
  places) et un **lit** (tous les PV d'un coup). Prototype : à Brumerive.
- **Points de vie** : ils se gardent d'un combat à l'autre et remontent lentement hors combat
  (1 PV toutes les 2 s, **trois fois plus vite assis** : bouton « S'asseoir » ou touche A, on se
  relève en marchant ou en entrant en combat) ; après une défaite, on se relève avec 1 PV.
- **Course** : un trajet de plus de 3 cases se fait en courant (vitesse × 1,4), en exploration
  comme en combat, pour le joueur comme pour les monstres.
- **Monstres du prototype** : deux par zone de départ — loup des collines et frondeur gobelin
  (Brumerive, désormais complétée par son lot de production : voir § 3.5), rat des galeries et grouilleur, mille-pattes vert qui crache de l'acide (Crasse-Roc),
  cerf enchanté et arbre vivant (Sylvebrume). Le Souverain Cendré attend sur une carte d'élite de
  test, le Trône de Cendre, accessible par la Pierre de Passage : c'est le monstre le plus puissant
  du jeu (900 PV, 12 PA).
- **Monstres** : un groupe vaincu réapparaît à sa place au bout de 2 à 3 minutes (réglable par groupe).
- **Cycle jour/nuit** : optionnel, long terme (certains monstres ou ressources seulement la nuit).

### 6.1 Événements de zone (demande de l'auteur, 09/11/2026)

Conception de l'auteur du 09/11/2026, rien n'est codé ; tout est validé par l'auteur le même jour.

- **Principe** : chaque **semaine**, une zone (par exemple les *environs de Hautepierre*) propose un
  **événement de zone**, qui dure la semaine. Tous les joueurs peuvent **choisir d'y participer**
  (rien n'est imposé, la zone reste jouable normalement) pour gagner de la **réputation de zone**
  (§ 6.2).
- **Tirage et roulement** : le type est tiré au hasard, avec un **roulement** pour ne pas enchaîner
  les mêmes événements : les quatre types passent dans une zone avant qu'un d'eux
  revienne, et jamais deux fois le même d'affilée. L'événement en cours est signalé par une icône sur
  la minicarte et la carte du monde (`MapIcons`) et annoncé dans le chat ; un lien cliquable pose un
  repère, comme les liens de quête.
- **Participation** : un bouton « Participer » dans l'annonce (ou auprès du PNJ de l'événement)
  inscrit le joueur ; seuls les inscrits comptent pour l'événement. En groupe, chaque membre
  inscrit compte pour lui-même.
- **Plafond** (validé) : **1 000** de réputation de zone au plus par événement et par joueur,
  **+50 %** si l'objectif collectif est atteint.
- **Pas de brumes** (décision de l'auteur) : les événements ne créent pas de brumes, en dehors de
  celles que donnent normalement les combats.
- **Monde extérieur seulement** (décision de l'auteur) : les événements ont lieu sur les cartes
  normales de la zone, jamais dans les donjons (§ 12), les instances de métier (§ 10.3) ni les zones
  de chasse instanciées (§ 6.3).
- **Solo et multijoueur** (décision de l'auteur) : en ligne, l'objectif collectif se règle sur le
  nombre d'inscrits ; en solo, il est à l'échelle d'un joueur.

**Les quatre types :**

1. **Invasion** (validée) : le nombre de **groupes de monstres** d'une ou plusieurs **familles de
   la zone** augmente : **+50 %** de groupes des familles choisies, qui réapparaissent **2 fois plus
   vite**. Les joueurs doivent **vaincre le plus de groupes possible** pour arrêter l'invasion : une
   **jauge d'invasion** (nombre de groupes à vaincre) ; jauge vidée, l'invasion s'arrête avant la
   fin de la semaine et le bonus de réussite s'applique ; sinon, les groupes en trop disparaissent à
   la fin, sans pénalité. Chaque joueur gagne de la réputation selon son **taux de participation**
   (sa part des groupes vaincus). Butin normal (§ 8.2). Parodie : les gobelins envahisseurs sont en
   « mouvement social », pancartes à la main.
2. **Raid** : les **PNJ de la zone** demandent de l'aide pour aller combattre et rapporter des
   **ressources de diverses familles de monstres**. Un PNJ (tableau de commandes) affiche **5
   ressources** de familles différentes de la zone à livrer ; chaque livraison rapporte de la
   réputation de zone et fait avancer l'**objectif collectif**. Les ressources livrées sont
   consommées (puits de ressources) ; rien d'autre que la réputation.
3. **Fête** (validée) : un **village ou une ville** de la zone organise une fête ; chaque joueur
   vient y prendre **un bonus par jour** auprès d'un PNJ festif, au choix parmi trois (par exemple
   +10 % de prospection, +10 % de quantité récoltée, +20 % de régénération hors combat), valable dans
   la zone pour la journée ; prendre son bonus rapporte **100** de réputation de zone. Lien avec le
   **Trésor des villes** (§ 13.6) : une fête peut être un des bonus qu'il débloque. Parodie : banquet
   du syndicat gobelin, bal elfe où l'on juge les tenues, foire humaine qui célèbre « le héros du
   village » (n'importe quel joueur qui passe).
4. **Récolte et artisanat** : les **récoltes sont boostées** sur les cartes de la zone et les
   **artisans ont aussi des bonus**, plus faibles puisque l'événement dure la semaine :
   **+10 %** de quantité récoltée, temps de récolte **−10 %**, **+10 %** de
   réputation de métier pour la récolte et la fabrication dans la zone (ateliers et enclumes de la
   zone) ; chaque récolte ou fabrication rapporte de la réputation de zone. Pas dans les instances de
   métier (§ 10.3), qui ont leurs propres bonus.

### 6.2 Réputation de zone (demande de l'auteur, 09/11/2026)

- **Une réputation par zone** (Brumerive, Crasse-Roc, Sylvebrume, environs de Hautepierre…), propre
  au personnage, cumulée, qui ne baisse jamais (comme la réputation d'une activité, § 4.5), mais
  **sans points de maîtrise** : elle n'est pas une activité.
- **Gains** : **les événements de zone seulement** (§ 6.1 ; décision de l'auteur : les quêtes sont
  appelées à disparaître si possible).
- **Récompenses** (validées) : des **récompenses de palier** (une fois, en atteignant le palier) et
  des **bonus permanents** de **farm**, de **récolte** et d'**artisanat**, valables **dans la zone
  seulement** (même règle que les bonus du Trésor, § 13.6). Ils s'ajoutent aux compétences de métier
  et aux bonus d'événement. **Pas de plan de forge** en récompense (décision de l'auteur).

| Palier | Réputation | Récompense de palier | Bonus permanent dans la zone |
|---|---|---|---|
| Inconnu | 0 | — | — |
| Connu | 2 000 | titre de zone, Pierres de Passage de la zone −25 % | +3 % de prospection |
| Apprécié | 8 000 | décor de maison aux couleurs de la zone | +5 % de prospection, +5 % de quantité récoltée |
| Honoré | 20 000 | apparence (cape ou monture aux couleurs de la zone) | +5 % de réputation de métier en récolte et fabrication dans la zone |
| Héros local | 50 000 | titre « Héros de … », nom gravé sur la statue de la ville | +10 % de prospection et de quantité récoltée |

La **statue** : un monument dans la ville principale de la zone, où sont gravés les
noms des joueurs devenus « Héros local » (prestige seulement). Noms des paliers à décliner par camp
(« Camarade d'honneur » chez les gobelins). Parodie : les humains donnent le titre de « Héros
local » à tout le monde, les elfes ne le donnent qu'après trois siècles de délibération.

### 6.3 Zones de chasse instanciées (demande de l'auteur, 09/11/2026)

- **Principe** : **toutes les zones** peuvent être chassées dans une **instance**. Une zone de
  chasse, c'est **plusieurs cartes remplies de groupes de monstres** de la zone et **une carte avec
  un boss de zone**. Les groupes vaincus **ne réapparaissent pas** : une fois tout vaincu, la zone
  est finie et l'instance peut être fermée. Le prix vaut pour **une session** (une ouverture).
- **Ouverture** : auprès d'un **PNJ chasseur** dans chaque ville ou village, ou au **hall de
  guilde**.
- **Instance de guilde** : **2 000 brumes de guilde** (§ 13.7), toutes zones confondues ; **tous les
  membres** de la guilde peuvent la rejoindre, **personne d'autre**. Aucun lien avec la réputation
  de zone de la guilde.
  Le butin des membres alimente les **compteurs de ressources de guilde** (§ 13.7).
- **Instance de joueurs** : pour un joueur seul ou son groupe, **500 brumes par participant**,
  toutes zones confondues (un groupe de 4 paie 2 000 brumes en tout), comme la clé que chaque joueur
  paie en donjon (§ 12.2).
- **Récompenses** : **seulement la maîtrise de classe et le butin des monstres** (décision de
  l'auteur) : pas de réputation de zone, pas d'événement de zone ; les brumes des combats restent
  celles d'un combat normal.
- **Tous les joueurs ensemble** : les actes I et II (séparation des mondes, § 13.2) sont appelés à
  disparaître (décision de l'auteur), donc pas de restriction d'accès par l'avancement.
- **Codé le 02/12/2026 (instance de joueurs)** : **une zone de chasse par famille de monstres** (monstre de base et
  son élite, 47 zones), demande de l'auteur : **4 terrains de 3 groupes** de 2 à 5 monstres de la famille, en file vers
  la droite, puis **le repaire** où l'élite de la famille tient lieu de boss (avec 3 monstres de la famille ; les
  familles n'ont pas toutes un boss). Instance d'un donjon (§ 12, champ `donjon` : le 1er terrain, où l'on se réveille).
  Un **chasseur** par zone, près de son départ (Brumerive, Crasse-Roc, Sylvebrume, Hautepierre, Courses d'Ampas),
  propose les familles de sa zone (champ `chasses` des PNJ, `World.HUNT_PRICE`, protocole v32) ; rabatteur au 1er
  terrain et porteur de trophées au repaire vidé pour rentrer. Instance de guilde : attend les guildes (§ 13.7).

---

## 7. Combat tactique

### 7.1 Déroulement

1. **Engagement :** le joueur clique sur un groupe de monstres visible (ou se fait agresser par un
   groupe agressif).
2. **Placement :** la carte devient la grille de combat. Chaque camp dispose de cases de départ ; le
   joueur choisit la sienne (temps limité en multi). **Cases de placement prédéfinies par carte**,
   comme dans Dofus : chaque carte décrit dans ses données ses cases de départ pour chaque camp
   (joueurs d'un côté, monstres de l'autre), choisies par le level design (obstacles, lignes de vue,
   distance). Où que le groupe soit engagé sur la carte, le combat démarre sur ces cases. *Fait :*
   calque `placement` de chaque carte (`j` joueurs, `m` monstres, obligatoire dès qu'elle a des
   groupes) ; à chaque combat, le côté de chaque camp est tiré au sort (une fois sur deux, les
   joueurs partent des cases `m` et les monstres des cases `j`) ; les monstres sont répartis au
   hasard sur les cases de leur côté, le joueur commence sur la première case du sien et choisit
   parmi les autres. Après le combat, il reprend l'exploration là où
   il a engagé. `game/tools/placement.py` propose un calque (joueurs à gauche, monstres à droite,
   cases non voisines), à retoucher à la main si le décor s'y prête mal.
3. **Tours :** ordre fixé par l'**Initiative**, les camps alternant comme dans Dofus (le camp du plus rapide
   commence, le surplus d'un camp joue à la fin ; 04/11/2026), visible dans une frise (timeline). À son tour, chaque
   combattant dépense ses **PA** (sorts, armes) et ses **PM** (déplacement case par case), dans
   n'importe quel ordre.
4. **Fin :** victoire quand tous les ennemis sont vaincus ; défaite si tous les alliés le sont, ou en
   cas d'abandon.
5. **Récompenses :** écran de fin avec réputation, monnaie et butin pour chaque participant, en tableau façon Dofus Rétro : bandeaux « Gagnants » et « Perdants », une ligne par combattant (nom, palier de réputation, en doré s'il vient d'être atteint, ou niveau pour un monstre ; jauge de réputation dans le palier ; réputation gagnée, avec les caractéristiques gagnées en infobulle ; brumes ; butin ; les combattants tombés grisés), durée du combat en tours et facteur de difficulté (« difficulté × 0,5 »). Une seconde après le dernier coup (victoire ou défaite, `MapView.COMBAT_END_DELAY`), le temps de voir la dernière perte de vie, et plus tard l'animation de mort, le combat se termine (retour en exploration, réveil compris) ; le récap s'affiche ensuite sans rien bloquer : le joueur peut se déplacer dessous, « Fermer », Échap ou le combat suivant le referment.

### 7.2 Règles

- **Portée** min/max par sort, éventuellement modifiable par les bonus de portée.
- **Ligne de vue** bloquée par les obstacles et (selon les sorts) par les combattants.
- **Zones d'effet :** case, cercle, croix, ligne, cône.
- **Relances :** nombre d'utilisations par tour et par cible, délai de récupération en tours.
- **Coups critiques :** chaque sort a sa chance (5 % par défaut, `critique` dans ses données), plus le
  bonus « % Critique » du lanceur (équipement, états). Un coup critique multiplie par 1,5 la valeur
  tirée des dégâts, soins, boucliers et poisons du sort ; « Coup critique ! » s'affiche.
- **Éléments :** Acier, Flamme, Givre, Tempête, et les deux éléments composés Sacré (Acier + Flamme)
  et Impie (Tempête + Givre), voir § 4.4. Chaque combattant a des résistances en %.
- **Effets :** dégâts, soin, bouclier, bonus/malus (PA, PM, portée, résistances…), poussée/attirance,
  téléportation, invocation, pièges et glyphes, états (*Enraciné*, *Invisible*, *Porté*…).
  Faits pour l'alpha (§ 7.4) : bonus/malus temporaires, poisons, poussée, attirance, glyphes et
  pièges ; à venir : invocations et états spéciaux.
- **Tacle / fuite** (quitter une case adjacente à un ennemi coûte des PM selon l'Agilité ; **codé le
  10/11/2026 sur `dev`**, réglage `Combat.TACKLE` pour tester son intérêt) : chaque case quittée au contact
  d'ennemis ne garde que (fuite + 2) / (2 × (tacle des ennemis au contact + 2)) des PM (arrondi, au plus
  tous), comme Dofus ; tacle et fuite valent 1 par 10 d'Agilité plus la statistique d'équipement. Un
  combattant **inblocable** (4 h du Chronomancien) n'est pas taclé et ne tacle pas. La zone de
  déplacement montrée au survol compte le tacle de la case de départ. Valeurs provisoires.
- **Esquive des retraits de PA / PM** (codée le 10/11/2026 sur `dev`) : chaque point retiré par un
  adversaire (effet `retrait_pm`, malus de PA ou de PM) est esquivé à (Retrait de la cible − Retrait du
  lanceur) % de chances, de 0 à 90 % (statistiques Retrait PA et Retrait PM, § 10.4 : une ligne qui
  inflige et protège à la fois). Sans ces statistiques, tout retrait passe, comme avant. Valeurs provisoires.
- **Temps par tour :** illimité en solo (option), 30 s en multi.
- **Mort :** le personnage vaincu retourne à son point de résurrection avec 1 PV ; pas de perte
  d'objets (à rediscuter pour d'éventuelles zones dangereuses à terme).

### 7.3 IA des monstres

Comportements configurables par donnée (`ia`), et non codés par monstre :

- `basique` (fait) : se rapproche par le plus court chemin et frappe.
- `distance` (fait) : tire depuis la case la plus éloignée des ennemis, puis recule avec les PM qui
  restent (frondeurs).
- `soutien` (fait) : se déplace comme `distance` ; ses soins, boucliers et glyphes passent avant
  quand ils valent plus que ses attaques.
- `summoner` : invoque puis se protège (à venir).
- **Boss à phases** (moteur fait, contenu à venir) : pas un comportement d'IA à part, mais des
  `phases` dans les données du monstre (seuils de PV, voir § 8.1) ; le boss garde son `ia` et
  gagne de nouveaux sorts à chaque phase.

L'IA note chaque sort possible sur chaque cible utile (fait) : dégâts attendus (achever compte
double), soins utiles (PV manquants seulement), boucliers, bonus et malus (un PA ou un PM vaut
5 PV), poisons, poussées, glyphes (ce qu'elles feraient à ceux qui sont dedans), pièges (posés près
d'un ennemi) ; ce qui touche son propre camp compte en négatif. Elle lance le meilleur sort tant qu'il
vaut quelque chose ; pas de recherche profonde.

### 7.4 Effets durables, glyphes et pièges

- **Bonus et malus** (`bonus`, `malus`) : changent une caractéristique (Force, Intelligence, Perception,
  Agilité, PA, PM, portée, Dommages, % Critique, résistance à un élément) pendant `duree` tours de la
  cible ; un état perd un tour à la fin de chaque tour de celui qui le porte. Un bonus ou malus de PA
  ou de PM compte tout de suite (PM retirés pendant son tour : il marche moins loin).
- **Poison** : dégâts d'un élément au début de chaque tour de la cible, pendant `duree` tours ;
  comme tous les effets chiffrés, ils montent avec la caractéristique de l'élément du lanceur et
  baissent avec la résistance de la cible (pas de Dommages ajoutés).
- **Poussée / attirance** : la cible glisse en ligne droite, en s'éloignant du lanceur (ou du centre
  d'un piège) ou vers lui. Un obstacle, le bord ou un combattant l'arrête ; une poussée arrêtée inflige
  4 dégâts de choc par case manquée.
- **Glyphe** : les cases de la zone du sort gardent des effets pendant `duree` tours du lanceur ; ils
  s'appliquent à chaque combattant qui **commence son tour** dessus (selon leurs `cibles`). Exemple :
  le *Cercle de sève* de l'Arbre millénaire (cercle de 2 autour de lui, 2 tours) le soigne, lui et
  ses alliés, et retire 2 PM aux ennemis qui y commencent leur tour.
- **Piège** : posé sur une case libre, **invisible pour l'équipe adverse** (le joueur voit seulement
  le nom du sort). Le premier ennemi qui entre sur la case (en marchant, poussé, attiré ou téléporté)
  s'y arrête et le déclenche : ses effets touchent la zone du piège, puis il disparaît. Exemple : la
  *Chausse-trape* du Frondeur vétéran (8 à 12 dégâts d'Acier et −2 PM pour le tour).
- Un combattant vaincu emporte ses glyphes et ses pièges.

### 7.5 Combats d'essai (idée de l'auteur, inspirée du Kanojedo de Dofus)

Conception seulement, rien n'est codé. But : laisser le joueur **essayer un personnage qu'il n'a
pas encore** (un niveau, des caractéristiques, des sorts et un équipement de son choix) dans des
combats fictifs, pour voir ses dégâts futurs et préparer sa progression, sans rien risquer ni rien
gagner. C'est aussi un outil d'équilibrage pour les testeurs de l'alpha 2 (progression).

- **Lieu** : la *Salle des Songes héroïques*, une par capitale (et à Hautepierre), tenue par
  **Maître Esbroufe**, un illusionniste humain qui vend du rêve (« Ici, tout le monde est niveau
  100. Dehors, je ne garantis rien. »). Gratuit ; le joueur garde son personnage réel, intact, à la
  sortie.
- **Choix du personnage fictif** (une fenêtre avant le combat, façon fiche C ; à l'alpha 2, réputation,
  maîtrises et caractéristiques choisies remplacent le niveau, § 4.5) :
  - **niveau** de 1 au niveau max du jeu (30 pendant l'alpha, 100 à terme), pas seulement le sien ;
  - **caractéristiques** : les points qu'aurait un personnage de ce niveau, répartis librement
    (rendement décroissant compris, § 4.5), ou « comme mon personnage » mis à l'échelle ;
  - **sorts** : tous ceux de sa Voie disponibles à ce niveau, avec les rangs qu'il choisit (points
    de sort de ce niveau) ;
  - **équipement** : n'importe quel objet de niveau inférieur ou égal au niveau choisi, **même
    jamais obtenu** (liste issue du catalogue, filtres par emplacement, élément et panoplie), bonus
    de panoplie compris ; les objets légendaires et personnalisés (§ 10.4) seulement s'il les
    possède ;
  - **préréglages** : quelques profils enregistrés (« Arcaniste Givre 30 », « Guerrier tank »…) à
    recharger, et un bouton « Partir de mon personnage ».
- **Adversaires** :
  - **mannequins d'entraînement** (épouvantails syndiqués en grève, qui « encaissent par contrat »)
    : PV illimités, ne jouent pas ou jouent un tour basique, résistances réglables par élément ;
  - **monstres déjà rencontrés** (bestiaire, § 14.4) au niveau choisi dans leur famille, en groupe
    de 1 à 3 ; les mini-boss vaincus avec leurs phases. Pas de monstre jamais vu, pour ne rien
    gâcher de la découverte.
  - Une carte d'essai simple (dojo) et, plus tard, le choix d'une carte déjà visitée pour tester
    lignes de vue et placement.
- **Règles** : les règles de combat normales (§ 7.1 à 7.4), avec en options : PA et PM illimités,
  relances sans délai, critiques forcés ou désactivés (pour lire les fourchettes). **Aucune
  conséquence** : ni XP, ni brumes, ni butin, ni avancement de quête, de métier ou de succès ;
  aucune usure, aucun consommable dépensé ; la défaite ne renvoie pas au point de résurrection.
- **Résultats** : à la fin (ou à tout moment), un tableau par sort : dégâts min / moyen / max,
  avec et sans critique, dégâts par PA, dégâts totaux et par tour, soins et boucliers ; comparaison
  avec un autre préréglage (le même combat rejoué avec deux équipements). L'historique de combat
  (touche H) reste le détail ligne à ligne.
- **Multijoueur (à terme)** : instance privée ; un groupe peut y entrer ensemble, chacun avec son
  personnage fictif, pour tester des combinaisons ; duels fictifs entre amis possibles, sans
  classement (le PvP reste une idée en attente).
- **Technique** : le noyau construit un `Fighter` à partir d'un profil fictif (niveau,
  caractéristiques, sorts, équipement) sans toucher au `Character` réel ; le `Combat` est le même,
  avec un drapeau `fictif` qui coupe les récompenses et les conséquences. Le même profil peut
  servir à `tools/simulation.gd` pour équilibrer avec des personnages de tous niveaux.
- **Garde-fous** : le dojo ne révèle pas le contenu caché (monstres non rencontrés, objets
  légendaires) ; en multijoueur, le profil fictif n'existe que dans l'instance et ne peut rien
  échanger ni vendre.
- **Quand** : après l'alpha test 1 ; utile dès l'alpha test 2 (sorts par rang, progression 1 → 30).

### 7.6 Défis (idée de l'auteur, inspirée des idoles de Dofus)

Conception seulement, rien n'est codé. But : laisser le joueur rendre ses combats **plus durs**
quand il le veut, contre plus de récompenses. **Règle de l'auteur : on ne restreint jamais le
joueur** (pas de malus sur lui, pas de contrainte du type « ne pas bouger » ou « un seul sort par
tour ») : la difficulté vient uniquement des **monstres renforcés**.

- **Forme** : des **Fétiches** (nom provisoire ; parodie : des porte-bonheur de gobelins vendus
  comme « certifiés maudits »), objets qu'on active hors combat dans une fenêtre dédiée, pas dans
  l'équipement. Jusqu'à 4 actifs à la fois (2 pendant l'alpha). Ils valent pour tous les combats
  tant qu'ils sont actifs ; en groupe, ceux de tous les membres s'additionnent (comme les idoles).
- **Effets (sur les monstres seulement)**, chacun avec un **score** de difficulté :
  - statistiques : +X % de PV, +X % de dégâts, +X % de résistance à un élément ou à tous, +1 PA ou
    +1 PM, + % Critique, + Initiative (ils jouent avant) ;
  - comportements : bouclier au début du combat, soin d'un allié quand un monstre tombe, renvoi
    d'une part des dégâts, glyphe ou piège posé au premier tour, poison sur leurs coups,
    poussée sur leurs coups de mêlée ;
  - groupe : un monstre de plus dans le groupe (dans la limite de taille), élite qui remplace un
    monstre de la famille, phase de plus pour les mini-boss (jamais de soin au changement de phase,
    règle du § 8.1).
  - Interdit : tout ce qui retire au joueur des PA, des PM, de la portée, des sorts ou des cases ;
    tout ce qui le punit d'une action (« perdre des PV si on frappe à distance »). Un monstre qui
    lance déjà des malus avec ses sorts garde ses sorts ; le Fétiche n'en ajoute pas sur le joueur.
- **Récompenses** : le score total des Fétiches actifs donne un bonus d'XP et de **prospection**
  (butin) en %, plafonné (ex. +100 % chacun au plus) et réduit si le groupe est bien plus haut que
  les monstres (pas de défi gratuit en tapant des monstres faciles : comme les idoles, le bonus
  dépend de l'écart de niveau). Pas d'objet exclusif réservé aux défis au début, pour ne pas les
  rendre obligatoires ; plus tard, des titres ou des cosmétiques.
- **Obtention** : quelques Fétiches de base vendus en ville, les plus forts en butin de mini-boss,
  de donjon ou fabriqués par un métier (joaillier, § 10.3) ; chaque Fétiche a un niveau minimum.
- **Lisibilité** : en combat, une icône sur chaque monstre renforcé, avec la liste des Fétiches
  actifs à son survol (comme les états) ; l'écran de fin de combat montre le bonus gagné ; le
  combat d'essai (§ 7.5) permet de les essayer sans risque.
- **IA et équilibrage** : les effets passent par les mécanismes existants (bonus, glyphes,
  pièges, phases), donc l'IA les utilise sans code dédié ; `tools/simulation.gd` pourra mesurer
  la difficulté de chaque Fétiche pour fixer son score.
- **Quand** : après l'alpha test 1 (l'équilibrage de base d'abord) ; peut servir à l'alpha test 2
  pour les joueurs qui trouvent le jeu trop facile.

### 7.7 Piste : le mana à la place des PA (réflexion de l'auteur du 06/12/2026, **non validée, rien de codé**)

**Idée** : remplacer les points d'action par une énergie plus fine, le **mana** (nom provisoire, « autre type
d'énergie » possible). Conversion de base : **1 PA = 20 mana**, un personnage commence à **120 mana** (6 PA),
les coûts actuels sont multipliés par 20 (2 PA → 40, 3 PA → 60…). On gagne des coûts intermédiaires
(30 mana ≈ 1,5 PA, 56 mana pour un réglage très fin). Par défaut le mana revient **en entier à chaque tour**,
comme les PA aujourd'hui ; d'autres règles de régénération restent à imaginer.

**État des lieux** (06/12/2026) : 373 sorts, coûts de 1 à 5 PA (1 : 8, 2 : 96, 3 : 144, 4 : 100, 5 : 25) ; les 180
sorts des 9 classes : 1 PA : 6, 2 : 66, 3 : 61, 4 : 33, 5 : 14. Champ `cout_pa`, `Fighter.max_pa` / `pa` / `pa_next`,
modificateur `pa` des bonus, malus et retraits, ligne PA de la forge (`Forge.FIXED_STATS`, 100 points), Cristal
(+PA), *Temps volé* (+1 PA), rangs de maîtrise « −1 PA ».

**Régénérations possibles** (au choix, ou par classe) :

- *Plein à chaque tour* (défaut) : identique aux PA, seul le grain change.
- *Report partiel* : le mana non dépensé est gardé en partie (ex. 50 %, plafond 150 %) : récompense
  l'économie, permet des tours « chargés ». Risque : tours d'attente puis rafale (burst).
- *Régénération fixe sans remise à plein* : +X par tour, réserve qui se vide sur un long combat : gestion
  d'endurance, mais combats longs punitifs et lisibilité moindre.
- *Mécaniques de classe* : une ressource propre par classe (Rancune, Foi, Secondes existent déjà en crans)
  pourrait convertir du mana, ou une classe régénérer différemment (le Démoniste paie en PV, le
  Chronomancien vole du mana…).

**Les plus**

- **Réglage fin de l'équilibrage** : aujourd'hui un sort trop fort à 3 PA et trop faible à 4 n'a pas de juste
  milieu ; avec 70 mana, si. Utile pour 180 sorts de classe dont beaucoup ont des valeurs provisoires.
- **Rangs de maîtrise plus doux** : « −10 mana » au lieu de « −1 PA » (−1 PA = −17 % du budget du tour, très fort).
- **Combinaisons de tour plus variées** : avec 120 mana, 40 + 50 + 30 tient, aujourd'hui 2 + 3 + 1 PA force
  souvent les mêmes tours. Moins de « PA perdu » en fin de tour.
- **Retraits et vols plus nuancés** : retirer 10 mana au lieu d'1 PA ; l'esquive des retraits pourrait passer par
  points de 5 ou 10 mana.
- **Équipement et forge** : la ligne PA (rare, 100 points, binaire) pourrait devenir +10 / +20 mana, plus facile à
  doser, et la monture Cristal donnerait un bonus partiel par palier (aujourd'hui « 1 PA » ne se divise pas en
  20/40/60/80/100 %).
- **Thème** : le mana colle mieux à un jeu de sorts (et se parodie : « mana syndiqué » des gobelins…), et ouvre
  des régénérations propres à chaque classe.

**Les moins**

- **Lisibilité** : « 3 PA » se compte d'un coup d'œil, « 60 / 120 » demande un calcul ; l'identité Dofus Rétro
  (PA/PM) s'éloigne. Si presque tous les coûts restent des multiples de 20, on paie la complexité sans le gain.
- **Coût de la refonte** : 373 sorts, rangs de maîtrise (`-1 PA`), effets `retrait_pa` / malus `pa`, passifs de race
  (*Têtu comme une mule*), *Temps volé*, Cristal, forge, infusion (miroir Retrait PA ↔ PM), objets et panoplies
  existants, IA des monstres (choix des sorts selon les PA restants), tous les tests de combat, documents générés
  (`CATALOGUE.md`, `CLASSES.md`), guide des testeurs.
- **Asymétrie PA / PM** : le mana devient fin, les PM restent entiers ; il faut décider si les PM suivent (endurance ?)
  ou non. Garder les PM entiers est plus simple.
- **Retraits** : un retrait de 10 mana est faible, un retrait de 20 vaut l'ancien 1 PA ; il faut refaire la règle
  d'esquive (par point de 20 ? par tranche ?) sans la rendre opaque.
- **Équilibrage à refaire** : une conversion ×20 exacte ne change rien ; dès qu'on profite du grain, chaque sort
  doit être revu, alors que l'équilibrage de l'alpha 1 attend les retours des testeurs.
- **Protocole et sauvegardes** : nouvelle version du protocole (champ `pa` → `mana` dans les instantanés, les
  événements et les commandes), conversion des sauvegardes et des objets forgés existants (lignes PA).
- **Interface** : barre de mana à la place des pastilles de PA, coûts affichés en nombres, sorts grisés quand le
  mana manque, chronologie et fiche de personnage à refaire.

**Avis** : intéressant pour l'équilibrage fin et les rangs de maîtrise, mais pas avant les retours de l'alpha
test 1 (il bouleverse tous les coûts). Démarche proposée si l'auteur la retient : (1) conversion ×20 pure, sans
autre changement, pour vérifier que rien ne casse (tests verts, protocole + 1) ; (2) affichage en mana dans
l'interface ; (3) seulement ensuite, ajustement fin des coûts classe par classe, et décision sur les
régénérations alternatives, les retraits et la ligne de forge. Variante plus légère : garder les PA et autoriser
des **demi-PA** (×2 au lieu de ×20), qui donne l'essentiel du grain sans changer de nom.

---

## 8. Monstres, butin et raretés

### 8.1 Monstres

- Chaque monstre a : palier (1 à 5), caractéristiques fixes, résistances, sorts, comportement IA, table de
  butin, XP et monnaie de base.
- **Palier** (11/11/2026, demande de l'auteur, remplace les niveaux) : chaque monstre a un palier de
  1 à 5, comme la forge (1 = anciens niveaux 1 à 6, 2 = 7 à 12, 3 = 13 à 20, 4 = 21 à 30, 5 = 31 et plus) ; il mesure sa menace (facteur de difficulté
  des gains, bulle du groupe « P1 Rat des galeries », cadre du combattant survolé, carte du monde).
  Plus de niveau ni de tirage : les caractéristiques sont **fixes** (celles de l'ancien niveau moyen
  de la famille ont été gardées), deux membres d'une famille sont identiques, les élites sont au
  moins du palier de leur famille. Son XP sert de base à la réputation qu'il rapporte une fois vaincu
  (un quart, partagé entre les joueurs). Chaque point de Force, Intelligence, Perception ou Agilité
  donne +1 % de dégâts de son élément. Les ressources passent aussi en paliers (même table, valeur de forge = palier × poids, § 10.4).
- **Mini-boss à phases** (moteur fait, contenu à venir) : un monstre unique (`boss` : ni famille ni
  élite, comme le Souverain Cendré) ou n'importe quel monstre peut avoir des **phases**.
  Quand ses PV tombent sous un seuil (en % de ses PV max), après n'importe quels dégâts, la phase se
  déclenche une seule fois : il annonce la couleur (message de combat et texte flottant), apprend de
  nouveaux sorts et s'applique des effets (bonus, malus, bouclier…). Plusieurs seuils franchis d'un
  coup : toutes les phases, dans l'ordre. **Jamais de soin** à un changement de phase, ni en effet
  ni en sort appris (refusé à la validation des données) : un monstre qui remonte ses PV à chaque
  seuil peut enfermer le joueur dans un combat sans fin. Les phases d'un mini-boss suivent son
  thème et ont des **profils différents** (agressif, défensif, mobilité, contrôle), dans un ordre
  propre à chacun, et peuvent lui coûter quelque chose (rage qui baisse ses résistances, roues
  cassées qui le clouent sur place). Un mini-boss **réapparaît en 60 s au plus** pendant l'alpha,
  pour qu'on puisse retester ses mécaniques. Les quatre mini-boss de l'alpha sont conçus
  (`docs/design/chantier3_brouillon/`) et viendront avec le contenu.
- **Menace des monstres lents** : la *menace* d'un monstre est le nombre de cases qu'il peut
  toucher dans son tour (ses PM plus la plus grande portée de ses sorts). Un monstre à **moins de
  3 PM** a une menace d'**au moins 7**, par la portée de ses sorts à distance (pas en allongeant ses
  attaques de mêlée) : sinon un personnage qui frappe de loin et recule le bat sans être touché.
  Aujourd'hui : arbres (Racines, Pluie de cendres et Ronces à 6 cases, 1 PM), morilles (Spores et
  Nuage de rancune à 5 cases, 2 PM), épouvantails, trolls et Grondin.
- **Éléments des dégâts** : chaque zone a un élément dominant, qui suit son thème, l'Acier venant
  en second : Brumerive la Tempête (≈ 50 %), Crasse-Roc la Flamme (≈ 45 %), Sylvebrume le Givre
  (≈ 40 %, Acier ≈ 35 %), Hautepierre mélangée (aucun élément au-dessus de 35 %), la Cendre la
  Flamme. Aucun élément ne dépasse 60 % d'une zone ni 35 % du jeu entier, pour qu'une résistance
  unique ne suffise jamais. Relevé et alertes dans `docs/CATALOGUE.md` (`tools/catalogue.py`).
  Quand un sort change d'élément, le monstre reçoit la caractéristique de ce nouvel élément à la
  valeur de l'ancienne (mêmes dégâts) et résiste mieux à son nouvel élément.
- **Groupes :** de 1 à 8 monstres (3 au plus pendant l'alpha), d'une ou plusieurs espèces, tous visibles
  sur la carte ; composition fixe ou aléatoire dans une liste par zone.
- **Variantes Corrompues :** versions plus fortes avec un butin spécifique (cendres, fragments). On
  les croise sur les cartes cendrées de Hautepierre, et dans chaque zone de départ une fois son
  mini-boss vaincu : la cendre gagne son repaire (loup cendreux chez Krasbouk, grouilleur de braise
  chez le Balourd, arbre calciné chez la Mère-Toile ; groupes `apres_boss` des cartes).
- Pas d'archimonstres (abandonnés le 16/12/2026, demande de l'auteur) : les élites tiennent ce rôle.

### 8.2 Butin (drop)

- Chaque monstre a une **table de butin** : objet, taux de base, quantité, et des brumes.
- **Chance effective** = `taux_base × (prospection / 100)`, plafonnée à 100 %. Prospection = 100 +
  bonus d'équipement + passif de race (Gobelin : +20) ; plus de part de la Chance depuis la refonte
  (§ 4.4).
- **Pas de seuil de prospection** : un personnage seul peut obtenir tous les objets, comme un groupe.
  La prospection augmente seulement les chances.
- **Limite par monstre et par joueur :** chaque ligne de la table donne au plus sa quantité maximale
  par monstre vaincu, tous joueurs confondus. Chaque joueur tire la ligne à son tour, **le plus
  prospecteur d'abord** (au hasard entre égaux) ; ce qu'il obtient est retiré de ce qui reste pour
  les suivants. Exemple : croc de loup `[1, 2]` ; si le premier joueur a eu 1 croc de ce loup, le
  deuxième ne peut plus en avoir qu'un. Chaque monstre du groupe a sa propre limite.
- Les ressources de monstres alimentent les recettes des métiers.
- **Monnaie : la brume** (« 1 brume », « 40 brumes » ; nom provisoire choisi pour l'alpha). Nom court
  qui se lit bien à côté d'un nombre, tiré du lieu de frappe : les premières pièces ont été frappées à
  Brumerive, dans des ateliers noyés de brouillard, et Sylvebrume revendique (sans preuve) l'invention
  du procédé. Les gobelins de Crasse-Roc les appellent « les pâles » et les acceptent quand même.
  Dans le code et les sauvegardes, la clé reste `ecus` (`Inventory.ecus`, `"ecus"` des monstres, des
  quêtes et des événements) : la renommer casserait les sauvegardes et les données existantes.

### 8.3 Raretés

| Rareté | Couleur | Source typique |
|---|---|---|
| Commun | Gris | Monstres, PNJ |
| Peu commun | Vert | Monstres, artisanat |
| Rare | Bleu | Artisanat avancé, monstres forts |
| Épique | Violet | Boss, donjons |
| Légendaire | Orange | Butin très rare, quêtes longues |
| Relique | Or | Quête principale uniquement (uniques) |

---

## 9. Équipement

### 9.1 Emplacements

| Emplacement | Court terme | Long terme |
|---|---|---|
| Arme (à une ou deux mains) | ✅ | ✅ |
| Coiffe | ✅ | ✅ |
| Cape | ✅ | ✅ |
| Amulette | ✅ | ✅ |
| Anneau ×2 (deux identiques permis, sauf anneaux de panoplie et, plus tard, reliques) | ✅ | ✅ |
| Ceinture | ✅ | ✅ |
| Bottes | ✅ | ✅ |
| Bouclier / main gauche | — | ✅ |
| Familier / monture | — | ✅ |
| Reliques ×8 (bagues) | Cases visibles, vides | ✅ (les 8 en même temps, en plus des 2 anneaux) |

### 9.2 Règles

- **Alpha 2 (§ 4.5) : aucune condition pour équiper un objet** ; seule la difficulté d'obtention
  compte. Le niveau d'un objet devient son **palier** (puissance indicative, prix, catalogue). Les
  panoplies « niv. 15 » et « niv. 30 » deviennent des paliers 15 et 30. **Fait au lot 3** : plus de
  champ `conditions` dans les objets (refusé par la validation) ; le prix d'achat d'un équipement
  est multiplié par palier / 3 au-delà du palier 3 (`Item.tier_price_factor` : palier 15 × 5, palier
  30 × 10, soit 3 500 brumes une pièce rare de palier 30) pour que les marchands ne vendent plus les
  panoplies 15 et 30 pour presque rien ; les ressources gardent leur prix. Objets forgés (paliers 1 à 5,
  11/11/2026) : × 1, 2, 4, 7, 10 (`Item.FORGED_PRICE_FACTORS`), à revoir avec la demande dynamique des PNJ.
- *Avant la refonte* : chaque objet avait un **niveau requis**, éventuellement des **conditions**
  (caractéristique minimale, Voie, quête accomplie).
- **Jets aléatoires :** les objets fabriqués ou ramassés ont des statistiques tirées dans une plage
  (par ex. Force 10–15).
- **Armes :** une arme est un « sort » particulier (coût en PA, portée, zone, dégâts par élément).
- **Panoplies :** bonus de panoplie qui augmente avec le nombre de pièces du même ensemble équipées
  (voir § 9.3).
- **Apparence :** coiffe, cape et arme sont visibles sur le personnage.
- **Objets parodiques :** quelques objets ridicules mais vraiment utiles dans un cas précis. Premier
  à faire : la **Cape en peau d'ananas** (« la peau d'ananas résiste à une bille d'acier chauffée à
  1000 °C » : l'armure anti-dragon), faible en caractéristiques mais avec une **forte résistance
  Flamme**, pour la Cendre, le Souverain Cendré et les variantes corrompues. Il faut pour cela des
  **bonus de résistance par élément** sur l'équipement (les objets ne donnent aujourd'hui que des
  caractéristiques). *(À faire, TODO.)*
- **Long terme :** forgemagie (modification des jets avec des runes), objets légendaires à effets
  uniques liés au butin rare et aux quêtes, objets liés au compte.
- **Essences** (idée de l'auteur du 01/11/2026, le **puits d'équipement** du § 10.4 et du § 13.6 ;
  rien n'est codé, chiffres à équilibrer). **Le 05/11/2026, l'auteur remplace pour le moment la
  destruction et les cicatrices ci-dessous par l'infusion de ressources** (§ 10.4, « Infusion
  d'essences ») ; le texte reste en trace :
  - **destruction** : détruire un objet donne une **essence** d'une de ses statistiques, **tirée au
    hasard** parmi ses lignes (« essence de Force », « essence de PA »…). L'objet disparaît : c'est
    ce qui renouvelle la demande auprès des artisans ;
  - **amélioration par greffe** (validée le 01/11/2026 pour se démarquer de la forgemagie de Dofus,
    faite de runes à petits pas, d'un puits caché et de lignes qui baissent) : l'essence garde la
    **valeur exacte** du jet détruit (« Force 14 ») et, en **un seul essai**, **remplace** la ligne de
    même statistique de l'objet visé si elle est meilleure (ou ajoute la ligne s'il ne l'a pas).
    L'essai peut rater : l'essence est alors perdue, **jamais l'objet** (dans l'esprit du « jamais
    d'échec destructeur » du § 10.2) ;
  - **tout se voit** : la chance de réussite s'affiche avant l'essai, pas de puits caché, et un échec
    ne fait **jamais baisser les autres lignes** (pilier « aucune mécanique cachée ») ;
  - **nombre fixe de greffes par objet** (par exemple **trois cicatrices**, visibles sur la fiche) au
    lieu d'une amélioration sans fin : l'objet a un état final, et un objet vierge garde sa valeur ;
  - **l'objet garde l'historique de ses greffes** (décision de l'auteur du 02/11/2026) : sa fiche
    liste les modifications reçues (« greffe : Force 9 → 14 »), mais **ni le nom de l'objet de
    provenance ni celui de l'artisan** ; l'essence elle-même ne porte que sa statistique, sa
    valeur et son palier. Parodie possible : recycleur gobelin syndiqué ;
  - **l'essence sert aussi à fabriquer** : dans un objet personnalisé (§ 10.4), elle remplace une
    partie des ressources de sa statistique. Briser, fabriquer et améliorer forment un **seul
    circuit**, pas des métiers séparés ;
  - **le hasard est à la destruction** (quelle ligne sort) ; une fois l'essence en main, son usage
    est maîtrisé ;
  - *pistes* : une essence ne se greffe que sur un objet de palier proche (une essence de palier 5
    ne va pas sur un objet de palier 30) ; les plafonds du § 10.4 (par ligne, par objet, par
    statistique) s'appliquent toujours, la greffe ne fait jamais dépasser le budget du palier ; les
    essences rares (PA, PM, Portée) sont les plus recherchées et ont la plus faible chance de
    réussite ; la maîtrise de l'artisan (§ 10.2) augmente la chance de réussite ; en multijoueur,
    les essences s'échangent et se vendent ;
  - les essences **remplacent les runes** de la forgemagie : un seul système d'amélioration ;
  - *questions ouvertes* : le tirage est-il pondéré (une ligne forte plus probable) ? les panoplies
    et objets prédéfinis peuvent-ils être détruits et améliorés ? métier dédié ou compétence de
    chaque artisan sur ses propres emplacements ?

### 9.3 Panoplies de l'alpha test

Pour l'alpha test, huit panoplies de départ qui permettent de tester chaque façon de jouer. Chaque panoplie a
un **bonus de panoplie** qui grandit avec le nombre de pièces équipées (à partir de 2).

**Vitrine de la bêta** (08/12/2026) : à Hautepierre, près de la Pierre de Passage, Ernest Prêtàporter (PNJ à
`vitrine`) donne gratuitement, sans limite, toutes les pièces des 18 panoplies élémentaires (Acier, Flamme, Givre,
Tempête, Sacré, Impie), pour que les testeurs essaient des builds. Il n'achète rien. Ces panoplies et la vitrine
sont vouées à disparaître après les tests (demande de l'auteur du 08/12/2026).

| Panoplie *(noms provisoires)* | Orientation | Pièces |
|---|---|---|
| Panoplie du Forgeron Hargneux | Acier (Force) | 6 |
| Panoplie du Pyromane Repenti | Flamme (Intelligence) | 6 |
| Panoplie du Bonhomme de Neige | Givre (Perception) | 6 |
| Panoplie du Courant d'Air | Tempête (Agilité) | 6 |
| Panoplie de l'Enfant de Chœur | Sacré (Force et Intelligence) | 6 |
| Panoplie du Mauvais Œil | Impie (Agilité et Perception) | 6 |
| Panoplie du Pressé | Initiative et Dommages | 3 |
| Panoplie du Fouineur | Prospection | 3 |

- **Panoplies élémentaires (6 pièces)** : coiffe, cape, amulette, anneau, ceinture, bottes.
- **Panoplies d'initiative et de prospection (3 pièces)** : courtes, pour se mélanger avec une
  panoplie élémentaire incomplète. Le Pressé prend l'anneau, les bottes et la ceinture ; le Fouineur
  la coiffe, l'amulette et la cape : les deux se portent ensemble, ou chacune avec 3 pièces
  élémentaires (par exemple coiffe, cape et amulette de Flamme + le Pressé).
- **Règle des paliers** : le palier atteint remplace le précédent, et chaque palier donne au moins
  autant que le précédent pour chaque bonus (rien ne baisse quand on ajoute une pièce).
- **Bonus en place** (à équilibrer) pour une panoplie élémentaire, dans sa caractéristique (moitié
  dans chacune pour le Sacré et l'Impie) : 2 pièces : +10 ; 3 : +20 et +2 Dommages ; 4 : +30,
  +4 Dommages, +20 Vitalité ; 5 : +40, +6 Dommages, +30 Vitalité ; 6 : +50, +8 Dommages,
  +40 Vitalité et +1 PA. Pressé : 2 pièces : +20 Initiative, +2 Dommages ; 3 : +50 Initiative,
  +5 Dommages. Fouineur : 2 pièces : +20 Prospection ; 3 : +50 Prospection, +10 Perception.
- Pièces de niveau 3, communes, vendues par les marchands (pour l'alpha test). Depuis le 02/11/2026,
  les panoplies sont les seuls équipements prédéfinis ; le reste se forge (§ 10.4).

**Panoplies élémentaires de niveau 15 et 30** : une panoplie par élément à chaque niveau, de
**7 pièces** (les six emplacements et l'**arme**), vendues aussi par les marchands pendant l'alpha et
tombées sur des monstres de leur niveau (coiffe, cape, amulette et arme sur une famille, le reste sur
une autre). Pièces peu communes au niveau 15, rares au niveau 30 ; l'**amulette donne 1 PA** aux deux
niveaux, les **bottes de niveau 30 donnent 1 PM**.

| Élément | Niveau 15 | Niveau 30 | Arme |
|---|---|---|---|
| Acier (Force) | Enclume Rancunière | Seigneur des Enclumes | Marteau |
| Flamme (Intelligence) | Pyromane Récidiviste | Dragon Retraité | Sceptre |
| Givre (Perception) | Yéti Frileux | Hiver Qui Vient | Bâton |
| Tempête (Agilité) | Coup de Vent | Tornade Mal Lunée | Arc |
| Sacré (Force et Intelligence) | Bedeau Zélé | Inquisiteur Bienveillant | Masse |
| Impie (Agilité et Perception) | Chat Noir | Porte-Malheur | Dague |

- **Bonus de niveau 15** (caractéristique, moitié dans chacune pour le Sacré et l'Impie) : 2 pièces :
  +15 ; 3 : +30, +3 Dommages ; 4 : +45, +6 Dommages, +30 Vitalité ; 5 : +60, +9 Dommages,
  +45 Vitalité, +1 Portée ; 6 : +80, +12 Dommages, +60 Vitalité, +1 PM, +1 Portée ; 7 : +100,
  +15 Dommages, +80 Vitalité, **+1 PA, +1 PM, +1 Portée**.
- **Bonus de niveau 30** : 2 pièces : +30 ; 3 : +60, +5 Dommages ; 4 : +90, +10 Dommages,
  +60 Vitalité ; 5 : +120, +15 Dommages, +90 Vitalité, +1 Portée ; 6 : +160, +20 Dommages,
  +120 Vitalité, +1 PA, +1 PM, +1 Portée ; 7 : +200, +25 Dommages, +160 Vitalité, **+2 PA, +1 PM,
  +2 Portée**.
- Panoplie complète : +2 PA au niveau 15 (amulette comprise), +3 PA et +2 PM au niveau 30 (amulette
  et bottes comprises). Chiffres à équilibrer après les retours de test. Production :
  `docs/design/panoplies_15_30/produire.py` (objets, panoplies, icônes, butin).

---

## 10. Métiers

> Chiffres actuels (ressources, paliers, quantités, temps, compétences, forge, plans) : [METIERS.md](METIERS.md),
> généré par `game/tools/equilibrage.py`.

### 10.1 Court terme (3 métiers)

| Métier | Type | Ressources / produits |
|---|---|---|
| **Bûcheron** | Récolte | Bois (frêne, chêne, if…) sur des arbres de la carte |
| **Mineur** | Récolte | Minerais (fer, cuivre, argent…), pierres |
| **Forgeron** | Artisanat | Armes et pièces d'armure à partir de bois, minerais et ressources de monstres |

### 10.2 Fonctionnement

**Refonte du 29/10/2026 (alpha 2, § 4.5) : plus de niveau de métier.**

- **Tout est ouvert dès le départ** : toutes les ressources se récoltent et toutes les recettes
  classiques se fabriquent. Ce qui freine, c'est la **rareté ou la difficulté d'obtention** des
  ressources (zones dangereuses, butin de monstres difficiles, versions rares) : un artisan commence
  par des objets modestes, comparables aux objets de bas niveau d'avant, et monte en maîtrise jusqu'à
  pouvoir exploiter les ressources rares. Aventuriers et artisans ont besoin les uns des autres.
- **Réputation de métier** (cumulée, ne baisse jamais) : elle débloque des **compétences** (recettes
  améliorées des ressources rares, produits intermédiaires, chef-d'œuvre § 10.4) et, à un palier,
  le droit de commencer une autre activité.
- **Maîtrise de métier** (points à répartir dans les compétences du métier) : elle améliore la
  **qualité**, jamais la réussite. **Aucun échec de fabrication** ne détruit de ressources. Pistes :
  jets tirés plus haut dans leur plage, chance d'un exemplaire en plus ; en récolte, récolte plus
  rapide, quantité et chance de ressource rare en hausse.
- **Gains** : fabriquer ou récolter rapporte réputation et maîtrise selon la **difficulté** de
  l'objet ou de la ressource comparée à la maîtrise de l'artisan (même facteur que pour les combats,
  § 4.5) : les objets faibles font progresser un débutant, presque plus un maître.
- Les **maîtres de métier** des ateliers (§ 10.3) expliquent tout cela.
- Le niveau des ressources et des recettes ci-dessous (et en § 10.3) devient leur **palier de
  rareté**, indicatif, sans condition.

**Lot 4 fait (02/11/2026, sur `main`)** : `Character.jobs` garde, par métier, réputation, points
de maîtrise (un par 500) et rangs des compétences, comme les classes (paliers Inconnu à Légende ; les
vieilles sauvegardes : XP de métier → réputation). Toutes les ressources se récoltent dès le début.
Gain : la base (`xp` du nœud) × 2 × le facteur de difficulté du
palier contre le niveau équivalent de la réputation du métier (`Profession.reputation_gain` : × 1 à
sa mesure, × 3 au plus, × 0,2 au moins) ; +10 % pour les Humains. Compétences
(`Profession.SKILLS`, rang n : n points, rang 5 au plus, commande `maitriser` avec `metier` et
`competence`, fenêtre des métiers) : récolte **Abondance** (+20 % par rang de chances d'une ressource
de plus) et **Œil exercé** (+0,5 % par rang de chances de ressource rare) et **Célérité** (-10 % de temps de récolte par
rang, 1 s au moins avec la maîtrise au maximum : demande de l'auteur) ; forge **Précision** (+5 %
par rang au plancher des jets, 100 % au rang 5). Protocole v11. Pas encore de « nouvelle activité »
par palier : tous les métiers restent ouverts dès le début (tranché par l'auteur le 10/11/2026).
**Temps de récolte** (demande de l'auteur, 02/11/2026) : une récolte dure 1,5 s + 0,25 s par palier de
la ressource (`Profession.harvest_time` : 1,75 s au palier 1, 7 s au palier 22), avec une barre
au-dessus du joueur ; marcher, changer de carte ou entrer en combat l'interrompt (rien n'est perdu).
Pendant ce temps, la ressource est réservée : un autre joueur ne peut pas la récolter (`ressource_occupee`).
Le serveur la finit dans `World.update` (`PlayerState.harvesting`, événement `debut_recolte`,
protocole v12).

**Alpha 1 (avant le lot 4)** :

- Chaque métier avait son **niveau** (1 à 100) et son **XP** propres.
- **Récolte :** clic sur la ressource → animation pendant un temps fixe → gain ; la ressource
  réapparaît après un délai. Le niveau débloque de nouvelles ressources.
- **Artisanat :** atelier en ville ; recettes débloquées par niveau ; nombre de cases d'ingrédients
  croissant avec le niveau ; résultat éventuellement aléatoire (jets).
- Un personnage peut apprendre plusieurs métiers (limite à définir, par ex. 3 au court terme).
- **Prototype actuel :** les trois métiers sont connus d'office. Les ressources (frêne, chêne,
  cuivre, fer) repoussent 1 à 2 minutes après la récolte ; XP pour le niveau n = 5 × n × (n − 1).
  Célébrimbert, le forgeron de Brumerive, proposait 10 recettes (bois, minerai, peaux et crocs de loup) ;
  **depuis le 02/11/2026, plus de recettes : on forge à l'enclume de la maison (§ 10.4).**
  Le lot Métiers du chantier 3 ajoute trois bois (if, hêtre, malorme) et trois minerais (étain,
  argent, obsidienne), aux niveaux 8, 15 et 22, et 13 recettes (23 en tout) qui mêlent ressources et
  butins de plusieurs zones, pour pousser à voyager.
- **Chaque zone de départ a les deux métiers de récolte** (demande de l'auteur) : bois et minerais
  des niveaux 1, 3 et 8 partout, en gardant le caractère de la zone (Sylvebrume boisée, Crasse-Roc
  minière, Brumerive mixte) : les ressources de bas niveau vers l'entrée de la zone, celles de
  niveau 8 vers ses cartes les plus difficiles (`docs/design/chantier3_brouillon/src/recolte_zones.py`).
- **Ressources rares** (en place, demande de l'auteur) : chaque ressource de récolte a une version
  rare (cœur de frêne, fer météorique, étain chantant, argent lunaire…), obtenue avec 1 % de chance
  par récolte, **un** exemplaire **à la place** de la récolte normale. Elles ne se vendent pas et
  servent à des **recettes améliorées** plus puissantes (rares ou épiques, pas en boutique non plus) :
  anneau vert-de-gris, arc du Cœur de frêne, masse météorique, amulette chantante, épée lunaire,
  sceptre de malorme. Les futurs métiers de récolte (agriculteur, herboriste, pêcheur, § 10.3) suivront la même règle.

### 10.3 Les onze métiers (conception, demande de l'auteur)

Conception validée en grandes lignes par l'auteur le 23/10/2026 (liste des métiers, terrains
instanciés, montures tirées des monstres du jeu) ; **tous les chiffres sont des pistes à
équilibrer**, rien n'est codé au-delà du prototype (§ 10.1, § 10.2). Cette liste remplace l'ancienne
piste (Tailleur, Cordonnier, Alchimiste, Cuisinier) : le **Costumier** reprend le Tailleur et le
Cordonnier, le **Maître des potions** l'Alchimiste, le **Boulanger** le Cuisinier.

| Famille | Métier | Produit ou récolte | Principaux clients |
|---|---|---|---|
| Récolte | **Mineur** | minerais, pierres, sel gemme, gemmes | Forgeron, Joaillier, Boulanger (sel) |
| Récolte | **Bûcheron** | bois, écorces, sève | Forgeron, Costumier, Maître des potions |
| Récolte | **Agriculteur** | céréales, fibres (lin, chanvre, coton) | Boulanger, Costumier, Éleveur (fourrage) |
| Récolte | **Herboriste** | plantes, champignons, fleurs | Maître des potions, Éleveur (soins) |
| Récolte | **Pêcheur** | poissons, coquillages, perles | Boulanger, Maître des potions, Joaillier (perles), Éleveur |
| Artisanat | **Forgeron** | armes, pièces d'armure (heaumes, plastrons, ceinturons, solerets), boucliers, outils, lingots | tous |
| Artisanat | **Costumier** | coiffes, capes, ceintures, bottes en tissu et cuir ; licols et selles | tous, Éleveur |
| Artisanat | **Joaillier** | anneaux, amulettes ; taille des gemmes | tous |
| Artisanat | **Boulanger** | pains (regain de vie, bonus de caractéristiques) | tous |
| Artisanat | **Maître des potions** | potions (bonus de combat, utilitaires) | tous |
| Élevage | **Éleveur de montures** | montures apprivoisées, engrais (fumier) | tous, métiers de récolte |

#### Règles communes

- Alpha 2 : pas de niveau, réputation et maîtrise de métier (§ 10.2) ; passif humain : +10 % de
  réputation et de maîtrise de métier. (Alpha 1 : niveaux 1 à 100, XP propre à chaque métier,
  passif humain +10 %.) Les « niveaux » des ressources et des recettes de cette section sont leurs
  paliers de rareté.
- **Nombre de métiers** : tous connus pendant les tests ; à terme, **3 métiers de récolte et
  3 métiers d'artisanat** au plus par personnage (l'éleveur compte comme artisanat), pour que les
  joueurs échangent entre eux en multijoueur. Alpha 2 : plus de limite fixe ni de potion d'oubli ;
  on commence un nouveau métier en atteignant un palier de réputation dans une activité déjà
  commencée (§ 4.5), et l'on garde ses réputations.
- **Paliers de ressources** : une nouvelle ressource aux niveaux **1, 3, 8, 15, 22** (déjà en place
  pour le bois et le minerai), puis **30, 40, 55, 70, 85, 100**, soit 11 ressources par métier de
  récolte. Les cinq premières se trouvent dans les zones de départ, les suivantes dans les régions à
  venir (§ 3.5). Chaque ressource a sa **version rare** (1 %, à la place de la récolte, § 10.2).
- **Outils** : chaque métier de récolte a son outil (pioche, hache, faucille, serpe, canne à pêche),
  porté dans un emplacement d'outil hors combat (pas une arme). Fabriqués par le **Forgeron** (fait le
  11/11/2026 : forgés à l'enclume avec du minerai et du bois, § 10.4 ; le manche par le bûcheron, la lame par le mineur) : un outil porte les **statistiques de métier**
  (§ 10.4, 09/11/2026) : il raccourcit la récolte, ajoute une chance de ressource en plus, etc. Sans outil, on récolte quand même, plus lentement (pas de mur
  pour un nouveau joueur).
- **Produits intermédiaires** fabriqués à l'atelier du métier qui les utilise, sans recette à
  apprendre : **lingots** (Forgeron, 5 minerais → 1 lingot, à partir du palier 30), **farines**
  (Boulanger, 5 grains → 1 farine), **toiles et fils** (Costumier, 5 fibres → 1 toile), **gemmes
  taillées** (Joaillier). Ils allègent l'inventaire et les recettes de haut niveau.
- **Ateliers** : chaque capitale de camp a les six ateliers, avec un maître PNJ par métier, dans le
  ton de son camp (forge humaine qui se croit légendaire, chaudron gobelin aux normes syndicales,
  atelier elfe « collection Automne Éternel »). Les villes secondaires n'en ont que deux ou trois.
- **Recettes classiques** données par le jeu (toutes ouvertes à l'alpha 2), puis **Chef-d'œuvre**
  (§ 10.4) débloqué par la réputation de métier pour tous les métiers d'artisanat, Éleveur compris (sous une forme propre, plus bas).
- **Récolte sauvage et instances de métier** : les ressources de la carte restent la source normale ;
  les instances de métier (plus bas), débloquées par la réputation, servent à produire régulièrement.

#### Mineur

Minerais sur les rochers de la carte, comme aujourd'hui. Paliers : **cuivre** (1), **fer** (3),
**étain** (8), **argent** (15), **obsidienne** (22), puis **charbon de pierre** (30), **or de
pacotille** (40, « brille, mais pas trop »), **cristal de brume** (55), **adamantoc** (70, gobelin),
**pierre de Cendre** (85, Marches Cendrées), **fer-étoile** (100).

- **Sous-produits** : le **sel gemme** (5 % sur les rochers de bas niveau, pour le Boulanger) et les
  **gemmes brutes** à partir de l'argent (5 % par récolte, en plus) : une gemme par élément
  (hématite Acier, rubis Flamme, saphir Givre, émeraude Tempête, opale Sacré, onyx Impie), pour le
  Joaillier.
- **Mine** : instance de métier (plus bas), où l'on choisit le minerai de chaque filon.

#### Bûcheron

Arbres de la carte, comme aujourd'hui. Paliers : **frêne** (1), **chêne** (3), **if** (8), **hêtre**
(15), **malorme** (22), puis **saule pleureur** (30, il pleure vraiment, la sève sert au Maître des
potions), **érable** (40), **séquoia** (55), **barbe-souche** (70, un vieil arbre qui parle très,
très lentement et proteste à la coupe), **ébène de Cendre** (85), **bois de l'Aube** (100).

- **Sous-produits** : **écorce** et **sève** (10 %, Maître des potions, Costumier pour les teintures),
  **glands et pousses** (supprimés avec les semences, voir instances de métier).

**En place (02/11/2026, demande de l'auteur)** : agriculteur, herboriste et pêcheur jouables, chacun
avec les cinq premiers paliers de son tableau (1, 3, 8, 15, 22) et une ressource rare par ressource
(`docs/design/recolte/produire.py`). Trois cartes de récolte autour de Hautepierre, sans monstres :
Champs de l'Ouest (0, 1), Prés aux Simples (0, 3) et Jardins du Fleuve (1, 4). Deux ou trois coins
de pêche (remous) sur chaque point d'eau des cartes, poissons au palier des monstres de la carte ;
on pêche depuis la berge, la case reste de l'eau (`GameMap.FISHING_CHARS` : Â Ê Î Ô Û). Le lin et le
chanvre sont du tissu pour la forge.

#### Agriculteur (nouveau)

Champs sauvages sur les cartes de campagne (Brumerive surtout, Hautepierre), épis à faucher.
Chaque céréale correspond à une ligne des pains du Boulanger (§ 10.4) ; les fibres vont au Costumier.

| Niveau | Ressource | Usage principal |
|---|---|---|
| 1 | Blé | regain de vie (Boulanger) |
| 3 | Lin | toile (Costumier) |
| 8 | Avoine | Force (Boulanger) |
| 15 | Seigle | durée en combats (Boulanger) |
| 22 | Chanvre | cordes, licols (Costumier, Éleveur) |
| 30 | Maïs flamboyant | Intelligence (Boulanger) |
| 40 | Riz des marais | Perception (Boulanger) |
| 55 | Sarrasin | Agilité (Boulanger) |
| 70 | Coton de brume | soie légère (Costumier) |
| 85 | Orge noire | Sagesse (Boulanger) |
| 100 | Épeautre de l'Aube | Vitalité (Boulanger) |

Le **fourrage** (paille, 1 par récolte de céréale) nourrit les montures herbivores de l'Éleveur.

#### Herboriste (nouveau)

Plantes à cueillir dans les sous-bois, au bord de l'eau et dans les ruines (Sylvebrume surtout).
Chaque plante correspond à une ligne des potions du Maître des potions.

| Niveau | Ressource | Usage principal (potions) |
|---|---|---|
| 1 | Ortie | soin (regain en combat ou hors combat, voir Maître des potions) |
| 3 | Trèfle | Perception |
| 8 | Menthe poivrée | Agilité |
| 15 | Sauge | Sagesse |
| 22 | Piment des forges | Intelligence |
| 30 | Mandragore | Force (elle hurle à la cueillette : petit étourdissement comique, sans effet) |
| 40 | Herbe-à-pipe | Initiative (ou son contraire) |
| 55 | Pavot de brume | Prospection |
| 70 | Feuille-de-roy | Soins (« elle s'en croit une ») |
| 85 | Edelweiss de Cendre | résistances |
| 100 | Fleur de l'Aube | effets majeurs (dommages, critiques) |

Les **champignons** ne sont pas récoltés : ils sont lâchés par les morilles (monstres), ce qui garde
le lien avec le combat.

#### Pêcheur (nouveau)

Coins de pêche sur les cases d'eau (remous animés), la pêche se fait depuis une case de bord.
Paliers : **goujon** (1), **perche** (3), **truite** (8), **brochet** (15), **anguille des
galeries** (22, Crasse-Roc), puis **silure** (30), **poisson-lanterne** (40, eaux profondes),
**poisson précieux** (55, « on l'arrache à une créature des cavernes qui le réclame »), **kraken de
bocal** (70), **léviathan nain** (85), **saumon de l'Aube** (100).

- **Sous-produits** : **coquillages** et **perles** (2 %, Joaillier), **alevins** (petits poissons
  « trop petits, relâchés » : supprimés avec les semences, voir instances de métier).
- **Usages** : tourtes et pâtés du Boulanger (regain de vie plus fort), huiles du Maître des potions
  (résistances), nourriture des montures carnivores (loups).

#### Instances de métier (demande de l'auteur, 03/11/2026)

Conception de l'auteur du 03/11/2026, **codée le 11/11/2026 sur `dev`** (détails en fin de section) ; elle **remplace les terrains achetés** de la
conception du 23/10/2026 (achat en brumes et agrandissements). Décisions validées par l'auteur le même
jour (en fin de section).

- **Accès par la réputation** : la réputation d'un métier de récolte débloque l'**instance
  personnelle** de ce métier à **2 500** de réputation. Rien ne s'achète, il n'y a
  pas de loyer.
- **Une instance par métier de récolte** : **champ** (agriculteur), **jardin**
  (herboriste), **étang** (pêcheur), **bosquet** (bûcheron), **mine** (mineur). Les métiers
  d'artisanat n'en ont pas (ils ont l'atelier et l'enclume) ; l'**enclos** de l'éleveur suivra le
  même modèle plus tard.
- **Carte des instances** : dans le monde, une **carte dédiée** d'où l'on entre dans ses instances,
  avec un **panneau par métier** (porte du champ, ponton de l'étang, entrée de la mine…). Parodie :
  le **Cadastre**, tenu par un notaire humain qui tamponne tout deux fois. Une seule carte pour
  commencer, près de Hautepierre, puis une par capitale de camp. Sortir de l'instance
  ramène sur cette carte.
- **Sauvegarde** : l'état de l'instance (disposition, pousse de chaque emplacement, ressources mûres)
  est **sauvegardé avec le personnage** entre deux entrées.
- **Temps simulé** : le temps passé dehors (connecté ou non) est **simulé à l'entrée** : chaque
  emplacement avance de la durée écoulée depuis la dernière sortie. Une ressource **mûre attend**
  qu'on la récolte, elle ne pourrit pas et ne se cumule pas : le plafond hors ligne est
  d'**une récolte par emplacement**, sans corvée ni punition de l'absence.
- **Pousse** : une fois récoltée, une ressource **repousse d'elle-même** sur son emplacement, sans
  semence. Durée de pousse : **10 minutes** au palier 1, **+5 minutes par palier** de la ressource
  (30 min au palier 5 ; palier 1 = niveaux 1–6, 2 = 7–12, 3 = 13–20, 4 = 21–30, 5 = 31+ ; corrigé le
  11/11/2026, le code comptait par niveau), raccourcie par les bonus d'instance. La récolte elle-même suit les règles de
  la carte (temps de récolte, compétences Abondance, Œil exercé et Célérité, ressource rare).
- **Interface de disposition** : une **vue d'ensemble de l'instance** (la carte vue de haut) et la
  **liste des ressources disponibles** ; le joueur pose chaque ressource sur un emplacement libre
  (une céréale par sillon pour l'agriculteur, un filon par paroi pour le mineur, un banc de poissons
  par coin de l'étang), dans la limite du **nombre d'emplacements** que sa réputation lui donne et
  des **ressources débloquées**.
- **Ressources débloquées par la maîtrise** : chaque ressource se débloque pour l'instance en y
  investissant des **points de maîtrise du métier** (§ 10.2), **sans condition de palier** : 1 point
  par ressource, davantage pour les ressources des paliers élevés (1 point jusqu'au palier 8,
  2 jusqu'au palier 22, 3 au-delà). Ces points sont pris sur ceux des compétences (Abondance, Œil
  exercé, Célérité) : choisir entre récolter mieux partout et cultiver plus varié chez soi. Elle s'ouvre au panneau du Cadastre (prévisualiser avant d'entrer) et
  dans l'instance. Changer la ressource d'un emplacement remet sa pousse à zéro.
- **Taille de la carte** : une carte de taille normale, avec une **zone exploitable** fixe
  (sillons, plates-bandes, berges, parois) plus grande que le nombre d'emplacements du maître : le
  joueur choisit **où** il plante, pas seulement **quoi**. Pas de monstres dans l'instance.
- **Ce que donne la réputation** (chiffres validés, à équilibrer pendant les tests) :

| Réputation | Emplacements | Bonus d'instance |
|---|---|---|
| Ouverture (2 500) | 10 | aucun |
| Vétéran (13 000) | 15 | +10 % de quantité récoltée |
| Maître (29 000) | 25 | +25 % de quantité, pousse −15 %, récolte −10 % de temps |
| Légende (61 000) | 40 | +50 % de quantité, pousse −30 %, récolte −20 % de temps, +0,5 % de rare |

- **Bonus d'instance** : ils ne valent **que dans l'instance** et s'ajoutent aux compétences du
  métier ; la récolte sauvage reste la source normale des ressources, et celle de la carte reste
  ouverte à tous dès le départ (§ 10.2) : l'instance est un confort de production régulière, pas un
  passage obligé.
- **Progression** : récolter dans l'instance rapporte **la moitié** de la réputation et de la
  pratique d'une récolte sauvage, pour que la progression vienne surtout du monde.
- **Engrais** (lien avec l'éleveur, plus tard) : le fumier posé sur un emplacement raccourcit sa
  pousse de moitié.
- **Pas de visiteurs** : l'instance personnelle reste privée, personne d'autre n'y entre (l'instance
  partagée, c'est celle des exploitants de guilde). En solo, l'instance suit le modèle de
  la maison du joueur ; en ligne, c'est une `MapInstance` propre au personnage, hors du havre de paix
  des actes I et II (§ 13.2).
- **Exploitants de guilde** (§ 13.7) : la guilde d'exploitants a des **instances de guilde** sur le
  même modèle, une par métier de récolte, dont les emplacements et les bonus suivent la **réputation
  d'exploitants** de la guilde (plus grandes et plus généreuses que les instances personnelles) ; les
  officiers disposent les ressources et **choisissent qui peut y récolter** ; chacun garde **toute**
  sa récolte, et la guilde gagne en plus des ressources par les **compteurs de ressources de
  guilde** (§ 13.7).

**Décisions (validées par l'auteur le 03/11/2026)** :

1. **Métiers qui ont une instance** : les cinq métiers de récolte ; pas l'artisanat ; l'enclos de
   l'éleveur plus tard sur le même modèle.
2. **Ouverture** : à 2 500 de réputation du métier, avec 10 emplacements ; chaque ressource se
   débloque par des points de maîtrise du métier, sans condition de palier.
3. **Croissance et temps simulé** : 10 min au palier 1, +5 min par palier ; une ressource mûre attend
   sans cumul (au plus une récolte par emplacement en revenant).
4. **Semences** : aucune, la ressource repousse seule ; les sous-produits « semences » (glands et
   pousses, alevins) disparaissent.
5. **Changer la disposition** : libre hors combat, l'emplacement changé repart de zéro.
6. **Carte des instances** : le Cadastre près de Hautepierre, puis une par capitale ; un panneau par
   métier.
7. **Taille de la carte** : carte normale, zone exploitable plus grande que le maximum d'emplacements.
8. **Emplacements et bonus** : le tableau ci-dessus (à équilibrer pendant les tests).
9. **Gains dans l'instance** : la moitié de ceux d'une récolte sauvage.
10. **Visiteurs** : aucun dans l'instance personnelle.
11. **Propriété** : par personnage.
12. **Exploitants de guilde** : instances de guilde sur le même modèle ; les officiers choisissent
    qui récolte ; 5 % des ressources au coffre (1 sur 20 par ressource, rares exemptées).

**Codé le 11/11/2026 sur `dev`** (`core/jobs/plots.gd`, commandes `debloquer` et `disposer`, protocole v17) : le
**Cadastre** (`hautepierre_0_0`, au nord des Champs de l'Ouest) avec Maître Tamponnet, notaire, et un commis par
métier qui fait entrer à 2 500 de réputation ; cinq cartes d'instance (`instance_champ`, `_jardin`, `_etang`,
`_bosquet`, `_mine`, 42 à 48 emplacements chacune, champ `emplacements`), un huissier pour sortir ; carte personnelle
par joueur, refaite à chaque entrée d'après l'état gardé dans le métier du personnage (pousse comptée à l'horloge
réelle). Fenêtre des métiers (J) : double-clic sur une ressource pour la débloquer, bouton **Instance** pour la
disposition (emplacements vus de haut, clic pour poser la ressource choisie, ou « Retirer »). La **Main verte** des
outils raccourcit la pousse (−20 % pour une ligne pleine, avec le bonus d'instance, 90 % au plus). Restent l'engrais,
les instances de guilde et un Cadastre par capitale ; dessins et cartes provisoires.

#### Forgeron

**Armes** (toutes : épées, haches, marteaux, bâtons, arcs, sceptres…) et **armures**. Une pièce
d'armure est un équipement comme les autres (décision de l'auteur, 23/10/2026) : elle prend un
emplacement existant (§ 9.1), il n'y a pas d'emplacement de plus. Le partage avec le Costumier se
fait par la **matière** : le métal au Forgeron, le tissu et le cuir au Costumier.

| Emplacement | Forgeron (métal) | Costumier (tissu, cuir) |
|---|---|---|
| Coiffe | heaume, casque, bassinet | chapeau, bonnet, capuche |
| Cape | plastron, cotte de mailles, cuirasse | cape, manteau, pèlerine |
| Ceinture | ceinturon riveté, tassette | ceinture, écharpe, cordelière |
| Bottes | solerets, grèves | bottes, sandales, chaussons |
| Main gauche (long terme) | bouclier, écu, targe | — |

- Les deux métiers couvrent donc les mêmes emplacements, avec des recettes et des noms différents.
  Piste de différence de profil (à équilibrer) : le métal penche vers la Vitalité et les
  résistances, le tissu et le cuir vers les caractéristiques, la Sagesse et l'Initiative ; aucune
  règle n'interdit une ligne à l'un ou à l'autre.
- Une pièce d'armure se voit sur le personnage comme la pièce qu'elle remplace (heaume à la place
  du chapeau, plastron à la place de la cape, § 9.2).

- En plus : **outils de récolte** (tous les métiers) et **lingots**.
- **Codé le 16/12/2026** (demande de l'auteur, `Forge.JOBS`, `Forge.job_of`, `tests/core/test_forge.gd`) : à l'enclume,
  le Forgeron ne fait plus que les armes, les outils et l'armure en métal (types `coiffe_metal`, `cape_metal`,
  `ceinture_metal`, `bottes_metal`, minerai obligatoire : heaume, plastron, ceinture de mailles, solerets) ; le Costumier
  et le Joaillier ont leur réputation, leurs paliers de lecture des ressources et leurs points de maîtrise (Précision).
  Une icône d'objet par matière (métal, cuir, tissu) pour chaque pièce d'armure ; liste des types de l'enclume rangée par
  métier. Plans du Heaume d'argent et du Casque cabossé passés en métal (un minerai à la place du lin). Les pièces
  forgées avant gardent leur réputation au Forgeron. Pas encore de bouclier ni de lingots.
- **Chef-d'œuvre** : armes, pièces d'armure de métal et boucliers (question ouverte de § 10.4 sur les armes, qui sont des
  sorts : piste, les dégâts de base suivent le niveau, le score sert aux lignes de statistiques).

#### Costumier (nouveau)

Tous les équipements qui ne sont **ni armes, ni armures, ni bijoux** : **coiffes, capes, ceintures,
bottes** en tissu et en cuir (les versions de métal sont au Forgeron, tableau plus haut), et plus tard les emplacements de cosmétique. Matières : **toiles** (lin, coton, chanvre),
**cuirs et fourrures** (peaux de monstres), **soie** (fil de tisseuse de brume), **plumes**
(corbacs), **teintures** (écorces, sève, fleurs).

- Fabrique aussi les **licols** (apprivoisement) et les **selles** (montures) de l'Éleveur.
- **Apparences** (piste) : coiffe et cape se voient sur le personnage (§ 9.2) ; le Costumier peut
  coudre une apparence (sans statistiques) à poser par-dessus une pièce. Le ton : « haute couture
  héroïque », où les elfes jugent tout le monde.
- **Chef-d'œuvre** : coiffes, capes, ceintures, bottes (en tissu et en cuir).
- **Codé le 16/12/2026** à l'enclume de la maison (comme le Forgeron) : coiffe, cape, ceinture et bottes, chacune en
  tissu ou en cuir (types `coiffe` / `coiffe_cuir`, `cape` / `cape_cuir`, `ceinture_tissu` / `ceinture`, `bottes_tissu` /
  `bottes`). Licols, selles, apparences et toiles : pas encore.

#### Joaillier (nouveau)

**Anneaux** et **amulettes**. Matières : métaux précieux (cuivre, étain, argent, or de pacotille,
cristal de brume), **gemmes** (mineur, taillées à l'atelier), **perles** et coquillages (pêcheur),
crocs et yeux de monstres.

- La **gemme** porte l'élément : un anneau de Flamme demande un rubis taillé, ce qui suit la règle
  des ressources élémentaires de § 10.4.
- **Sertissage** (piste, après le Chef-d'œuvre) : ajouter une gemme sur un bijou déjà fait pour une
  petite ligne en plus, une fois par bijou.
- Les **Reliques** (bagues légendaires, § 3.3) ne se fabriquent pas.
- **Chef-d'œuvre** : anneaux et amulettes.
- **Codé le 16/12/2026** à l'enclume de la maison : anneaux et amulettes (minerai obligatoire). Gemmes, perles,
  sertissage et clés de donjon : pas encore (la clé de la grange reste au Forgeron).

#### Boulanger (nouveau)

**Pains** : surtout du **regain de vie** et des **bonus de caractéristiques temporaires** (§ 10.4).
Ingrédients : **farines** (céréales de l'agriculteur, une par caractéristique), **poissons** pour
les tourtes, et des ingrédients obligatoires : **eau** (puits gratuit en ville), **sel** (sel gemme du
mineur ou marchand), **levure** (marchand, ou sève fermentée du bûcheron).

- **Hors combat seulement**, depuis la barre d'objets (§ 14.3). Le regain rend des PV tout de suite
  (le pain de base : 20 PV ; les tourtes : beaucoup plus).
- Un **bonus de pain** dure un **nombre de combats** (de 1 à 5) ; un seul **repas** actif à la
  fois : manger un autre pain fortifiant remplace le précédent.
- Recettes classiques jusqu'au niveau 100, puis **Chef-d'œuvre** (exemple du pain fortifiant majeur,
  § 10.4).

#### Maître des potions (nouveau)

**Potions** : ce que le pain ne fait pas. Ingrédients : **plantes** de l'herboriste (une par effet,
tableau plus haut), **fioles** (achetées aux marchands : un des puits à brumes du jeu), **sève**,
**huiles de poisson**, ressources de monstres (champignons des morilles, venin, ailes).

- **Bonus de combat** pour un nombre de combats : Sagesse, Prospection, Initiative, Dommages, Soins,
  critiques, **résistances par élément** (huiles de poisson, edelweiss). Un seul **élixir** actif à
  la fois, cumulable avec un repas du Boulanger : deux familles de bonus, pas plus.
- **Utilitaires** : *potion de rappel* (retour à la dernière Pierre de Passage touchée), *potion
  d'application* (+réputation et maîtrise de métier pendant une heure). Les *potions d'oubli*
  (caractéristiques, métier) disparaissent avec la refonte du § 4.5 : on ne réinitialise plus, on
  gagne de nouveaux points.
- **En combat** : pas pendant l'alpha (piste : une potion de soin par combat, 2 PA, depuis la barre
  de sorts) ; à décider quand les potions existeront.
- **Chef-d'œuvre** : même principe que le Boulanger (score par effet, niveau = score / 5).

#### Éleveur de montures (nouveau)

On **apprivoise des monstres du jeu** qui peuvent porter un cavalier, et on les élève. Ils vont dans
l'emplacement **Familier / monture** (§ 9.1). Texte mis à jour le 15/11/2026 pour la refonte sans niveaux
(§ 4.5) : paliers de réputation de l'éleveur (Inconnu à Légende, table commune), paliers 1 à 5 des
monstres, plus de Sagesse.

**Espèces** (pas tous les monstres : seulement ceux qui peuvent porter, demande de l'auteur ; liste
réduite le 15/11/2026 à quatre monstres, chacun lié à **un élément unique**, celui qui domine dans sa zone, validé le 15/11/2026) :

| Monstre (famille) | Zone | Palier d'éleveur | Élément de la monture |
|---|---|---|---|
| Loup des collines | Brumerive | Inconnu | Tempête |
| Cerf enchanté | Sylvebrume | Inconnu | Givre |
| Grouilleur (mille-pattes) | Crasse-Roc | Inconnu | Flamme (« on n'arrête pas de lui acheter des bottes ») |
| Olifant de guerre | Hautepierre | Vétéran | Acier (Hautepierre est mélangée ; énorme, lent à monter) |

**Ampas** (demande de l'auteur, 15/11/2026) : créatures **bipèdes ailées** (allure d'autruche),
aux **plumes colorées** et à la **tête proche de celle d'un aigle**. Elles vivent dans les **Grandes
Plaines**, zone commune à toutes les races comme Hautepierre (§ 3.5). **8 ampas** servent de monture,
chacune aux plumes de la couleur de son nom ; la couleur fixe le bonus donné au cavalier, offensif ou
défensif selon la **nature** de la monture (voir « Monture » plus bas ; « Force » corrigé en « Acier » le
16/11/2026) :

| Ampa | Plumes | Éléments | Nature offensive | Nature défensive |
|---|---|---|---|---|
| Brun | brunes | Flamme + Tempête | Intelligence + Agilité | Résistances Flamme + Tempête |
| Ocre | ocre | Flamme + Acier | Intelligence + Force | Résistances Flamme + Acier |
| Roux | rousses | Flamme + Givre | Intelligence + Perception | Résistances Flamme + Givre |
| Cramoisi | cramoisies | Acier + Givre | Force + Perception | Résistances Acier + Givre |
| Stratos | bleues | Acier + Tempête | Force + Agilité | Résistances Acier + Tempête |
| Empire | vertes | Tempête + Givre | Agilité + Perception | Résistances Tempête + Givre |
| Onyx | noires | PM (gardé dans les deux natures) | + Dommages spectraux % | + Réduction de dommages % |
| Cristal | cristallines | PA (gardé dans les deux natures) | + Dommages dévastateurs % | + Épines % |

**Onyx et Cristal** (précisé le 16/11/2026) sont deux types d'ampas à part entière, eux aussi des
Grandes Plaines, mais **plus difficiles à trouver** : moins nombreux et plus longs à réapparaître que
les autres. Valeurs des bonus, palier d'éleveur requis et apprivoisement : **à définir**.

**Ampas dans le jeu** (24/11/2026, lot 1 de `docs/design/elevage/etapes.md`, `docs/design/grandes_plaines/ampas.py`) :
les 8 ampas et leur élite (« Grand ampa ») vivent sur les 15 cartes de steppe ; pixel art de l'auteur (`assets/ampa/`, planches
`art/sprites/ampa_<couleur>.png`, 24/11/2026) recolorié par
ses plumes. Valeurs provisoires : palier 2 (Onyx et Cristal palier 3, un ou deux groupes seulement, réapparition 5 à 8 min),
un sort par élément de la couleur (Plumes ardentes Flamme, Battement d'ailes Tempête, Coup de bec Acier, Cri glacé Givre ;
Onyx : Course folle +2 PM, Cristal : Plumage scintillant +2 PA) ; butin : une plume par couleur, qui donne à la forge
+1 % de résistance à chacun de ses deux éléments (demande de l'auteur, ex. brun : résistances Flamme et Tempête) ; Onyx en dommages spectraux, Cristal en dévastateurs ; zone de forge Hautepierre.
Deux ressources de plus par ampa (demande de l'auteur, 25/11/2026), hors boutique : **bec d'ampa** (rare, 10 %, 30 % sur
l'élite) aux caractéristiques de ses deux éléments (+6 chacune, ex. brun : Intelligence, Agilité), dégâts spectraux fixes
(Onyx) ou dévastateurs fixes (Cristal) ; **cœur d'ampa** (légendaire, 0,5 %, 1 % sur l'élite) aux dommages de ses deux
éléments (+3 chacun, valeur fixe provisoire), PM (Onyx) ou PA (Cristal). Les légendaires ne comptent pas dans la règle
« PA et PM très rares » des ressources de monstres (test de la forge). Pas encore apprivoisables (lot 3).

**Métier d'Éleveur dans le jeu** (24/11/2026, lot 2) : `data/metiers/eleveur.json` (artisanat), compétences propres
Apprivoisement (+5 % de chances par rang) et Dressage (−10 % de temps à l'enclos par rang), valeurs provisoires et sans
effet tant que les lots 3 et 4 ne sont pas faits ; Maître Plumard, éleveur et marchand, aux Courses d'Ampas ; objet
`licol` vendu par tous les marchands en attendant le Costumier.

**Apprivoiser dans le jeu** (25/11/2026, lot 3, valeurs provisoires) : porter un licol donne le sort *Apprivoiser* (3 PA,
au contact, `data/sorts/apprivoiser.json`, effet `apprivoiser`). Il ne vise que le **dernier ennemi debout**, à **moins de
25 % de ses PV**, d'une espèce apprivoisable (champ `monture` du monstre : les 8 ampas, jamais une élite ni un boss).
Chance : **50 % − 10 par palier du monstre au-dessus du 1er, + 10 par palier d'éleveur, + la compétence Apprivoisement**
(5 % par rang), de 5 à 95 % (`Combat.tame_chance` ; un ampa de palier 2 : 40 % pour un éleveur Inconnu). Raté : les PA sont
perdus, le licol reste. Réussi : le monstre quitte le combat (victoire **sans son butin** ni ses brumes), le licol devient
une **monture sauvage** (objet `monture_sauvage`, champ `monture` de l'entrée d'inventaire : espèce, robe, sexe, docilité
de 1 à 100), et l'éleveur gagne de la réputation (25 × le facteur de difficulté du palier, comme la récolte). Événement
`apprivoisement`, protocole v27 ; `tests/core/test_apprivoisement.gd`.

**L'enclos dans le jeu** (01/12/2026, lot 4, valeurs provisoires) : Gaspard, garçon d'enclos des Courses d'Ampas (PNJ à
`enclos`), ouvre la fenêtre de l'enclos (`Paddock`, `core/jobs/paddock.gd`, état dans le métier d'éleveur du personnage,
privé comme une instance de métier). On y dépose une **monture sauvage**, qui se dresse en **temps réel** (le temps passé
hors ligne compte) : **1 h à docilité 100, 2 h à docilité 0**, moins **10 % par objet d'élevage posé** (mangeoire,
abreuvoir, brosse, épouvantail : vendus par les marchands, posés une fois pour toutes) et la compétence Dressage (10 % par
rang), 90 % au plus. **2 places**, une de plus par palier d'éleveur. Une monture sortie à temps devient une **monture
dressée** (objet `monture`, même champ `monture`), avec **2 fumiers** et 50 de réputation d'éleveur (× le facteur de
difficulté) ; sortie trop tôt, elle ressort sauvage et son dressage est perdu. Le **fumier**, posé sur une ressource qui
pousse dans une instance de métier (fenêtre des métiers, bouton Instance), **divise par 2 la pousse restante**. Commande
`enclos`, événement `etat_enclos`, protocole v29 ; `tests/core/test_enclos.gd`, capture `docs/captures/elevage/enclos.png`.
Icônes des nouveaux objets provisoires (celle du licol).

**La monture dans le jeu** (01/12/2026, lots 5 et 6, valeurs provisoires ; `Mount`, `core/items/mount.gd`) : la monture
dressée se porte à l'emplacement **Monture** de l'inventaire ; son état est dans le champ `monture` de son entrée (nature,
points, énergie en plus). Bouton « Monture… » de l'inventaire : fenêtre de la monture (espèce, robe, éléments, nature, palier,
points, énergie, bonus) ; la **nature** (offensive ou défensive) se choisit au palier 0, une fois pour toutes (commande
`nature_monture`). Bonus au palier 5, partagé entre ses éléments : **80 points de caractéristique** (offensive : Flamme →
Intelligence, Tempête → Agilité, Givre → Perception, Acier → Force) ou **20 % de résistance** (défensive) ; Onyx : 1 PM et
10 % de dégâts spectraux (offensive) ou 10 de réduction de dégâts (défensive, fixe faute de réduction en %) ; Cristal : 1 PA
et 10 % de dégâts dévastateurs ou 10 % d'épines. Paliers à **100, 300, 600, 1 000 et 1 500 points** (20 à 100 % du bonus ;
PA et PM à partir de 60 %). Portée pendant un combat : **−5 d'énergie** (100 au plein ; à 0, plus de bonus ; Gaspard la
nourrit au plein s'il a une mangeoire posée) et, si le combat est gagné, **2 points par palier de monstre vaincu**, plus rien
au palier 5. Le bonus est rangé dans les `jets` de l'entrée (`Mount.refresh`) et compte comme un équipement. Hors combat, on
court à × 1,8 au lieu de × 1,4 (`MapView.RUN_FACTOR_MOUNT`) ; une petite icône près du personnage en attendant les dessins
du cavalier. **Montures-monstres** (lot 6) : loup des collines (Tempête), cerf enchanté (Givre), grouilleur (Flamme) et
olifant de guerre (Acier, palier d'éleveur **Vétéran** : `palier_eleveur` du champ `monture`, raison `palier_eleveur`).
Protocole v31 ; `tests/core/test_monture.gd`, captures `docs/captures/elevage/monture.png` et `monture_carte.png`.

Exclus : les créatures qui parlent ou se croient des personnes (trolls, gobelins, épouvantails,
arbres vivants, morilles), et celles trop petites (rats, vampipistrelles, corbacs). Chaque camp a
une monture de départ, dans sa zone.

- **Apprivoisement** : il faut un **licol** (Costumier, ou l'atelier de l'éleveur) dans
  l'inventaire. En combat contre un monstre de l'espèce, quand il est le **dernier ennemi** et sous
  **25 % de ses PV**, le sort *Apprivoiser* (3 PA, au contact) le capture avec une chance qui monte
  avec le palier de réputation d'éleveur (et sa maîtrise d'apprivoisement) et baisse avec le palier du
  monstre ; en cas de succès, le monstre quitte
  le combat (victoire, sans butin de ce monstre) et devient une **monture sauvage** envoyée à
  l'enclos. Les élites et mini-boss ne s'apprivoisent pas.
- **Enclos** : une **instance de métier** de plus (même modèle que le champ), avec des **objets
  d'élevage** fabriqués par les métiers : mangeoire (céréales ou poissons selon l'espèce), abreuvoir,
  brosse, et un épouvantail « motivant » qui fait progresser la docilité. Une monture sauvage doit
  être **dressée** à l'enclos (temps réel, comme les plantes) avant d'être montée.
- **Monture** : c'est un **équipement**, équipé depuis l'inventaire (emplacement Familier / monture).
  Une **interface de monture** dédiée montre la monture équipée et permet de la gérer (précisé le 16/11/2026) :
  - **Nature** : tant que la monture est au **palier 0** (avant tout point de maîtrise), le joueur choisit
    sa nature, **offensive** (caractéristiques, ou dommages % pour Onyx et Cristal) ou **défensive**
    (résistances, ou réduction / épines % pour Onyx et Cristal) ; un seul choix par monture, irréversible.
  - **Maîtrise** : ni niveau ni réputation ; la monture gagne ses **propres points de maîtrise** (rien
    n'est pris au cavalier), **seulement quand elle est chevauchée en combat**, selon le nombre de
    monstres combattus et leur palier (barème à définir). Ces points se cumulent comme de
    l'expérience : ils ne se répartissent pas, à la différence des points de maîtrise des classes.
  - **Paliers** : 5 paliers de maîtrise, qui débloquent 20, 40, 60, 80 puis 100 % du bonus total ;
    au palier 5, la monture ne gagne plus de points. Valeurs du bonus total et seuils : à définir.
  - **Énergie** : elle baisse à chaque combat et se recharge à la mangeoire ; à 0, la monture ne donne
    plus de bonus (elle boude).
  - Hors combat, monté, on se déplace plus vite (course × 1,8 au lieu de × 1,4) ; en combat, le cavalier
    reste un seul combattant (la monture ne joue pas).
- **Robes** : chaque monture a une couleur tirée parmi celles de l'espèce (recoloration des dessins
  `.svgt`, sans dessin de plus) ; certaines robes sont rares.
- **Reproduction** : deux montures adultes de la même espèce (mâle et femelle) à l'enclos donnent
  un petit, qui hérite de la robe et d'une partie des bonus de ses parents ; nombre de portées
  limité par monture. C'est la principale source de réputation du métier avec l'apprivoisement et le dressage.
- **Fumier** : les montures à l'enclos en produisent ; c'est l'**engrais** des instances de métier (lien avec
  les métiers de récolte, et ressort parodique assumé).
- **Chef-d'œuvre de l'éleveur** (compétence débloquée au palier Maître, comme les autres chefs-d'œuvre, § 10.4) : une **lignée de maître** : pour un petit à naître,
  l'éleveur choisit ses bonus dans un budget de score (barème de § 10.4), au lieu du tirage ; le
  petit porte le nom de l'élevage (« de l'élevage de [pseudo] »).

#### Ordre de production proposé

1. **Agriculteur et Boulanger** : les plus simples, ils remplissent la barre d'objets hors combat.
2. **Herboriste et Maître des potions** : potions de bonus et utilitaires (rappel, oubli).
3. **Costumier et Joaillier** : reprennent les recettes de bijoux, ceintures et bottes du Forgeron (fait le 16/12/2026).
4. **Pêcheur** : coins de pêche, tourtes et huiles.
5. **Instances de métier** : champ, jardin, bosquet, étang, mine, débloqués par la réputation.
6. **Éleveur et montures** : apprivoisement, enclos, emplacement monture.
7. **Chef-d'œuvre** pour tous les métiers d'artisanat (§ 10.4).

**Questions ouvertes** : potions utilisables en combat ; noms des maîtres d'atelier ; part des recettes du Forgeron
qui passe au Costumier et au Joaillier ; montures échangeables entre joueurs (multi).

### 10.4 Objets personnalisés (long terme, idée de l'auteur)

Les artisans de haut niveau (métier d'artisanat proche du niveau 100, le maximum actuel) peuvent
**créer leurs propres objets** : ils choisissent l'emplacement, le niveau et les lignes de
statistiques, dans des limites fixées par un **score**, et le coût de fabrication découle des
statistiques choisies. Rien n'est codé ; toutes les valeurs ci-dessous sont des **pistes à équilibrer**.

**Forge personnalisée (codée le 02/11/2026, demande de l'auteur ; chiffres à équilibrer)** : la piste
« presque aucun objet prédéfini » plus bas est tranchée pour l'alpha : **seules les panoplies**
restent prédéfinies (vendues par les marchands) ; les 91 autres équipements (trophées de boss
compris) et les recettes du forgeron sont supprimés, tout le reste se forge.

- **Enclume** dans chaque maison de joueur ; les forgerons (Célébrimbert, Krogma, Aelthar et celui
  de Hautepierre) disent où elle est et, si le joueur accepte, expliquent la forge.
- **Type d'objet** d'abord : coiffe, cape, amulette, anneau, ceinture, bottes, et six formes
  d'armes (épée Acier, arc Tempête, bâton Givre, dague Impie, masse Sacré, sceptre Flamme ; dégâts
  de base × (1 + 0,4 × (palier − 1)), palier 1 à 5 (11/11/2026) ; **élément d'attaque** : celui de la caractéristique
  élémentaire la plus forte de l'arme, Force Acier, Intelligence Flamme, Perception Givre, Agilité
  Tempête, celui de la forme à égalité ou sans ligne élémentaire ; **Sacré** si Force et Intelligence,
  **Impie** si Agilité et Perception sont toutes deux à 10 % au plus de la plus forte ; demande de
  l'auteur du 03/11/2026).
  **Matières obligatoires** : tissu (coiffe, cape), cuir
  (ceinture, bottes), minerai (anneau, amulette), minerai et bois (armes). **8 ressources différentes
  au plus** (les 8 cases de la recette, demande de l'auteur du 03/11/2026 ; quantité de chacune libre,
  bornée par le plafond des lignes).
- **Ressources de monstres** : chacune a un **palier** de 1 à 5 (celui du plus faible monstre qui la lâche ; depuis le 11/11/2026, matières récoltées comprises, ancien niveau converti par la table des monstres, § 8.1)
  et **une caractéristique**, répartie par tourniquet pondéré : élémentaires à égalité (7 chacune),
  Vitalité 5, Initiative 4, Prospection 2, Dommages 2, Critique 1 ; **PA** (corne du Balourd,
  fragment de cendre), **PM** (soie de la Mère-Toile), **Portée** (éclat de cendre) : toujours 1,
  une ligne au plus par objet. Valeur : max(1, arrondi(palier × poids)) (11/11/2026, avant : (1 + niveau / 8) × poids), **× 3 pour une ressource rare** quel que soit son
  palier (sauf PA, PM et Portée ; demande de l'auteur du 04/11/2026), poids (points de la caractéristique
  pour un point de score) 1 pour les
  élémentaires, 4 Vitalité, 10 Initiative, 0,34 Prospection et Dommages, 0,1 Critique (d'après le
  score plus bas). **Matières récoltées orientées** (demandes de l'auteur du 03/11/2026,
  `docs/design/forge/matieres.py`) : minerais et bois communs donnent une caractéristique élémentaire
  (les quatre par matière), pour choisir sa matière selon l'objet voulu ; les **minerais rares** donnent
  les **dommages de l'élément** de leur minerai (vert-de-gris : Dommages Flamme, comme le cuivre est
  Intelligence), les **bois rares** la **résistance** de cet élément (en %) ; le **chanvre** donne
  l'Initiative, le **lin** la Prospection, leurs rares **+1 Portée** ; les tissus de monstres sont
  élémentaires (fil de brume : Perception), la soie de la Mère-Toile garde ses PM. Nouvelles lignes
  d'équipement : **Dommages Acier, Flamme, Givre, Tempête** (ajoutés aux dégâts de l'élément ; Sacré et
  Impie : la moyenne de leurs deux éléments ; 0,5 point par point de score, 50 par ligne) et **%
  Résistance** aux mêmes éléments (8 points de score par %, poids 0,125, donc 12 % au plus par ligne). Quelques ressources de monstres ont une matière (peaux, cuir et ailes : cuir) ;
  le **tissu** ne vient que de la récolte (lin, chanvre) : poils, paille, fils, soie et plumes gardent leur
  caractéristique de forge mais ne sont plus du tissu (les plans de coiffe et de cape prennent un lin ou un
  chanvre). **Résistance d'équipement des joueurs plafonnée à 60 %** par élément (`Fighter.MAX_RESISTANCE`) ;
  les monstres et les effets de combat n'ont pas ce plafond.
- **Limites** (demande de l'auteur, 02/11/2026) : **100 points de score par ligne** au plus, plafond qui découle du poids (100 Force,
  400 Vitalité, 1 000 Initiative, 34 Prospection ou Dommages, 10 Critique, 12 % de résistance ; 1 PA, PM ou Portée ;
  **selon le palier de forge** (demande de l'auteur du 07/11/2026, `Forge.tier` : palier de réputation de forgeron,
  Apprenti 1 à Légende 5, Inconnu compté 1) : **20 points de score par ligne et 160 par objet par palier** (palier 1 : 160 et 20,
  2 : 320 et 40, 3 : 480 et 60, 4 : 640 et 80, 5 : 800 et 100 ; le total découle des 8 lignes). Une caractéristique dont un
  point coûte plus que le plafond d'une ligne est **perdue** avant son palier : **PA** (100 points de score) au palier 5,
  **PM** (80) au palier 4, **Portée** (60) au palier 3 (`Forge.FIXED_STATS`) : l'enclume l'annonce en rouge, case comprise (« ATTENTION, perdu si vous forgez : Corne du Balourd ×1
  ne donnera rien… », même pour une caractéristique encore cachée, sans la nommer ; demande de l'auteur du 07/11/2026) ; les ressources en trop sont perdues, sans refus :
  les joueurs apprennent de leurs erreurs, demande de l'auteur du 04/11/2026) et
  **8 lignes par objet** au plus (forge refusée au-delà, `trop_de_lignes`). Les **essences** (infusion, plus bas) ajoutent des
  lignes exotiques, elles aussi plafonnées à 100 points de score. Une ressource de haut palier peut donner
  **plusieurs caractéristiques** (`caracteristique` en liste, chacune à sa valeur pleine ; par exemple
  Intelligence et Force pour une ressource liée au Sacré) : prévu dans le code, aucune ressource n'en a
  encore.
- **Aperçu** avant de forger : lignes et **jets possibles** (75 % à 100 % du total), palier (moyenne
  des paliers des ressources), **nom proposé** que le joueur change avec des listes de mots (nom du
  type, puis trois mots clés au plus : adjectifs tirés des lignes, accordés en genre et en nombre, ou mots de famille
  et de zone, voir les panoplies plus bas). L'objet sort
  avec ses jets tirés au hasard, son nom, et **« Créé par <pseudo> »** à la place du texte d'ambiance.
- **Réputation d'artisan** : sans avoir jamais forgé, les caractéristiques des ressources sont
  **cachées** ; ensuite elles se lisent jusqu'au palier égal au niveau équivalent de la réputation de
  forgeron (`Progression.equivalent_level`, 1 280 de réputation pour le palier 8). La compétence
  **Précision** relève le plancher des jets (§ 10.2). **Réputation de forgeron** (13/11/2026, demande de l'auteur) :
  2 par palier de chaque ressource utilisée, au moins 25 × palier de l'objet, × 0,5 sous son palier de forgeron, × 0,75 à
  son palier et × 0,25 au-dessus (caractéristiques cachées ; gain divisé par 2 pour les tests, à équilibrer ensuite) : forger ce qu'on maîtrise rapporte le plus
  (`Forge.reputation_factor`, aperçu `reputation`). Une amulette de 60 ressources de palier 1 rapporte 90 à un forgeron
  de palier 1 (99 pour un Humain).
- **Fenêtre de l'enclume** (03/11/2026, demande de l'auteur) : à gauche le sac en icônes (ressources de
  forge et plans) ; un clic gauche ou un glisser pose une ressource dans les **8 cases de la recette**,
  en bas au centre (la molette ne fait rien) ; au centre le type, l'aperçu et le nom ; à droite
  l'**objet forgé et ses jets obtenus** (avec leurs plages). Les adjectifs du nom sont proposés même
  pour les caractéristiques cachées : ils laissent deviner à peu près ce que l'objet donnera.
- **Patron** (03/11/2026, demande de l'auteur) : une **9e case** reçoit une **feuille de papier** (faite
  plus tard par l'agriculteur ; vendue par les marchands en attendant). L'objet forgé sort avec son
  **« Patron de <nom> »**, qui note les ressources, les jets obtenus (et leurs plages) et les effets
  (attaque d'une arme). Cliquer un patron à l'enclume remplit la recette (le nom reste à choisir).
  **Ctrl + clic** : toute la quantité d'une ressource dans la recette, ou toute celle d'une case retirée.
- **Caractéristiques détaillées** (à droite de la fiche du personnage, toujours affichées depuis le 13/11/2026, façon Dofus Rétro) : PV,
  PA, PM, Initiative, Prospection, Portée, Critique, Dommages, et par élément la puissance (% de dégâts),
  les dommages et la résistance.
- **Plans** (objets de type « recette », gardés dans le sac) : type, ressources et nom d'avance, tout
  visible. Les 25 quêtes qui donnaient un objet supprimé donnent son plan ; les marchands en vendent
  11 (35 brumes). Les recettes ne sont pas obligatoires.
- **Plus tard** : un **maître par catégorie d'équipement** qui donne des plans par des quêtes :
  armurier (armes et armures), tailleur (tissus : capes, coiffes), cordonnier (cuirs : bottes,
  ceintures)…

**Panoplies d'objets forgés** (conception de l'auteur du 09/11/2026, **codée le 11/11/2026 sur `dev`**) : les mots du nom d'un objet forgé deviennent des **mots clés** qui donnent des bonus de
panoplie, de **2 à 7 pièces** comme les panoplies prédéfinies (§ 9.3), l'**arme comprise**.

- **Deux sortes de mots tirés des monstres** (simplifié par l'auteur le 09/11/2026 : plus de
  sous-type ni d'espèce) :
  - **famille** (le monstre et son élite) : un mot et un bonus par famille, « de Loup » pour le loup des
    collines. Deux monstres qui doivent avoir des bonus différents sont deux familles, même s'ils se
    ressemblent : le loup cendreux devient la famille « Loup des cendres » (Flamme et Résistance Flamme
    par exemple), à côté de « Loup » (Perception et Initiative par exemple) ;
  - **zone** où vit la famille : « de Brumerive ».
  - Les **donjons** comptent comme une zone et leurs **boss** comme une famille ; les monstres
    exclusifs d'une **zone de chasse** de guilde (§ 13.7) ont aussi leurs mots et leur bonus.
- **Une ressource n'appartient qu'à une famille** : les ressources lâchées par plusieurs familles sont
  identifiées et séparées (« croc de loup » → « croc de loup » et « croc de loup des cendres »), pour
  qu'aucune n'ait deux familles ou deux zones.
- **Ressources obligatoires** (tissu, cuir, minerai, bois) : elles ne comptent **que pour la statistique
  qu'elles donnent**, jamais pour un mot de famille ou de zone (elles seront récoltables partout, et
  aussi dans les instances de récolte, § 10.3).
- **Mot proposé à la majorité** : un mot de famille ou de zone n'est proposé que si **au moins la moitié
  des ressources** de la recette en relèvent ; par exemple, pour un objet à 4 cases, au moins 2
  ressources de Brumerive ou de loup. La majorité se compte en **cases** de la recette, pas en
  quantités (validé le 09/11/2026). Les obligatoires ne comptent pas parmi ces ressources.
- **Jusqu'à 3 mots clés par objet**, donc jusqu'à 3 bonus de panoplie : le type d'objet (« Coiffe »)
  n'est pas un mot clé ; les adjectifs de statistique et les mots de famille ou de zone le sont. Le nom
  passe donc de deux adjectifs au plus (forge actuelle) à trois mots au plus (validé le 09/11/2026).
- **Seul le mot choisi compte** : « Manteau flamboyant de Brumerive » et « Coiffe flamboyante de Loup »
  ne réunissent que *flamboyant* ; « Coiffe fulgurante de Loup » et « Cape flamboyante de Loup »
  réunissent 2 pièces *Loup*. Une famille ne compte pas pour sa zone : l'artisan choisit en nommant l'objet.
- **Adjectifs de statistique, regroupés** (09/11/2026) : chaque élément a **deux panoplies**,
  **offensive** (sa caractéristique et ses Dommages : *flamboyant*, *torride*, *brûlant*, *ardent*…
  pour la Flamme) et **défensive** (ses Soins et sa Résistance : *réchauffant*, *ignifugé*,
  *incombustible*… pour la Flamme). Les statistiques neutres (Vitalité, PA, Critique…) gardent chacune
  leur panoplie. Les bonus des adjectifs **seront discutés plus tard**.
- **Calcul des bonus** :
  - **famille** : d'après les statistiques que donnent les ressources de la famille ;
  - **zone** : une **tendance** choisie pour chaque zone, au cas par cas ;
  - la force du bonus dépend du **palier du monstre**, de sa famille et de la zone (un set de zone de
    palier 1 vaut moins qu'un set de palier 5).
- **Nombre de panoplies à concevoir** (compte du 09/11/2026, avec les statistiques prévues mais pas
  encore codées) : environ **70**, de 6 paliers chacune (2 à 7 pièces). Ce sont **31 de statistiques** :
  12 élémentaires (6 éléments × offensive et défensive) et 19 neutres (Vitalité, Initiative, Prospection,
  Dommages, Critique, PA, PM, Portée, Soins, Dégâts dévastateurs, Épine brute, Réduction de dégâts,
  Dégâts spectraux, Résistance aux critiques, Tacle, Fuite, Retrait PA, Retrait PM, Dommages de mêlée ;
  fixe et % d'une même statistique comptent ensemble, validé le 09/11/2026). S'y ajoutent **34 de familles** (21 familles,
  3 variantes corrompues qui deviennent des familles, 6 boss, 4 monstres de la tour céleste) et
  **5 de zones** (Brumerive, Crasse-Roc, Sylvebrume, Hautepierre, tour céleste). Les **épines
  élémentaires** vont dans la panoplie défensive de leur élément (validé le 09/11/2026).
- **Barème validé** (11/11/2026, proposition de Claude) : une panoplie complète (7 pièces) vaut **30 points de
  score par palier** des monstres (1 à 5), × 1,5 pour un boss ; zones comme les familles ; adjectifs **25 par
  palier** (palier du monstre qui lâche la ressource de l'adjectif) ; part du total à 2, 3, 4, 5, 6 et 7 pièces :
  8, 18, 32, 50, 72 et 100 % ; la panoplie prend le palier de sa pièce la plus faible ; total partagé à parts
  égales entre ses statistiques ; PA, PM et Portée seulement à 7 pièces et si le total vaut au moins le double
  de leur score (sinon leur miroir ou Dommages) ; hors plafonds des lignes et des objets.
- **Codé le 11/11/2026 sur `dev`** (`Forge.keywords`, `Forge.set_bonus`, `GameData.set_bonuses`, données par
  `docs/design/forge/panoplies.py`), avec des **choix provisoires de Claude, à valider** :
  - **mots de famille** (champ `mot` des 34 familles : « de Loup », « de Loup des cendres », « de la Mère-Toile »…) ;
    **mots de zone** « de Brumerive », « de Crasse-Roc », « de Sylvebrume », « de Hautepierre », « de la Tour céleste » ;
    zone d'une famille = celle où elle a le plus de cartes (champs `famille` et `zone` des ressources) ;
  - **tendances des zones** (`Forge.ZONES`, part du total) : Brumerive Agilité 50 %, Dommages Tempête 30 %, Fuite
    20 % ; Crasse-Roc Intelligence 50 %, Dommages Flamme 30 %, Réduction de dégâts 20 % ; Sylvebrume Perception 50 %,
    Résistance Givre 30 %, Prospection 20 % ; Hautepierre Vitalité 50 %, Tacle 30 %, Dommages 20 % ; Tour céleste
    Soins 50 %, Dommages Sacré 30 %, Résistance Impie 20 % ;
  - **adjectifs** : offensive = caractéristique de l'élément 60 %, Dommages 40 % ; défensive = Résistance 60 %, Soins
    40 % ; neutre = la statistique (fixe et % ensemble) ; deux adjectifs d'une même panoplie ne font qu'un mot clé ;
  - **palier** d'une panoplie = le plus bas des **objets** portés (palier de l'objet forgé, pour les familles, les
    zones et les adjectifs) ; PA, PM et Portée trop faibles deviennent des Dommages (pas de miroir) ;
  - **ressources partagées séparées** : 11 nouvelles ressources (croc de loup des cendres, poil roussi, croc ardent ;
    écorce calcinée, sève brûlante, nœud de braise ; braise de grouilleur, carapace fumante, glande incandescente ;
    plan de casse du gobelin briseur ; louche de Krasbouk), l'ordre de raid retiré de Krasbouk, le fil de brume de la
    Mère-Toile, le registre des heures du Balourd ; les objets de quête gardent leur propre butin ;
  - fenêtre de l'enclume : trois listes de mots clés (adjectifs, puis mots de famille et de zone permis), ligne
    « Panoplies » de l'aperçu ; infobulle d'un objet forgé : chaque panoplie, pièces portées et bonus actuel.

**Codée le 10/11/2026 sur `dev`** (`core/items/infusion.gd`, commande `infuser` ; onglets Essences et Infusion séparés de l'enclume
depuis le 11/11/2026, sur le modèle de l'atelier d'objets HTML : fiche de l'objet avec ses lignes d'exo et historique des essais),
avec des choix provisoires de Claude, à valider : réussite = 100 % − points de score de l'essence ÷ 2, entre 10 et
95 % (PA 50 %, PM 60 %, Portée 70 %) ; commun et peu commun comptent comme communes, rare et épique comme rares,
légendaire et relique comme légendaires ; une ressource à plusieurs caractéristiques : le joueur choisit ; miroir
converti à **score égal** (Force ↔ Agilité à valeur égale, Portée +1 ↔ +2 % de mêlée ; refusé si la valeur tombe à 0,
comme Vitalité ↔ Épines brutes en % pour une ressource commune) ; seul le forgeron infuse (seul artisan codé) ; pas
encore de miroir Critique ↔ Résistance aux critiques (statistique absente).

**Infusion d'essences** (nom provisoire, à la place de « forgemagie » ; idée de l'auteur du
05/11/2026, règles validées le même jour, **rien n'est codé**) : **seule source d'essences pour le
moment** ; elle remplace la destruction d'objets et les cicatrices du § 9.2.

- **Infuser** : l'artisan d'une catégorie infuse pour sa catégorie (l'artisan des coiffes pour les
  coiffes, etc.). Des ressources identiques donnent une **essence** qui porte la **valeur de forge** de
  cette ressource (§ 10.4, rares × 3 compris). Exemple : la ressource A, commune, donne +1 Agilité à la
  forge ; 20 ressources A donnent une essence « +1 Agilité ».
- **Rareté des ressources** (harmonisée, demande de l'auteur) : **commune** si son taux de butin
  dépasse 20 %, **rare** au-dessus de 1 %, **légendaire** à 1 % ou moins.
- **Quantité selon la rareté** : **20** ressources communes, **10** rares, **2** légendaires.
- **Essence parfaite** : **5 fois plus** de ressources (100 communes, 50 rares, 10 légendaires) ; son
  usage **ne peut pas échouer**.
- **Usage** : appliquée à un objet, l'essence lui **ajoute sa statistique en ligne exotique** (« exo »)
  si la statistique **n'est pas déjà** sur le jet de l'objet. Plusieurs essences de la même statistique
  **s'additionnent** sur la même ligne exo. **Chance de réussite selon le poids de la statistique**
  (une statistique chère en points de score, comme PA, PM ou Portée, réussit moins souvent ; barème à
  chiffrer). Échec : l'essence est perdue, jamais l'objet (§ 10.2).
- **Renforcement** (validé par l'auteur le 10/11/2026) : appliquée à une ligne **déjà présente** sur
  le jet, l'essence **s'y ajoute** jusqu'à **100 points de score** par ligne, avec la même chance de
  réussite selon le poids ; ce renforcement **ne compte pas** dans les 200 points de score d'exo.
- **Plafonds** : **200 points de score d'exo au total** par objet, toutes lignes exo comprises ; une
  ligne exo reste plafonnée à **100 points de score**, comme une ligne forgée.
- **Infusion miroir** (idée de l'auteur du 09/11/2026) : à un **palier de maîtrise élevé** (palier
  **Maître** de réputation du métier, comme la Voie Miroir du § 5.3 ; validé le 09/11/2026), l'artisan peut
  infuser une ressource « en miroir » : l'essence porte la statistique **opposée**, à la même valeur.
  Exemples : une ressource à +1 Dommages Flamme donne une essence +1 Dommages Givre ; +1 Force donne
  +1 Agilité (l'élément Tempête) ; +1 % Résistance Impie donne +1 % Résistance Sacré.
  - *Paires élémentaires* (déduites des exemples de l'auteur) : **Flamme ↔ Givre**, **Acier ↔
    Tempête**, **Sacré ↔ Impie**, valables pour les caractéristiques (Intelligence ↔ Perception, Force ↔
    Agilité) et les lignes Dommages, Soins et Résistance de chaque élément.
  - *Statistiques abstraites* (décisions de l'auteur du 09/11/2026) : **pas de miroir pour PA et
    PM** ; **Dégâts dévastateurs ↔ Dégâts spectraux** (§ 4.4) ; **Dommages ↔ Soins**, neutres et
    élémentaires : une ligne élémentaire de Dommages ou de Soins a **deux miroirs**, et le joueur
    **choisit** en infusant s'il change l'élément (Dommages Flamme → Dommages Givre) ou le type de
    ligne (Dommages Flamme → Soins Flamme) ; **pas de miroir pour l'Initiative et la Prospection**
    pour l'instant (la Prospection, plus attrayante, aurait été toujours choisie ; le miroir Abondance
    envisagé est retiré le 09/11/2026) ; **Vitalité ↔
    Épines** (§ 4.4) ; **Critique ↔ Résistance aux critiques**.
  - *Statistiques à venir* (09/11/2026 ; leur miroir est déjà fixé ; **codées le 10/11/2026 sur `dev`**
    en combat et en forge, § 7.2, valeurs provisoires du tacle, de la fuite et des retraits : 10 points de score par point de
    Tacle ou de Fuite, 5 par point de Retrait) :
    - **Tacle ↔ Fuite** (tacle et fuite de la TODO) ;
    - **Retrait PA ↔ Retrait PM** : chacune **augmente la chance d'infliger** ce retrait et **réduit
      la chance de le subir**, en même temps (une seule ligne, pas d'esquive à part) ;
    - **Dommages de mêlée** (miroir de la **Portée**) : **% de dégâts finaux** au corps à corps, faible
      (1 à 2 % par objet), pour rester proche de la Portée en points de score. **Validé le 09/11/2026** : 30 points
      de score par % (+1 Portée = 60 points ↔ +2 %), soit 3 % au plus par ligne (plafond de 100).
    - **Initiative** : miroir **à revoir plus tard** (le Retard est écarté).
- **Statistiques de métier** (décisions de l'auteur du 09/11/2026, **codées le 11/11/2026 sur `dev`**, détails après la liste) : elles n'existent
  **que sur les outils** (emplacement d'outil hors combat, § 10.3), jamais sur l'équipement de combat,
  et n'ont aucun effet en combat. **Une ressource donne sa statistique de combat** sur un équipement
  classique **et une statistique de métier** quand elle sert à forger un outil. Les outils ont, comme
  les objets de combat, un **plafond de points de score par ligne et par objet** (valeurs à fixer).
  Les **miroirs** se feront plus tard, **entre statistiques de métier** seulement. Liste de travail
  (proposée le 09/11/2026, noms et effets à confirmer) :
  - *Récolte* : **Abondance** (plus de ressources par récolte) ; **Flair** (chance de ressource rare
    × Flair / 100, comme la Prospection) ; **Dextérité** (temps de récolte −%, plancher d'1 s comme la
    Célérité) ; **Main verte** (pousse plus rapide, dans l'instance de métier seulement) ;
  - *Artisanat* : **Minutie** (jets de forge tirés plus haut, comme la Précision) ; **Épargne** (chance
    de ne pas consommer une ressource) ; **Distillation** (réussite de l'infusion ou essence de plus) ;
    **Fournée** (chance d'un exemplaire de plus : boulanger, maître des potions) ;
  - *Tous les métiers* : **Sagacité** (+% de réputation et de maîtrise du métier, à plafonner bas).
  - *Stat de métier d'une ressource* (validé le 09/11/2026) : tirée de sa stat de combat, sans donnée
    propre à chaque ressource : Force → Abondance ; Agilité, Initiative → Dextérité ; Intelligence →
    Minutie ; Perception, Prospection → Flair ; Vitalité → Main verte ; Dommages → Épargne ; Soins →
    Fournée ; Résistances → Distillation ; PA, PM, Portée → Sagacité. Une ressource dont la stat de combat
    n'est pas dans cette liste (Tacle par exemple) n'en a pas forcément : à voir au cas par cas.
  - **Codé le 11/11/2026 sur `dev`** (proposition de Claude du 10/11/2026, choix provisoires à valider) : emplacement
    **Outil** unique, changé hors combat ; six outils forgés à l'enclume (matières minerai et bois) : pioche (mineur),
    hache (bûcheron), faucille (agriculteur), serpe (herboriste), canne à pêche (pêcheur), marteau de forgeron ; un outil
    ne sert qu'à son métier (`Character.tool_stat`). Chaque ressource y donne sa statistique de métier **à score égal**
    (1 au moins par ressource) ; Critique → Minutie, Dégâts dévastateurs → Épargne ; une statistique qui ne sert pas à
    l'outil est perdue (avertissement rouge). Plafond de ligne comme les objets de combat (20 points de score par palier
    de forgeron), **60 points de score par palier et par outil** (les lignes en trop sont rognées). Abondance devient
    **Profusion** sur l'outil (la compétence garde son nom). Poids et effet d'une ligne pleine (100 points de score) :
    Profusion 0,3 (+30 % de chance d'une ressource de plus), Flair 0,5 (chance de rare × 1,5), Dextérité 0,15 (−15 % de
    temps de récolte, avec la Célérité, 1 s au moins), Minutie 0,1 (+10 points au plancher des jets, avec la Précision),
    Épargne 0,1 (10 % de chance par ressource de ne pas la consommer), Distillation 0,1 (+10 points de réussite
    d'infusion, 95 % au plus), Sagacité 0,05 (+5 % de réputation du métier), Main verte 0,2 (−20 % de pousse dans
    l'instance de métier, ajoutée le 11/11/2026). **Fournée** attend le boulanger : perdue sur les outils actuels. Les outils ne comptent pas dans les panoplies
    d'objets forgés.
- *Noms proposés* (à choisir par l'auteur) : **Sublimation** (l'objet est « sublimé »),
  **Brumagie** (la magie des brumes, lieu de frappe de la monnaie), **Quintessence** (l'objet reçoit
  la quintessence d'une ressource), **Distillation** (l'alambic de l'artisan ; parodie possible :
  distillerie gobeline syndiquée).

**Grigris** (idée de l'auteur du 06/12/2026 ; **nom, pose libre et double limite décidés par l'auteur le
06/12/2026**, chiffres non validés, **rien n'est codé**) : puisque l'équipement n'est pas conçu par le design mais
forgé par les joueurs (forge personnalisée), les **effets particuliers** qu'aurait portés un objet prédéfini viennent de
**grigris** lâchés par les monstres, aux effets choisis d'avance par le design, qu'on **attache** à une pièce d'équipement.

- **Effets** : ce que les lignes de statistiques ne savent pas faire, par exemple « Charge coûte 1 PA de moins »,
  « +1 Portée à Flèche », « soigne 3 % des PV au début du tour », « le premier coup reçu du combat est réduit de
  moitié », « pose un Collet à sa mort ». Chaque grigri a un **thème** (famille, zone, boss, Voie) qui dit qui le lâche.
- **Paliers 1 à 5** : chaque grigri a un **palier** (sa puissance), celui des monstres qui le lâchent ; un même effet
  peut exister à plusieurs paliers (« +1 case à Charge » au palier 2, « Charge coûte 1 PA de moins » au palier 4).
- **Pose façon châsse** (décision de l'auteur, sur le modèle des châsses de Diablo 3) : on attache un grigri à une pièce
  d'équipement, **100 % de réussite**, et on peut l'**enlever ou le remettre à tout moment** (hors combat, comme
  l'équipement) pour le remplacer ou changer de stratégie ; le grigri retiré revient **intact** dans le sac. Pas
  d'artisan ni d'enclume nécessaires (proposition).
- **Poids, double limite** (décision de l'auteur : 2 ou 3 petits effets, mais un seul gros par objet, et pas d'énormes
  listes d'effets cumulés sur tout l'équipement) : chaque grigri a un **poids**, limité **par pièce** et **sur tout
  l'équipement porté**. Proposition : **3 par pièce** (petit **1**, moyen **2**, gros **3** : 3 petits, 1 moyen + 1
  petit, ou 1 gros seul) et **10 au total** (sur 8 pièces, soit 24 de place, le joueur choisit où mettre ses effets :
  par exemple 2 gros + 2 petits). Le même effet ne compte **qu'une fois** sur l'équipement (proposition).
- **Budget à part** : les grigris ne prennent rien sur les **100 points de score par ligne**, les plafonds de forge par
  palier ni les **200 points de score d'exo** de l'infusion ; ils ne comptent pas dans les panoplies d'objets forgés.
- **Chefs-d'œuvre** : piste, un chef-d'œuvre gagne **+1 de poids** par pièce (gros + petit possible), pas au total.
- **Rareté** : petits grigris communs à rares, gros légendaires (≤ 1 % de butin, sur élites et boss), dans la même
  harmonisation que les ressources (infusion d'essences).

*Pour* : rend du **sens au butin** et aux boss (on chasse un grigri précis) sans réintroduire d'équipement conçu ;
garde la main du design sur les effets puissants (liste fermée, chiffrée) ; la double limite empêche l'objet
« tout-en-un » et les listes d'effets interminables, et crée des choix ; la pose libre encourage à **essayer** des
stratégies sans rien perdre ; marché multijoueur naturel ; s'appuie sur l'existant (paliers, raretés).

*Contre* : beaucoup de **contenu à concevoir et équilibrer** (chaque effet est une règle de combat, souvent à coder à
part, comme les passifs) ; risque de **méta figée** (un gros grigri obligatoire par classe) ; grigris liés à un sort
inutiles aux autres classes (marché étroit) ; une couche de plus sur forge + infusion + panoplies (infobulles
chargées) ; la pose libre fait du grigri un bien durable : peu consommé, son prix s'effondre vite en multijoueur.

*Questions ouvertes* : valeurs des poids (3 par pièce, 10 au total) ; grigris liés ou échangeables ; effet unique par
personnage ou seulement compté une fois ; poids par pièce selon le type (arme plus grande ?) ; grigris sur les outils
de métier (effets de récolte ?) et sur la monture.

**Refonte du 29/10/2026 (alpha 2, § 4.5 et § 10.2) : à redéfinir avec la maîtrise** (demande de
l'auteur ; proposition, non validée) :

- La compétence **se débloque par la réputation de métier** (palier Maître) au lieu du niveau 100.
- Le « niveau » d'un objet personnalisé devient son **palier** (1 à 100) : il ne sert plus de
  condition pour l'équiper, seulement à fixer ses limites (barème plus bas, inchangé) et son coût.
- **Palier maximal** qu'un artisan peut fabriquer = sa **maîtrise** dans la compétence Chef-d'œuvre
  (par exemple 10 paliers par point placé, 100 au plus) : la maîtrise ouvre les objets les plus forts,
  la rareté des ingrédients les rend chers.
- Consommables : on garde le score (le pain fortifiant majeur vaut toujours **500**) ; « niveau du
  consommable = score / 5 » devient « palier = score / 5 », avec le même plafond tiré de la maîtrise.
- Partout plus bas, lire « palier » pour « niveau de l'objet » et « maîtrise » pour « niveau de
  métier ».

**Piste : presque aucun objet prédéfini** (idée de l'auteur du 01/11/2026, analysée, **non
tranchée**) : tous les équipements sont créés par les joueurs en associant des **ressources à
statistiques prédéfinies**, sur le modèle des objets personnalisés ; les artisans les plus
expérimentés (maîtrise de métier) obtiennent de **meilleurs jets**. Exceptions prédéfinies : les
panoplies élémentaires, le butin rare à histoire, les légendaires et les Reliques de l'Aube.

- *Points forts* :
  - **cohérence avec la refonte** (§ 4.5, § 10.2) : sans conditions d'équipement et avec une maîtrise
    qui améliore la qualité sans échec, le chef-d'œuvre devient la règle et non une récompense de fin
    de jeu ; le palier d'un objet découle de la rareté de ses ressources ;
  - **économie portée par les joueurs** (pilier 4) : presque chaque pièce passe par un artisan, ce
    qui répond à la crainte que les aventuriers n'aient plus besoin des artisans (§ 13.6) ;
  - **un butin qui compte partout** : chaque monstre lâche des ingrédients à statistiques, et
    l'élément dominant de chaque zone (§ 8.1) façonne ses ressources, d'où une raison de visiter
    chaque zone ;
  - **builds variés** : plus de « la » bonne pièce d'un palier, chacun règle ses lignes selon sa
    Voie, au même budget que le reste du jeu ;
  - **moins de contenu à produire** : on équilibre une centaine de ressources et un barème de score
    plutôt que des centaines d'objets ; le catalogue et la simulation vérifient le barème ;
  - **identité et parodie** : signature, nom choisi, bureau des brevets (§ 13.6).
- *Risques et parades* :
  - **en solo** (toutes les alphas), le joueur doit tout fabriquer : recettes de base simples et
    rapides, ou pièces génériques vendues par les PNJ ;
  - **méta qui converge** vers une combinaison optimale : plafonds par ligne et ressources aux
    statistiques mêlées ;
  - **« chaque objet rare a une histoire »** (§ 1) : d'où les exceptions prédéfinies ci-dessus ;
  - **puits d'équipement** indispensable, sinon le marché sature : les **essences** (§ 9.2) ;
  - **apparence** : dessins modulaires par emplacement et par matière ;
  - **écart débutant / maître** : le meilleur jet apporte quelques %, jamais un palier entier.
- *Calendrier conseillé* : objets prédéfinis gardés pour l'alpha 1 ; création libre comme règle à
  l'alpha 2, avec le lot 4 (métiers). Cette piste répond à la question ouverte des **jets** (plus
  bas) : jets oui, tirés plus haut avec la maîtrise.

**Nom de la compétence** (à choisir) : **Chef-d'œuvre** (l'objet créé est « un chef-d'œuvre de
Krogma » ; proposition retenue par défaut dans ce document), **Pièce de maître**, ou **Façonnage
libre**. Côté parodie, l'objet peut porter la signature de son artisan (« fait main par… »).

**Tous les métiers d'artisanat** (demande de l'auteur) : chaque métier de craft, une fois au niveau
maximum, débloque cette compétence pour ses propres emplacements (forgeron pour les armes, les
pièces d'armure de métal et les boucliers, costumier pour les coiffes, capes, ceintures et bottes
en tissu et en cuir, joaillier pour les
anneaux et amulettes, éleveur pour les montures, § 10.3). Aucun métier de craft ne doit en être privé.

**Métiers de consommables** (boulanger, maître des potions) : **même principe que pour les
équipements**. Chaque métier a sa liste d'effets possibles, chacun avec son **coût en score**, une
**limite de lignes** et une **limite de score par ligne** (et par objet). Les ingrédients suivent les
lignes choisies, plus des **ingrédients obligatoires** propres au métier. Exemple du boulanger, tous
les chiffres étant provisoires (*à équilibrer*, pas des règles fixées) :

- surtout du **regain de vie** et des **bonus de caractéristiques temporaires** ;
- regain : +1 Vitalité (point de vie rendu) coûte **1 point** de score et demande 1 blé ou 1 farine ;
- bonus temporaire : **5 points** de score par point de Force, multipliés par le nombre de combats
  de durée, puis par un coefficient de durée qui ne joue qu'après le premier combat (×1 pour 1
  combat, puis +0,25 par combat en plus : ×1,25, ×1,5, ×1,75, ×2 pour 5 combats) ;
- **niveau du consommable** = score / 5 : 500 points font un objet de niveau 100 à son plein
  potentiel, 200 points un objet de niveau 40 ;
- ingrédients : la Force demande de l'**avoine** (1 avoine par 2 points, ou 1 farine d'avoine par
  10 points), le regain de vie du **blé**, la durée du **seigle** (5 seigles ou 1 farine de seigle
  par combat de durée) ;
- ingrédients obligatoires de toute recette : levure, eau, sel…

*Exemple, le pain fortifiant majeur* : +50 Force pendant 5 combats. Score 50 × 5 = 250, × 2 (durée)
= **500**, donc niveau 100. Recette : 5 farines d'avoine, 5 farines de seigle, 1 litre d'eau,
1 levure boulangère.

Le maître des potions suit la même logique avec ses potions (effets, durées et plantes : § 10.3).

**Score des statistiques.** Chaque point de statistique vaut un nombre de points de score, d'après sa
rareté et sa puissance (§ 4.4) :

| Statistique | Points par unité *(à équilibrer)* |
|---|---|
| Force, Intelligence, Perception, Agilité | 1 |
| Vitalité | 0,25 |
| Sagesse | 3 |
| Initiative | 0,1 |
| Prospection | 3 |
| Dommages | 3 |
| Soins | 3 |
| Coups critiques % | 10 |
| Résistance % (un élément) | 8 (+12 % au plus par objet) |
| Réduction de dégâts fixe | 12 (+8 au plus par objet) |
| Invocations max | 30 |
| Épine brute fixe / % | 14 / 20 |
| Épine élémentaire fixe / % | 11 / 16 |
| Dégâts spectraux ou dévastateurs fixes / % | 20 / 10 |
| Portée | 50 |
| PM | 90 |
| PA | 100 |

**Limites** (valeurs au niveau 100, à équilibrer) :

- **par ligne** : une ligne de statistique ne dépasse pas **100 points** de score ;
- **par objet** : la somme des lignes ne dépasse pas **1 000 points** ;
- **par statistique** : plafond propre à certaines statistiques, en plus du score (par exemple
  +1 PA, +1 PM, +1 Portée au plus par objet, quel que soit le budget restant) ;
- **nombre de lignes** maximal par objet.

**Barème par niveau d'objet.** L'artisan choisit le niveau de l'objet (au plus son niveau de métier) ;
plus le niveau est bas, plus les limites sont basses, pour qu'un objet personnalisé de niveau 50 reste
comparable aux objets de niveau 50 du jeu. Piste de départ :

| Niveau de l'objet | Score max par objet | Score max par ligne | Lignes max |
|---|---|---|---|
| 20 | 200 | 20 | 3 |
| 50 | 500 | 50 | 4 |
| 80 | 800 | 80 | 5 |
| 100 | 1 000 | 100 | 6 |

(formule possible : objet = 10 × niveau, ligne = niveau, lignes = 2 + niveau / 20 arrondi, 6 au plus ;
PA et PM réservés aux objets de haut niveau, par exemple à partir du niveau 80.)

**Coût de fabrication lié aux statistiques.** Les ingrédients dépendent des lignes choisies :

- **Statistiques élémentaires** : chaque caractéristique demande des ressources de **son élément**,
  lâchées par les monstres de cet élément (§ 8.1, un élément dominant par zone) : Force → Acier,
  Intelligence → Flamme, Perception → Givre, Agilité → Tempête ; une résistance demande des ressources de
  l'élément résisté (moitié-moitié pour le Sacré et l'Impie). Exemple : +100 Force et
  +100 Intelligence demandent des ressources d'Acier et de Flamme, à raison de **1 ressource par
  10 points** (« 1 roche en fusion par 10 points d'Intelligence »), soit 10 d'Acier et 10 de Flamme.
- **Statistiques sans élément** (Vitalité, Sagesse, Initiative, Prospection, Dommages, Soins,
  critiques, PA, PM, Portée) : ressources neutres ou rares, par exemple les ressources rares de
  récolte (§ 10.2) ou des butins de mini-boss pour PA, PM et Portée.
- **Base de l'objet** : quelques ressources fixes selon l'emplacement (bois et métal pour une arme,
  cuir ou soie pour une cape…), pour que les métiers de récolte restent utiles.
- La quantité suit le **score** de la ligne (plutôt que la valeur brute), pour que 1 PA ne coûte pas
  autant qu'1 point d'Agilité.

**Patrons.** Un artisan qui sait créer des objets personnalisés garde une **liste de patrons** : un
patron enregistre l'emplacement, le niveau, les lignes de statistiques et la recette d'ingrédients
qui en découle. Les patrons s'ajoutent aux **recettes classiques** données par le jeu (§ 10.2) ; on
les refabrique sans tout redéfinir.

**Nom de l'objet.** Le joueur ne tape pas un nom libre : le jeu lui propose des **listes de mots**
tirées de l'objet, qu'il combine.

- **Type d'objet** (selon l'emplacement) : pour une coiffe, « Coiffe », « Chapeau », « Bonnet »,
  « Couvre-chef »… ;
- **une liste par statistique ajoutée** : Intelligence → « flamboyant », « torride », « chaleureux »,
  « enflammé »… ; PA → « rapide », « agile », « fulgurant »… ;
- **une liste par ressource du craft** : si la recette demande des morilles, « de la Morille »,
  « grincheux »… (les mots suivent le nom et le ton parodique de la ressource).

Exemple : une coiffe d'Intelligence et +1 PA fabriquée avec des morilles peut s'appeler « Bonnet
fulgurant de la Morille » ou « Chapeau torride grincheux ». Les mots s'accordent en genre avec le
type choisi. Le nom est enregistré dans le patron.

**Signature de l'artisan.** Un objet personnalisé est **toujours signé** : à la place du texte
d'ambiance habituel, sa fiche affiche « Créé par [pseudo de l'artisan] ».

**Copie, maîtrise et économie** (multijoueur) : un chef-d'œuvre peut être recopié par un autre
artisan, c'est accepté ; le nom déposé, la maîtrise par patron et les garde-fous économiques sont
décrits au § 13.6.

**Questions ouvertes :**

- les objets personnalisés ont-ils des **jets** (§ 9.2) ou des valeurs fixes ? piste : valeurs
  fixes, puisque l'artisan a choisi ;
- les **armes** (qui sont des sorts : PA, portée, dégâts) entrent-elles dans le système, ou seulement
  les pièces d'équipement ?
- objets **liés** au personnage ou échangeables (en multijoueur : commandes entre joueurs, patrons
  vendus ou partagés) ;
- rapport avec la **forgemagie** (§ 9.2, long terme) : un objet personnalisé peut-il être forgemagé ?
- ~~quels métiers d'artisanat y ont droit~~ : tous (Forgeron, Costumier, Joaillier, Boulanger,
  Maître des potions, Éleveur sous forme de lignée de maître, § 10.3), au niveau 100 de métier.

---

## 11. Quêtes

### 11.1 Court terme : système simple

- **Types d'objectifs :** parler à un PNJ, vaincre N monstres d'un type, récolter ou apporter N objets,
  aller à un lieu, vaincre un groupe précis.
- **Structure :** une quête = une suite d'**étapes**, chaque étape = un ou plusieurs **objectifs**.
- **Récompenses :** réputation, monnaie, objets, déblocage de quête suivante. Depuis la refonte
  (§ 4.5), l'XP des quêtes est donnée en **réputation** de la classe active (de métier pour une quête
  de métier, au lot 4) ; les combats de référence restent l'unité.
- **Journal de quêtes** consultable, objectif courant affiché, PNJ marqués d'une icône (`!` / `?`).
- **Conditions d'accès :** quête précédente terminée, camp, race ou Voie (optionnel). Le niveau
  minimal (`niveau_min`) a été **supprimé** au lot 5 (10/11/2026, sur `dev`) : la difficulté suffit ;
  **maîtres des Voies** dans chaque village de départ et à Hautepierre (explications sur la réputation, la
  maîtrise, les caractéristiques et le changement de classe) ; les forgerons servent de maîtres de métier.
- **Conditions de camp** : une quête peut être réservée à un camp (acte I), ou demander d'avoir
  atteint un acte de la quête principale.
- Contenu cible de l'alpha : un tutoriel par camp, environ 15 quêtes secondaires (5 par zone de
  départ), les actes I et II de la quête principale (une chaîne par camp) et le début de l'acte III.
- **État** : le système est fait (conception validée : `docs/design/chantier6_quetes.md`) avec
  8 types d'objectifs (parler, vaincre, vaincre un boss, récolter, fabriquer, apporter, équiper,
  aller), le **butin de quête** (un objet qui ne tombe que pendant la quête qui le demande), les
  objets de quête, l'XP comptée en « combats de référence » (donnée en réputation depuis la refonte, § 4.5), les marques
  `!` / `?`, la proposition (Accepter / Plus tard), le journal (Q) et le suivi dans la bande gauche.
  Les objectifs « parler » et « apporter » se remplissent en dernier (on rend la quête). Contenu
  produit : les 3 tutoriels, l'acte I et l'acte II des trois camps, et le début de l'acte III
  (le Conseil des Peuples Libres, puis Grondin à la Brèche ; la Chevalière Sans-Rouille disparaît :
  fin de l'histoire de l'alpha), les 15 quêtes secondaires des zones de départ et 3 à
  Hautepierre (ouvertes à tous les camps) : **tout le contenu de quêtes de l'alpha 1 est produit**.

### 11.2 Long terme : quêtes complexes

- **Embranchements et choix** avec conséquences (drapeaux de monde persistants par personnage).
- **Chaînes multi-régions** (une chaîne par Relique, plus une chaîne finale).
- **Dialogues ramifiés** avec conditions (caractéristiques, réputation, objets).
- **Réputation** auprès des camps, des peuples et des factions.
- **Quêtes de Voie** (débloquer les sorts de rang III).
- **Événements de monde** (invasion cendrée d'une région, en multi : objectif collectif).
- **Mise en scène :** cinématiques légères dans le moteur (déplacements scriptés, bulles, caméra).

---

## 12. Donjons

Conception de l'auteur du 03/11/2026. Décisions validées par l'auteur le même jour (§ 12.9).

**Codé le 11/11/2026 sur `dev`** (système et premier donjon, contenu provisoire) : champ `donjon` des cartes (id du
vestibule), instance privée du joueur ou de son groupe (copie par chef de groupe), salles reliées au vestibule par des
sorties, aucune réapparition, réveil au vestibule après une défaite, instance fermée quand plus personne n'y est
(15 minutes après une déconnexion), sortie du boss par un PNJ `entree` à `salle_videe`, pas d'élite en donjon. La clé
est **forgée à l'enclume sur un plan** (plan d'objet tout fait, `recette.objet`) en attendant le Joaillier (choix de
l'auteur du 11/11/2026). **Grange du Père Fauchard** (Brumerive, palier 2, `docs/design/donjons/produire.py`) : gardien
Bouzin sur la ferme (`brumerive_1_2`), vestibule, grenier, étable et bureau du boss ; monstre exclusif *Épouvantail en
arrêt maladie*, boss *Père Fauchard* à deux phases (Grande moisson à 30 %) ; 5 ressources exclusives ; clé :
3 Paille ensorcelée, 3 Caillous de fronde, 2 Crocs de loup (plan chez les marchands). Restent : instance de guilde,
reprise d'un combat en cours après reconnexion, raid de guilde, panoplie du donjon, un donjon par région ; noms,
chiffres, dessins et icônes provisoires.

### 12.1 Principes

- **Instance** : un donjon est une **instance privée**, liée à un **joueur seul ou à un groupe**
  (jusqu'à 8 joueurs, la taille d'un groupe, § 13.3). Les autres joueurs ne la voient pas et ne
  peuvent pas y entrer. En solo, l'instance suit le modèle de la maison du joueur.
- **Instance de guilde** (sauf donjons de l'Aube et tours, § 12.7 et 12.8) : une guilde dont la **réputation de raid** (métier de guilde, § 13.7)
  atteint un palier obtient une **instance de guilde** : une copie du donjon commune à la guilde,
  où **tous les membres** entrent et sortent librement, ensemble ou chacun à son heure (§ 12.4).
- **Structure** : un donjon est un **ensemble de cartes** (salles) accessible par une **entrée**
  dans le monde extérieur (porte, grotte, escalier : un passage vers la carte d'entrée de l'instance).
- **Toutes les salles ouvertes dès l'entrée** (contrairement à Dofus) : aucune salle n'est
  verrouillée par la précédente. Le joueur ou le groupe choisit : aller **droit au boss** et repartir,
  ou **nettoyer toutes les salles** avant de quitter le donjon. Les groupes de monstres sont visibles
  sur les cartes comme dehors, et on les attaque à son gré.
- **Entrée par une clé** fabriquée par un métier d'artisanat (§ 12.2).
- **Monstres exclusifs** : chaque donjon a son **boss** et **au moins un monstre exclusif** (qu'on
  ne rencontre nulle part ailleurs), qui donnent des **ressources introuvables hors du donjon**. C'est
  la raison d'y revenir et de nettoyer les salles plutôt que de seulement tuer le boss.

### 12.2 La clé

- **Fabrication** : par le **Joaillier** (orfèvrerie et serrurerie ; piste de parodie : la clé est
  « certifiée inviolable », la serrure beaucoup moins), sur **plan** (`type: recette`, § 10.4) ; le
  plan s'obtient auprès d'un PNJ près de l'entrée ou en butin des monstres de la zone.
- **Ingrédients** : des ressources des **monstres et de la récolte de la zone** autour de l'entrée,
  pour que la clé suive la progression de la région ; jamais de ressource du donjon lui-même (pas de
  cercle vicieux pour la première entrée).
- **Consommation** : une clé est **consommée à l'entrée** de l'instance par **chaque joueur** qui y
  entre (comme Dofus : la clé fait vivre les artisans). Elle se donne et s'échange entre joueurs.
- **Ressortir** : sortir par la porte ferme l'instance pour soi ; y revenir demande une nouvelle clé.
- **Instance de guilde** : **une clé par groupe** qui y entre (pas une par joueur), fournie par le
  coffre de guilde ou un membre (§ 12.4).

### 12.3 Déroulement

- **Carte d'entrée** (vestibule) : sans monstre, avec la sortie vers le monde extérieur et les
  passages vers les salles. Chaque salle mène aux autres comme des cartes voisines, et le boss est
  à quelques cartes au plus du vestibule.
- **Combats** : les règles normales (§ 7), avec les cases de placement de chaque carte (calque
  `placement`). Le boss suit les règles des mini-boss (phases de profils différents, jamais de soin
  au changement de phase, § 8.1) en plus difficile.
- **Pas de réapparition** : un groupe vaincu dans l'instance ne revient pas tant qu'elle existe.
- **Défaite** : les joueurs reviennent au **vestibule** (pas au point de résurrection), avec les PV
  d'une défaite normale ; l'instance reste ouverte et le groupe de monstres reste en place, à pleine
  vie.
- **Déconnexion** : l'instance reste ouverte tant qu'un membre y est, et **15 minutes** après le
  départ du dernier ; un joueur qui revient dans ce délai y retrouve sa place (dans le combat en
  cours si celui-ci dure encore, comme en § 16.5, M2).
- **Fin** : l'instance se ferme quand tous ses joueurs en sont sortis (ou au bout du délai). Le boss
  vaincu ouvre une sortie directe au fond de sa salle.

### 12.4 Instance de guilde

- **Accès** : débloquée par un palier de réputation de raid de la guilde (§ 13.7, valeur à fixer),
  par donjon (on débloque donjon par donjon, en commençant par ceux qu'on a terminés).
- **Durée** : l'instance de guilde reste ouverte **jusqu'à la mort du boss, ou 24 heures** ; les
  salles nettoyées par un membre le restent pour tous. Chaque combat garde la taille d'un groupe
  normal (8 joueurs au plus).
- **Butin** : chacun garde le butin de ses combats ; rien n'est versé d'office au coffre.

### 12.5 Récompenses

- **Butin exclusif** : ressources du boss et des monstres exclusifs (panoplie du donjon, lignes PA,
  PM et Portée des chefs-d'œuvre, § 13.7), avancement de quête.
- **Progression** (§ 4.5) : réputation et pratique comme pour tout combat, selon la difficulté.
- **Raid** : chaque donjon terminé (boss vaincu) compte pour la réputation de raid de la guilde du
  joueur (§ 13.7).

### 12.6 Solo et contenu

- Les donjons sont faisables seul (avec équilibrage dédié), ou avec des **compagnons PNJ** (long
  terme) ; en multi, conçus pour 4 à 8 joueurs.
- **Donjons de l'Aube** (Reliques) et **tours** : règles propres (§ 12.7 et 12.8).
- **Un donjon par région** au début (panoplie et ressources exclusives).

### 12.7 Donjons de l'Aube (Reliques)

Demande de l'auteur du 03/11/2026 : un donjon par Relique de l'Aube (§ 3.3), au boss correspondant
(un Héraut Cendré). Ils dérogent aux règles générales sur ces points :

- **Salle unique** : une seule carte, celle du boss, sans vestibule ni autres salles.
- **Combat à vagues** : un seul combat en **4 à 5 vagues** (nombre à valider pendant les tests) :
  d'abord des **sbires** du boss, puis, pour la **vague finale**, le **boss accompagné de ses
  généraux**. Une vague arrive sur les cases de placement des monstres quand la précédente est
  vaincue ; les joueurs gardent leurs PV, leurs effets et leurs relances (pas de nouveau placement).
- **Clé** : toujours **une par personne**. **Pas d'instance de guilde** : un donjon de l'Aube ne se
  privatise pas pour une guilde.
- **Défaite** : sortie du donjon (pas de vestibule), clé perdue.

### 12.8 Tour Céleste et Infratour Infernale

Demande de l'auteur du 03/11/2026 : des donjons spéciaux à la structure plus classique, où l'on
enchaîne beaucoup de salles. La **Tour Céleste** monte vers le ciel ; l'**Infratour Infernale** est
une tour inversée qui s'enfonce dans le sous-sol. Pour commencer, **une de chaque**.

- **50 étages**, un combat par étage (une carte, un groupe de monstres), de plus en plus difficiles.
- **Paliers tous les 10 étages** (précisé par l'auteur le 06/11/2026, au lieu de 5) : un **mini-boss**
  garde chaque 10e étage, avant le palier ; le vaincre fait atteindre le palier. 50 étages, donc
  5 paliers et 5 boss (le dernier à l'étage 50), dans les deux tours.
- **Pauses** : les joueurs peuvent sortir et **reprendre au palier le plus élevé atteint**. Le
  palier est retenu par joueur ; un groupe reprend au plus haut palier atteint par **tous** ses
  membres.
- **Étage 50** : le **boss** de la Tour ou de l'Infratour.
- **Défaite** : retour au dernier palier atteint ; il faut une nouvelle entrée pour reprendre.
- **Clé** : une par joueur à chaque entrée, comme les autres donjons (§ 12.2). **Pas d'instance de
  guilde** pour les tours, comme pour l'Aube.
- **Récompenses** : terminer (vaincre le boss de l'étage 50) rapporte de **grosses récompenses** en
  réputation, en brumes et en ressources rares, **à chaque fin** (pas seulement la première). À
  tester : qu'une équipe qui farme une tour ne gagne pas trop.

**Version réduite jouable (04/11/2026, demande de l'auteur)** : la Tour céleste en **5 étages**, sur
des cartes à part, par la Pierre de Passage « Tour céleste » (comme le Trône de Cendre). Au **parvis**
(`celeste_0_0`), **Cupidon** (25 PV, 4 PA, 3 PM, IA `tireur` : tire de sa portée maximale et reste sur place,
*Flèche cupide* : vole 10 PV en Flamme à 5 PO,
4 PA) lâche la **clé céleste** à 100 %, une à chaque membre du groupe (`par_joueur`) ; **Saint Pierrot**
fait entrer contre une clé. Chaque victoire fait monter d'un étage (`etage_suivant` de la carte). Salles
partagées pour l'instant : le groupe d'une salle revient 5 à 10 s après le **début** du combat
(`reapparition_au_combat`). À chaque étage, le **Gardien des marches** ramène au parvis (aucune avancée
gardée). Après l'Archange, le **Chœur de Raphaël** (`tour_celeste_sommet`) : Raphaël, devenu PNJ, remet
le **Calice toujours ruisselant** (ressource sans effet, une fois par visite, champ `don` des PNJ), dont
le texte annonce l'étage suivant : « Gravé sous le pied : un disciple aux trente brumes garde une coupe
vide pour les visiteurs. Il sait déjà ce qu'il y versera. » **Easter egg de l'alpha et de la bêta, à
retirer avant la sortie** : Saint Pierrot reprend une ressource légendaire de chaque monstre de la tour
(les quatre) contre un million de brumes (champ `secret`, dialogue caché). Un vaincu se réveille au pied
de la tour (champ `reveil` des étages). Décor : la tour blanche au fond du parvis, et dans chaque salle
des colonnes et des cierges disposés autrement, un tapis de l'entrée au centre et l'escalier vers
l'étage suivant ; un autel derrière Raphaël dans le Chœur. Monstres de la tour (`donjon` : sans élite) :

| Monstre | PV / PA / PM | Sorts | IA |
|---|---|---|---|
| Ange | 50 / 6 / 4 | *Trait de lumière* 25 Sacré, 2 à 7 PO, 4 PA ; *Glaive* 20 Acier au contact, 3 PA, 2 par tour | `corps_a_corps` : va au contact pour frapper deux fois |
| Colombe baptiste | 30 / 4 / 10 | *Baptême express* 10 Sacré, 1 à 2 PO, 4 PA | `distance` : frappe puis fuit au maximum, sinon court vers l'ennemi |
| Lion de Juda | 150 / 5 / 3 | *Griffe de Juda* 25 à 50 Sacré au contact, 5 PA ; *Bond* 1 à 3 PO, 4 PA, un tour sur deux | `chasseur` : frappe l'ennemi le plus faible qu'il peut atteindre, bondit s'il ne peut frapper personne, puis se rapproche avec ses PM |
| Archange Raphaël (mini-boss) | 250 / 6 / 5 | *Bénédiction de Raphaël* soin 20 Sacré aux alliés en croix (comme le *Sermon*), 3 PA, 1 par tour ; *Exorcisme* au contact, 3 PA, 1 par tour : état « exorcisme » (2 tours), les prochains dégâts Sacré achèvent la cible ; seul (plus d'allié en vie), *Jugement dernier* remplace la *Bénédiction* : 25 Sacré sur les 4 cases à son contact, 3 PA, 1 par tour | `corps_a_corps` ; l'Exorcisme avant tout soin ou attaque, ne soigne que les blessés |

**Ressources de la tour (04/11/2026, demande de l'auteur)** : valeurs fixes à la forge (champ `valeur`).

| Monstre | Commune | Rare | Légendaire (0,5 %) |
|---|---|---|---|
| Colombe baptiste | Plume de colombe, 50 % : 1 Sacré (1 Force + 1 Intelligence) | Bec de colombe, 10 % : 3 Dommages Sacré | Squelette de colombe : 1 PM |
| Ange | Plume d'ange, 35 % : 3 Sacré | Glaive brisé d'ange, 12 % : 3 Dommages Acier | Sacré cœur : 30 Sacré |
| Lion de Juda | Poil de crinière léonin, 25 % : 3 Dommages Sacré | Croc de lion féroce, 5 % : 9 Dommages Sacré | Cortex féral : 10 % Dégâts dévastateurs |
| Archange Raphaël | Tunique déchirée de Raphaël, 55 % : 3 % Résistance Impie | Aile de Raphaël, 10 % : 10 Soins Sacré | Sacré cœur de Raphaël : 30 Soins |

Nouvelles lignes de forge : **Soins** (neutres, 3 points de score par point comme les Dommages) et **Soins
d'un élément** (2 points, comme les Dommages d'un élément ; Sacré et Impie : moyenne de leurs deux
éléments plus les leurs), Dommages et Résistance Sacré et Impie, % de **dégâts dévastateurs** (10 points
par %, +10 % au plus par objet), dont l'effet de combat est codé (ci-dessus, § 4.4 : la part qui baisse
les PV max ; le plancher de 40 %).

Étages : 1) 3 colombes et 1 ange ; 2) 1 lion, 2 anges, 1 colombe ; 3) 3 lions, 1 colombe ; 4) 3 anges,
1 lion ; 5) l'Archange, 1 ange, 1 lion, 1 colombe. Les groupes de la tour ont 4 monstres (un groupe en
a 6 au plus depuis le 25/11/2026, `GameMap.MAX_GROUP_SIZE`). Données produites par
`docs/design/tour_celeste/produire.py`. Combats simulés (guerrier + rôdeur + théologue) :
`docs/design/tour_celeste/simulation.md`.

Retouches du 06/11/2026 (demande de l'auteur, pas encore reportées dans les données) : Raphaël passe à
**250 PV** et la *Griffe de Juda* des Lions à **25 à 50** Sacré ; le reste est gardé tel quel.

#### Les paliers de la Tour céleste (conception de l'auteur du 06/11/2026, pas encore codé)

Les mini-boss gardent les étages **10, 20, 30, 40** et le boss l'étage **50** : la Tour céleste a
**5 paliers de 10 étages**, comme l'Infratour (règle ci-dessus).
L'Archange Raphaël garde le **palier 1 (étage 10)** : la version réduite est adaptée pour en faire les
10 premiers étages. Les cinq étages de la version réduite deviennent les étages 6 à 10, précédés de
cinq étages plus faciles (proposition, à valider) : 1) 2 colombes ; 2) 3 colombes ; 3) 1 ange et
1 colombe ; 4) 2 anges ; 5) 1 lion. De nouvelles familles de monstres arrivent à partir de l'étage 30.

**Palier 2 (étage 20) : Judas**, accompagné de **4 Lions de Juda**. 400 PV, 6 PA, 5 PM.

- *Calice ruisselant* (passif) : dès qu'un joueur subit des dégâts (même de ses alliés), Judas lui applique un **poison
  Impie de 15 pendant 2 tours**. Les poisons ne déclenchent pas le passif et ne se cumulent pas : des
  dégâts subis avec un poison déjà en cours remettent son temps restant à 2 tours.
- *Crucifixion* : au contact, 4 PA, relance 3 tours. Retire tous les PM de la cible et la rend
  **indéplaçable** ; donne +1 PM pendant 1 tour à tous les alliés de Judas (pas à lui).
- *Pour trente brumes* : seulement sous **30 % de ses PV** ; 3 PA, sur un de ses alliés, sans limite de
  portée ni ligne de vue. Tue la cible et soigne Judas à **100 % de ses PV**, quels que soient les PV
  de l'allié tué ; c'est un **soin** (donc bloqué par l'anti-soin, état `insoignable`). Ni relance ni limite par tour :
  revenu à 100 %, il ne peut le relancer dans le même tour que s'il repasse sous le seuil (par un
  piège par exemple).
- *Dague mortelle* : 1 à 2 PO en ligne, 3 PA, **20 Impie**, spectraux à 100 % et dévastateurs à 50 % (§ 4.4).
- Comportement : *Pour trente brumes* avant tout dès que le seuil est atteint ; sinon il va au contact
  pour lancer *Crucifixion*, sinon *Dague mortelle*.

**Palier 3 (étage 30) : le Saint-Esprit**, une grande colombe nimbée de flammes ; ses compagnons
viendront des nouvelles familles (à concevoir). 650 PV, 8 PA, 0 PM : il ne se déplace pas, aide ses
alliés et attaque ses adversaires. Ses sorts n'ont **ni ligne de vue ni limite de portée**.

- *Inspiration* (passif) : chaque allié reçoit au début de son tour un bonus : soin de 30 Sacré s'il
  est sous 50 % de ses PV ; sinon +1 PM s'il n'a aucun adversaire à moins de 5 cases ; sinon
  +10 Dommages Sacré. Les bonus de PM et de Dommages ne durent que ce tour.
- *Consolation* : 4 PA, soigne un allié de 20 % de ses PV max.
- *Flammes salvatrices* : 4 PA, embrase un adversaire, **poison Sacré de 40 par tour pendant 2 tours**,
  une fois par tour sur chaque joueur.
- *Miracle* (déclenché à sa mort, 4 PA, une fois par combat) : ses alliés morts reviennent à la vie à
  leur position de départ ; les vivants sont entièrement soignés et restent où ils sont. Lui ne
  revient pas : il reste mort.
- Comportement : attaque d'abord ses adversaires, puis soigne ses alliés sous 60 % de leurs PV.

**Palier 4 (étage 40) : le Fils**, accompagné d'**apôtres** (nouvelle famille, à concevoir). 1 000 PV,
7 PA, 4 PM.

- *Faiseur de miracles* (passif) : à chaque tour de joueur, la première instance de dégâts et la
  première de retrait (PA, PM, PO…) sur chacun de ses alliés, lui compris, sont annulées : il faut
  d'abord toucher une fois pour rien, puis frapper à nouveau. La pose d'un effet (poison…) n'est pas
  annulable.
- *Pardon* : 4 PA, 5 PO, relance 3 tours. Pendant 1 tour, la cible ne peut plus infliger de dégâts et
  ses PM max sont limités à 1.
- *Rédemption* : 3 PA, 4 PO ; sur un allié, soin de 50 Sacré ; sur un adversaire, 50 Sacré (valeurs fixes).
- *Humilité* : 4 PA, 5 PO, sur un adversaire, pendant 2 tours : au-delà de 4 PA et PM dépensés en
  tout dans un même tour (le compte repart à chaque tour), chaque PA ou PM de plus lui inflige **100 Sacré**. La cible devient **humble** jusqu'à la fin
  du combat (ne peut plus recevoir ce sort).
- *Résurrection* (déclenché, 5 PA) : quand il subit des dégâts mortels, le Fils pose une glyphe d'une
  case là où il meurt ; 3 tours plus tard, il revient à la vie dessus avec tous ses PV. Si elle est
  occupée, le retour se fait au tour suivant. Autant de fois que nécessaire par combat ; s'il est le
  dernier monstre à mourir, le combat se termine et rien ne se déclenche.
- Comportement : *Pardon* dès que possible, sinon *Humilité* ; attaque les adversaires en priorité et
  ne soigne ses alliés que s'il ne peut rien faire d'autre.

**Palier 5 (étage 50, boss) : le Père**, accompagné du Fils et du Saint-Esprit.

- **Ni PV, ni PA, ni PM** : il a **3 points de Trinité**. Il en perd un quand le Fils ou le
  Saint-Esprit meurt, et le regagne quand le Fils revient (*Résurrection*) : il faut tuer d'abord le
  Saint-Esprit (pour éviter *Miracle*), puis le Fils, et bloquer sa glyphe jusqu'à la fin. À 1 point, les joueurs doivent **survivre 3 tours d'affilée** pour lui faire
  perdre le dernier ; la mort d'un joueur remet ce compte à zéro.
- *Omnipotent, Omniscient, Omniprésent* (passif) : il lance tous ses sorts sans dépenser de PA (seules
  les relances l'en empêchent) ; ses dégâts ne sont pas réduits par les résistances et sont spectraux à
  100 % ; ni ligne de vue ni limite de portée ; sans PM, il se déplace instantanément partout sur la
  carte.
- *Création* : invoque un monstre de la Tour céleste tiré au hasard (hors boss) qui commence avec ses PA et PM doublés,
  relance 3 tours.
- *Miséricorde* : l'adversaire qui a infligé le plus de dégâts au tour précédent devient **pacifié**
  pendant 1 tour et subit 50 % de ses PV max en dégâts Sacré ; à égalité, tous les ex æquo ; si aucun
  adversaire n'a infligé de dégâts, tous.
- *Justice* : vise n'importe quel combattant entouré d'au moins un autre dans la zone, et égalise
  (moyenne en %) les PV de tous les combattants, joueurs et monstres, dans un cercle de 3 cases autour
  de la cible ; ce n'est ni un soin ni des dégâts.
- *Déluge* : pose pour 2 tours une glyphe sur toutes les cases de la carte, sauf un cercle de 2 cases
  autour de chaque adversaire ; un adversaire qui commence son tour dans la glyphe perd 80 % de ses PV
  max. Relance 3 tours, première fois au 5e tour.
- *Compassion* : un adversaire sous 20 % de ses PV est soigné de 50 % de ses PV et devient pacifié
  pendant 1 tour.
- *Miséricorde*, *Justice* et *Compassion* n'ont pas de relance : disponibles à chaque tour.
- Comportement : lance chaque sort dès qu'il est disponible. Il va toujours au contact (ou au plus
  près) de sa cible ; s'il en a plusieurs, il se démultiplie puis se rassemble en un seul corps. Il
  finit son tour à 5 cases de sa dernière cible si possible, sinon sur la case libre la plus proche.

**Effets de début de tour** (poisons, bonus…) : ils se déclenchent au début du tour, dans l'ordre où
ils ont été appliqués (premier appliqué, premier déclenché).

**Sorts déclenchés** (*Miracle*, *Résurrection*) : leur coût en PA est payé au déclenchement ; si on a
retiré des PA au lanceur et qu'il ne lui en reste pas assez à ce moment, le sort n'est pas lancé.

Mécaniques nouvelles à coder pour ces paliers : états *indéplaçable*, *pacifié* (n'inflige plus de
dégâts), *humble*, sorts passifs et déclenchés (à la mort, aux dégâts subis), invocations, retour à
la vie (glyphe, *Miracle*), poisons qui ne se cumulent pas, boss sans PV (points de Trinité).

Points à trancher par l'auteur : voir la TODO, « Paliers de la Tour céleste ».

### 12.9 Décisions (validées par l'auteur le 03/11/2026)

Les règles des § 12.7 et 12.8 sont aussi validées (vagues, défaites, paliers, clés, pas de guilde,
récompenses à chaque fin). Donjons classiques :

1. **Métier qui fabrique la clé** : le Joaillier.
2. **Consommation de la clé** : une clé par joueur à chaque entrée.
3. **Réapparition des monstres** : aucune dans l'instance.
4. **Sortie et reconnexion** : sortir ferme l'instance pour soi ; déconnexion tolérée 15 minutes.
5. **Défaite** : retour au vestibule, instance gardée.
6. **Taille de groupe** : 1 à 8 joueurs, avec la même instance pour tout le groupe.
7. **Instance de guilde** : copie commune, ouverte jusqu'au boss ou 24 heures, une clé pour tout un
   groupe qui y entre.
8. **Plan du donjon** : vestibule qui mène aux salles voisines.

---

## 13. Multijoueur en ligne

### 13.1 Principes

- **Serveur global** unique (un seul monde, pas de « serveurs » séparés pour les joueurs), découpé en
  **instances** pour limiter la densité.
- **Serveur autoritaire :** toutes les règles (combat, butin, inventaire, échanges) sont calculées
  côté serveur ; le client n'envoie que des intentions.

### 13.2 Instances

- Chaque carte (ou zone de cartes) peut exister en plusieurs **instances** (aussi appelées canaux).
- **Plafond par instance** (par ex. 50 joueurs dans une grande ville, 20 en extérieur), avec création
  automatique d'une nouvelle instance quand le plafond est atteint.
- **Attribution :** priorité à l'instance où se trouvent les amis ou le groupe, puis à la moins remplie
  au-dessus d'un seuil (pour que les cartes ne paraissent pas vides).
- **Rejoindre un ami :** commande ou bouton dans la liste d'amis → transfert vers son instance s'il
  reste de la place (dépassement léger toléré pour les membres d'un groupe).
- **Groupe :** les membres d'un groupe sont toujours placés dans la même instance.
- **Fusion :** les instances sous-peuplées sont fusionnées progressivement.
- **Donjons :** instance privée par joueur ou par groupe, instance de guilde pour les guildes de raid (§ 12).
- **Zones de chasse :** instance d'une zone (cartes de groupes et boss de zone), ouverte par un
  joueur (500 brumes par joueur) ou une guilde (2 000 brumes de guilde, tous les membres) (§ 6.3).

**Séparation par avancement dans la quête principale.** *Appelée à disparaître : l'auteur veut retirer les actes à terme (09/11/2026), tous les joueurs joueront ensemble.* Les instances sont réparties en deux
« mondes » selon l'avancement de chaque joueur :

- **Pendant les actes I et II** (quêtes de camp, voir § 3.4) : le joueur ne peut rejoindre que des
  instances où **personne n'a commencé l'acte III**. Les nouveaux joueurs se retrouvent entre eux pour
  faire leurs premières quêtes tranquillement, et les zones de départ restent des **havres de paix**
  pour leurs combats et leurs métiers : aucun joueur de haut niveau ne vient y vider les monstres et
  les ressources en un éclair.
- **Dès le début de l'acte III** (la première quête de l'alliance contre le Cendré, à la fin de
  l'acte II) : le joueur bascule dans les instances communes, où tous les joueurs qui ont passé ce
  cap sont mélangés, quel que soit leur camp ou leur niveau.
- La bascule est définitive et annoncée au joueur au moment où il commence la première quête de
  l'alliance.
- Les règles d'attribution ci-dessus (amis, groupe, remplissage) s'appliquent à l'intérieur de
  chaque monde.
- **Mode mentor** : un joueur qui a commencé l'acte III peut rejoindre l'instance d'un ami débutant,
  seulement en groupe avec lui. En mentor, il ne récolte pas de ressources et ne gagne pas de butin,
  pour que le havre de paix reste intact.
- **Passer les actes I et II** (multi, long terme) : un joueur peut choisir de sauter les quêtes de
  camp pour commencer directement l'acte III, par exemple pour être aidé par des amis ou par un autre
  de ses personnages de haut niveau. Il est prévenu avant de confirmer : il renonce aux récompenses
  de ces quêtes (expérience, objets, brumes) et bascule tout de suite dans les instances communes. Le
  choix est définitif.

### 13.3 Fonctionnalités multi

| Domaine | Fonctionnalités |
|---|---|
| **Social** | Chat (local, groupe, commerce, recrutement, privé), liste d'amis, ignorés, émotes |
| **Groupe** | Jusqu'à 8 joueurs, partage de la réputation des monstres vaincus, des brumes et du butin, suivi d'un membre, marqueurs de quête partagés |
| **Combat** | Rejoindre le combat d'un ami, combats de groupe, mode spectateur, verrouillage du combat |
| **Quêtes** | Objectifs partagés en groupe (« vaincre X » compte pour tous), événements de zone et réputation de zone (§ 6.1, 6.2) |
| **Métiers** | Échange sécurisé entre joueurs, artisanat assisté, commandes, hôtel des ventes, Trésor des villes (§ 13.6) |
| **Guildes** | Création, rangs, banque, métier de guilde (§ 13.7) |
| **Camps** | Opposition en PvE uniquement. **À décider avant la Phase 5 :** deux joueurs de camps opposés peuvent-ils grouper avant l'acte III ? (Pistes : interdit jusqu'à l'acte III ; ou autorisé, mais quêtes de camp non partagées.) |
| **PvP** | Hors périmètre initial ; duels éventuels plus tard |

### 13.4 Comptes et persistance

- Compte avec plusieurs personnages ; sauvegarde serveur (base de données).
- Le mode solo utilise **le même format de sauvegarde** (fichier local), ce qui permet d'envisager la
  migration d'un personnage solo vers le serveur (décidé : pas de migration, § 16.5).
- **Export / import de la sauvegarde solo** (17/11/2026, demande de l'auteur) : boutons du menu
  principal. Le JSON est compressé (gzip), chiffré en AES-256-CBC (clé = SHA-256 de `SaveGame.SECRET`,
  vecteur d'initialisation tiré au hasard) puis écrit dans une image PNG carrée dont chaque pixel porte
  3 octets (rouge, vert, bleu) : un brouillard coloré. En-tête `RVS1`, vecteur, taille ; pixels
  restants aléatoires. Le secret est dans le code du client : il empêche de lire ou retoucher la
  sauvegarde à la main, pas un joueur déterminé. Navigateur : téléchargement et choix de fichier par
  `JavaScriptBridge` ; client natif : fenêtre de fichiers du système.
- Plan technique (serveur, protocole, comptes, base, hébergement, jalons) : § 16.5.

### 13.5 Sécurité et modération

- Validation serveur de toutes les actions, limitation de débit, journal des transactions
  (anti-duplication), signalement de joueurs, outils de modération de base.

### 13.6 Économie des artisans et guildes (pistes, discussion avec l'auteur)

Pistes validées dans leur principe le 23/10/2026 (avis de design sur les chefs-d'œuvre) ; rien
n'est codé, tous les chiffres sont *à équilibrer*.

**Copie des chefs-d'œuvre (§ 10.4).** Les statistiques d'un objet sont visibles et la recette en
découle : un autre artisan au niveau maximum peut refaire un chef-d'œuvre. **C'est accepté** : on
ne cache pas les statistiques et on n'interdit pas les objets identiques (contournable avec un point
de différence). On protège plutôt ce qui fait la valeur du créateur :

- **le nom et la signature sont une propriété** : le premier qui enregistre un patron dépose son
  nom ; un copieur fait le même objet sous un autre nom. Version parodique : un **Bureau des brevets
  de Hautepierre** tenu par un gobelin syndiqué, exclusivité de quelques jours puis domaine public ;
- **maîtrise par patron** (comme la spécialisation d'Albion) : chaque fabrication d'un patron fait
  monter sa maîtrise, qui donne une petite marge (quelques pour cent de budget ou un ingrédient de
  moins). L'artisan établi fait un peu mieux ou un peu moins cher que le copieur ;
- plus tard, **vente de copies de patron** à N fabrications (comme les plans d'EVE).

Garde-fous : un chef-d'œuvre a **le même budget** que les objets du jeu de même niveau (plus souple,
jamais plus fort) ; il faut un **puits d'équipement** en plus des consommables pour que la demande
se renouvelle : piste retenue, les **essences** (§ 9.2 : détruire un objet donne l'essence d'une de
ses statistiques au hasard, qui sert à essayer d'en améliorer un autre).

**Artisans et profits.** Rien n'empêche un artisan au maximum de farmer lui-même et de revendre
cher : c'est sa récompense. Les limites viennent de la concurrence des autres artisans, du temps
(les ressources de plusieurs éléments et zones l'obligent à en acheter, ce qui fait vivre les
joueurs sans métier), du plafond de prix (le butin offre une alternative à puissance égale) et des
taxes. L'artisan gagne de l'argent sans en créer : la surveillance économique porte sur les brumes
créées par les monstres et les PNJ, pas sur la richesse des joueurs.

**Monter ses métiers soi-même.** Possible, mais plus lent qu'acheter : ressources croisées entre
éléments et zones, niveau 100 long, marge de maîtrise du spécialiste. Une limite du nombre de
métiers à haut niveau reste en réserve si le marché ne prend pas. En solo (alphas), le joueur monte
ses métiers lui-même ; ces leviers ne valent qu'en multijoueur.

**Taxes et Trésor des villes.** La taxe de vente **détruit** les brumes (puits), mais le **montant
réellement perçu** est compté dans le **Trésor** de la ville du marché (Brumerive, Crasse-Roc,
Sylvebrume, Hautepierre). À des seuils, le Trésor débloque des **chantiers** (pont, boutique, décor
de fête) ou une semaine de **bonus** (récolte, XP de métier, Pierres de Passage moins chères), jamais
des brumes redistribuées. Précédents : la reconstruction d'Ishgard (FFXIV), les projets de Guild
Wars 2. Parodie : le Trésor est géré par le syndicat des gobelins, qui fait grève quand les recettes
baissent et organise un banquet quand elles montent. Aucun service de base ne dépend d'un chantier.

Pour éviter qu'une seule ville rafle tout :

1. **bonus utiles sur place seulement** (le bonus d'une ville vaut pour sa zone) ;
2. **marchés à spécialités** (Flamme à Crasse-Roc, Givre et Acier à Sylvebrume, Tempête à
   Brumerive), comme les hôtels de vente par catégorie de Dofus Rétro ;
3. en réserve : **taxe progressive selon l'affluence**, **seuils croissants** et Trésor qui baisse
   un peu chaque semaine, **événement de relance** pour la ville la plus pauvre.

Hautepierre peut rester la capitale commerçante, avec les bonus de sa zone.

### 13.7 Métiers de guilde (pistes)

Une guilde choisit **un seul métier de guilde** à la fois : elle prend une identité, et les guildes
ont besoin les unes des autres. Un métier de guilde n'a sa place que s'il **vend un service aux
autres guildes**. Ses bonus sont de **prestige et de confort**, pas de puissance de combat (les
avantages de guilde de World of Warcraft, retirés en 2014, poussaient tout le monde vers les grosses
guildes). Métiers retenus par l'auteur :

- **Commerçant** : ouvre un **comptoir** dans une **galerie marchande instanciée** (comme les
  maisons de Dofus) : un bâtiment en ville, une porte, et à la porte le choix du commerce (enseignes,
  recherche, favoris). Coût : **loyer fixe** par semaine plus une **taxe réduite** (rentable seulement
  au-delà d'un certain volume ; loyer impayé, comptoir fermé), versés au Trésor de la ville. L'avantage
  du comptoir n'est pas le prix mais la vitrine, les commandes sur mesure de chefs-d'œuvre et la
  réputation. Un étal partagé à loyer bas reste accessible aux petites guildes. Enseigne composée
  comme les noms d'objets (« Aux Haches Grincheuses »), vendeur PNJ gobelin syndiqué qui réclame ses
  pauses.
  - **Registre commun des commerces** (borne en ville puis interface) : on cherche un produit, le
    registre dit qui le vend, à quel prix et où ; bouton « s'y rendre » qui pose une épingle (comme
    les liens de quête) ; pas d'achat à distance. Les consommables du quotidien restent à l'hôtel de
    vente public.
  - **Avis des clients** : seul un **achat vérifié** permet de noter, une fois par boutique et par
    période ; **pas de texte libre** mais une note et des phrases toutes faites (« Prix de gobelin »,
    « Le vendeur m'a regardé de haut ») ; la guilde répond (phrases toutes faites) mais ne masque
    rien. À côté, des mesures automatiques : clients différents, part de clients qui reviennent.
    Contre le sabotage : le poids d'une note suit le montant de l'achat ; membres et guildes rivales
    de la même catégorie, comptes récents ou de bas niveau comptent peu ; médiane et répartition
    affichées, notes anciennes moins lourdes ; vagues suspectes mises de côté par le serveur.
- **Raid** : progresse par accomplissements en donjon (donjons terminés, puis exploits : premier du
  serveur, sans mort, en temps limité, à peu de joueurs). Bonus : titres, trophées de boss dans la
  maison de guilde, **instance de guilde** des donjons à un palier de réputation (§ 12.4),
  classement, accès direct aux entrées de donjon, réparations moins chères ; un
  éventuel bonus de combat reste petit, plafonné et limité aux donjons. Les butins de boss servent
  aux lignes PA, PM et Portée des chefs-d'œuvre : **contrats** de livraison avec les guildes
  commerçantes. Le passage de donjon peut être proposé comme service dans le registre des commerces.
  Parodie : une « Compagnie des Héros Autoproclamés » aux trophées « légèrement exagérés ».
- **Académie** : parrainage des nouveaux joueurs, bonus quand un filleul progresse ou termine un
  donjon (lien avec le mode mentor, § 13.2). Diplômes remis par des elfes snobs.
- **Exploitants** : instances de métier de guilde (champs, jardins, mines du § 10.3), rendement accru,
  contrats de livraison de ressources. « Coopérative agricole », réunion de bureau obligatoire avant
  chaque récolte.

**Coffre et cotisation de guilde** (décision de l'auteur, 23/10/2026) : une **cotisation
automatique en brumes**, un pourcentage des brumes gagnées par chaque membre, fixé par la guilde
(plafonné), plutôt qu'une cotisation manuelle (personne ne court après les retardataires ; même
principe que les taxes de guilde d'Albion et d'EVE ou le don d'XP de Dofus). Le coffre a des
**limites de retrait par rang et par jour** et un **journal** visible de tous les membres, contre le
vol par un officier. Usages selon le métier de guilde : loyer du comptoir (commerçant), réparations
et rééquipement après les donjons (raid), kits de départ des filleuls (académie), engrais des
instances (exploitants). Parodie : le journal est tenu par un gobelin trésorier syndiqué.

**Utilisation de l'argent de guilde** (demande de l'auteur) :

- **Achats de guilde** : le meneur ou les officiers achètent avec l'argent de guilde des
  **consommables** et des **ressources de guilde**, rangés dans le coffre. Ils ne vont pas dans
  l'inventaire personnel des membres, sauf sous condition : les consommables ne se récupèrent que
  **pendant un raid** (ou une sortie de guilde), les ressources que **lors d'un craft** pour la
  guilde, etc. Ce qui n'est pas utilisé revient au coffre ; rien ne se revend.
- **Registre d'utilisation** : le coffre note **qui utilise quoi et quand** (achat, retrait,
  consommation en raid, ressource employée dans un craft), consultable par tous les membres.
- **Frais de guilde** : l'argent de guilde paie la **cotisation du métier de guilde**, le **loyer**
  du comptoir et la **cotisation des instances d'exploitants** (§ 10.3). Si le coffre ne suffit pas à
  l'échéance, le service est suspendu jusqu'au paiement.

**Investissement de guilde** (demande de l'auteur, 08/11/2026, pas encore codé) : un membre peut
**investir des brumes** dans sa guilde. Chaque semaine, la guilde reçoit **10 %** des brumes
investies en **brumes de guilde**, qui servent aux **achats pour la guilde** : maison de guilde,
zones de chasse, instances de récolte (instances d'exploitants, § 10.3), etc. **Pas d'intérêts
composés** : seules les brumes investies rapportent, jamais les brumes de guilde gagnées. Exemple :
10 000 brumes investies rapportent 1 000 brumes de guilde chaque semaine.

Réponses de l'auteur (08/11/2026) : un membre peut **retirer** son investissement **sans délai**.
S'il **quitte** la guilde ou en est **expulsé**, il **récupère sa mise**. Les brumes investies sont
**bloquées et récupérables**.

- **Pas de plafond** (10/11/2026) : on ne limite pas les joueurs ; les guildes fortunées ont des
  achats **très chers** (maison, atelier ou instance de récolte de guilde à plusieurs centaines de
  milliers, voire millions de brumes de guilde), donc des objectifs longs à atteindre ; les petites
  guildes ont des dépenses moins onéreuses.
- **Chaque dépôt est un investissement unique et indivisible**, avec son propre compteur de
  **7 jours** : il rapporte ses 10 % une fois resté **une semaine entière** dans le coffre, puis le
  compteur repart à 0. Le **retrait** est libre, mais d'un dépôt entier (pas de fraction) et sans
  intérêts pour la semaine entamée. Exemple : 1 000 brumes déposées le lundi et 2 000 le mercredi
  rapportent 100 le lundi suivant et 200 le mercredi suivant ; le joueur peut retirer 1 000, 2 000
  ou 3 000, rien d'autre. Au départ ou à l'expulsion, la semaine entamée de chaque dépôt ne
  rapporte rien.
- **Les intérêts vont à la guilde, jamais au joueur** : brumes de guilde utilisables seulement pour
  les activités de guilde et **non échangeables** contre des brumes normales.

Les brumes de guilde sont une **monnaie propre aux guildes**, hors du système des brumes normales
(distinctes de l'argent du coffre, donc hors de la surveillance des brumes créées, § 13.6) ; elles peuvent payer **loyers et cotisations**,
mais seulement ceux **liés aux activités de la guilde**.

**Zones de chasse de guilde** (demande de l'auteur, 09/11/2026, pas encore codé) : les **brumes de
guilde** ouvrent une **instance de zone de chasse** propre à la guilde (2 000 brumes de guilde la
session), que tous les membres peuvent rejoindre ; règles au § 6.3.

**Compteurs de ressources de guilde** (demande de l'auteur, 09/11/2026, pas encore codé) : dans les
**zones de chasse de guilde** (§ 6.3) et les **instances de récolte de la guilde** (§ 10.3), les
ressources obtenues par les membres alimentent un **compteur par type de ressource**, propre à la
guilde, partagé entre tous ses membres et **conservé entre les sessions**. Chaque cumul de **100**
ressources de monstre identiques, ou de **20** ressources de récolte identiques, ajoute
automatiquement **1** ressource de ce type au **coffre de guilde**, **quelle que soit sa rareté**.
Les joueurs gardent **tous** leurs gains : le but est d'encourager la coopération et de constituer un
stock pour financer les activités de la guilde.

**Armurerie de guilde : fabrication et réservation** (demande de l'auteur, 10/11/2026, pas encore
codé) : les **ressources du coffre de guilde** (achats de guilde, compteurs de ressources) servent
aux **artisans de la guilde** à fabriquer des équipements **réservés aux membres**. La fabrication
**consomme définitivement** les ressources du coffre. Les équipements obtenus rejoignent une
**armurerie commune** et restent la **propriété de la guilde** : ni vendus, ni échangés avec des
joueurs extérieurs.

Réservation :

- chaque membre peut réserver un équipement pour une **durée identique quel que soit
  l'équipement** ; la durée de prêt est comprise entre **une et deux semaines** au plus par joueur ;
- un joueur ne peut réserver à nouveau le même équipement **qu'à la fin de sa période de prêt** :
  si **personne n'attend**, il peut le reprendre pour une nouvelle période ; s'il existe une **file
  d'attente**, le membre suivant devient **prioritaire** ;
- la durée s'écoule en **temps réel**, même si le joueur ne se connecte pas ;
- le joueur **restitue** l'équipement à la fin de sa période ou quand il **quitte la guilde**.

But : valoriser les ressources collectives, donner un rôle aux artisans et partager l'équipement
entre les membres, **sans injecter ces objets dans l'économie marchande** du serveur.

Réponses de l'auteur (10/11/2026) :

- **durée** : la même pour tout l'équipement, quelle que soit sa rareté ; le meneur et les officiers
  choisissent des prêts d'**une** ou de **deux semaines**, selon la demande de leurs joueurs ;
- **fabrication** : tout artisan de la guilde peut fabriquer pour l'armurerie s'il en a le **droit**
  dans ses **droits de membre** ; la **file d'attente** est gérée par le jeu, **sans priorité** entre
  les joueurs (premier arrivé, premier servi) ;
- **restitution automatique** à l'heure prévue ; si le joueur est **en combat**, l'objet quitte son
  inventaire mais il en **garde les statistiques jusqu'à la fin du combat** ;
- **pas de limite** de réservations simultanées pour l'instant (à équilibrer si besoin) ;
- **pas de renouvellement automatique** : le joueur doit redemander l'équipement.

Autres pistes, non retenues pour l'instant : caravaniers (transport entre villes, escortes),
écuries (location de montures), chasseurs de primes (tableau de contrats), cartographes (chasses aux
trésors), bâtisseurs (chantiers du Trésor), taverniers (tournois, festins). On officialisera de
préférence ce que les joueurs feront déjà d'eux-mêmes.
---

## 14. Direction artistique, audio, interface

### 14.1 Graphisme

- **2D isométrique**, tuiles en losange de **64×32 px** ([décision 0004](decisions/0004-grille-isometrique.md)).
- Style **dessiné, couleurs chaudes et saturées**, contours marqués, proche du vectoriel de Dofus
  Rétro ; palette par région (verts doux à Brumerive, gris et ocre à Hautepierre, noir et braise dans
  les Marches Cendrées).
- **Couleurs par zone :** Brumerive verte et lumineuse, Crasse-Roc (gobelins) terne et sombre,
  Sylvebrume (elfes) fraîche ; la densité d'arbres s'ajuste à chaque zone.
- **Personnages :** proportions **normales** (pas de style « chibi » : tête d'environ 1/5,5 de la
  hauteur, comme dans Dofus Rétro), environ 66 px de haut à l'écran pour des cases de 64 × 32. Animés en 8 directions (4 dessinées + symétrie), animations :
  repos, marche, course, attaque, sort, dégât, mort, récolte.
- **Personnalisation :** couleurs du personnage par zones de teinte ; équipements visibles.
- **Pipeline (prototype) :** images vectorielles SVG dans `game/art/`, rendues par le jeu. Les SVG
  sont des modèles à couleurs remplaçables (peau, tunique, cheveux…), ce qui donne races, tenues et
  PNJ à partir des mêmes dessins. Les personnages sont **articulés** (jambes, torse, bras, tête, arme,
  accessoires) et animés par le code, à la manière des animations Flash de Dofus Rétro : repos
  (respiration), marche, attaque. Pas de quadrillage hors combat. Voir `game/art/README.md`.

### 14.2 Audio

- Musique orchestrale et folk (cordes, flûtes, cornemuses, chœurs pour les moments épiques), un thème
  par région, un thème de combat, un thème de boss.
- **Fait le 22/11/2026** : une musique de fond pour tout le jeu (*Cobblestone Afternoon*,
  `art/musique/`), en boucle depuis le menu principal (`Options.apply`) ; options : volume de la musique
  (0 à 100 %) et interrupteur pour la couper, retenus dans `user://options.cfg`. Lecture en mode « flux » (`PLAYBACK_TYPE_STREAM`) :
  dans le navigateur, le mode « échantillon » par défaut ne bouclait pas. Le navigateur ne joue le son qu’après un premier clic.
- Bruitages courts et lisibles pour chaque type de sort et d'impact.

### 14.3 Interface (inspirée de Dofus Rétro)

- **Mode tactique en combat** (comme dans Dofus) : un bouton du combat bascule vers une vue
  simplifiée de la grille, pour lire le terrain sans le décor : cases à plat bien délimitées,
  obstacles en blocs pleins (ceux qui bloquent la vue distingués de ceux qui ne bloquent que le
  passage, comme l'eau, dessinée en trou), arbres et grands décors masqués, combattants en pions ou silhouettes
  lisibles ; portées, zones et glyphes restent affichées. Le choix est retenu d'un combat à l'autre.
  *Fait* : icône en damier gris de la barre de combat ou touche T, aussi dans les options. Les combattants
  restent dessinés par défaut ; l'option « Pions en mode tactique » les remplace par des pions
  (cercle de la couleur du camp, initiale, PV).
- **Fenêtres à taille fixe** : une fenêtre garde toujours sa taille ; ce qui ne tient pas (fiche
  d'objet et sa panoplie, texte de quête, réplique d'un PNJ, liste des Pierres de Passage) défile
  dedans, et un titre trop long est coupé par « … ». *Fait* pour toutes les fenêtres
  (`UiTheme.scroll_area`, test `test_fenetres_a_taille_fixe`). **Socle commun (12/11/2026, décision
  de l'auteur)** : toutes les fenêtres qui s'ouvrent ont la même grande taille (celle de l'Enclume,
  `UiTheme.WINDOW_SIZE` 1120 × 610), centrée ; elles peuvent couvrir la carte, les bandes et la barre du
  bas (« rien ne recouvre la carte » ne vaut que pour l'interface permanente) ; même cadre, même en-tête
  (titre, infos, ×) et mêmes onglets (`UiTheme.window_frame`, `header_add`, `tabs`) ; le thème bois et
  or s'applique enfin aussi aux fenêtres et barres posées dans un CanvasLayer (boutons encadrés).
- **Thèmes de couleurs** (12/11/2026, demande de l'auteur) : Pierre et argent (défaut, choix de l'auteur),
  Bois et or, Ardoise et acier, Forêt et mousse (`UiTheme.THEMES` : fonds, liserés, boutons, listes ; l'or des titres et les
  textes restent communs). Choix dans les options, appliqué en direct (`UiTheme.set_theme`, styles des
  fenêtres recolorés par `UiTheme.themed`) et gardé (`Options.ui_theme`). Options réorganisées en
  sections : Affichage (thème, plein écran, taille), Son, Combat, En ligne et tests.
- **Finitions des fenêtres** (12/11/2026, suite de l'audit) : un bouton grisé dit pourquoi dans sa bulle
  (`UiTheme.lock` : « Il vous manque 103 brumes. », « Objet porté : retirez-le d'abord… », « Impossible pendant
  un combat. ») ; les listes n'affichent que des lignes entières et une consigne grisée quand elles sont vides
  (`UiTheme.list_helpers` : inventaire, boutique, échange, sac de l'Enclume) ; bulle avec le nom entier des
  emplacements d'équipement, du repère de la minicarte et de l'ordre de jeu ; historique des infusions vide
  expliqué. Le vert est gardé aux gains et réussites (et à la rareté « peu commun ») : messages de la boutique
  en texte normal, état de l'échange doré quand l'autre joueur attend votre validation.
- **Fenêtres une à une** (12/11/2026, fin de l'audit) : Amis en deux colonnes (amis, ignorés), statut sous le
  pseudo, retrait confirmé par un second clic ; proposition de quête avec le PNJ en pied ; aide-mémoire des
  touches dans les options ; inventaire : sac plein signalé (orange), compteur de chaque onglet, consigne du
  détail vide ; Enclume : aide du bas selon l'onglet, mode d'emploi des essences ; boutique : fiche comparée
  à l'équipement porté ; échange : les deux offres de même forme (« validée » dans leur titre) ; sorts : maîtrise
  encadrée avec ce que donnent les rangs suivants ; quêtes : section Terminées toujours là, « Suivre » près du titre ;
  carte du monde : onglets dans l'ordre des zones (départ, Hautepierre, puis les autres), noms des petites
  zones sans chevauchement, épingles en haut à gauche des cases ; minicarte : cases vides du bord du monde
  marquées ; nom de la carte seul en haut de la bande gauche (la zone est sur la minicarte) ; chat : onglets en
  toutes lettres, bouton Replier / Déplier, canal écrit en tête des messages dans Tout ; textes flottants
  d'une même case empilés ; dernier message de la bande droite gardé, estompé ; fenêtres créées par le code
  au-dessus de l'interface permanente.
- **Menu pause** (Échap quand aucune fenêtre n'est ouverte) : le jeu s'arrête ; reprendre, options,
  retour au menu principal (sauvegardé, pas pendant un combat), quitter. **Options** (menu principal
  ou pause) : thème de couleurs, volume, plein écran, taille de la fenêtre, mode tactique, pions en mode tactique ; gardées hors sauvegarde.

- **Bandeau bas** (180 px) **:** historique (futur chat) à gauche, PV dans un cœur rouge qui se vide, PA dans une étoile bleue, PM
  dans une case verte, barre de sorts en combat (icônes avec raccourci et coût en PA ; depuis le 20/11/2026, deux lignes d'au moins 10 sorts l'arme et le sort de race l'un sur l'autre à gauche, un peu à l'écart ; depuis le 25/11/2026, chaque sort se glisse sur la case de son choix, même vide, l'occupant prenant sa place, en combat comme avant, places gardées par classe dans le personnage, commande `ranger_sorts`, protocole v28, `CombatHud.bar_layout` ; raccourcis par ligne depuis la 1re case, colonne à l'écart comprise : ² & é " ' ( - è _ ç à ) =, avec Ctrl pour la 2e ligne, par position des touches quel que soit le clavier, `CombatHud._key_place`), **barre
  d'objets hors combat** (8 emplacements, pour les consommables : seulement montrée tant qu'il n'y
  en a pas ; ni objet ni équipement utilisable en combat), boutons de menus (inventaire,
  caractéristiques, sorts, quêtes, métiers, carte, amis, guilde). Le bandeau reste affiché en
  exploration, avec le bouton « S'asseoir » ; les sorts s'y consultent dans leur fenêtre (S). Raccourcis des
  sorts : 1 à 0, ou la même rangée d'un clavier AZERTY sans Maj (& é " ' ( - è _ ç à).
- **Rythme du combat :** pendant son tour, le joueur n'attend pas la fin des textes flottants et
  des animations de ses sorts (seules ses marches se jouent jusqu'au bout ; les textes au même
  endroit se décalent un peu). Pendant une marche, il peut déjà choisir ses sorts et leurs cibles,
  un déplacement ou la fin du tour : jusqu'à 5 actions gardées, envoyées dans l'ordre à l'arrivée
  et jugées par le noyau à ce moment-là (`MapView._plan`). Les tours des monstres gardent leur
  rythme, pour rester lisibles.
- **Fenêtres :** inventaire avec poupée d'équipement et sac en trois onglets (Équipements,
  Consommables, Ressources, objets de quête compris), fiche de caractéristiques, grimoire de sorts,
  journal de quêtes, fenêtre de métier, carte du monde (touche M), amis (F), échange entre joueurs (§ 16.5, M4).
- **Infobulles d'objets** (sac, coffre, marchand) : l'objet, puis sa comparaison avec l'objet porté
  qu'il remplacerait (le premier emplacement libre, sinon le premier : anneau de gauche), stat par
  stat, gains en vert et pertes en rouge ; plages pour un article de marchand, dégâts moyens pour une
  arme ; « Emplacement libre » si rien n'est porté.
- **Aucune interface sur la zone de jeu**, comme Dofus 2 (`client/world/screen_layout.gd`) : la
  carte tient entre trois bordures, deux **bandes latérales** (150 px au moins) et la barre du bas ;
  pas de bandeau en haut, la carte monte jusqu'au bord de l'écran. Une carte standard (1216 × 544) est plus
  large qu'un écran 16:9 : elle est dessinée à l'échelle qui la fait tenir entre les bandes
  (≈ 81 % en 1280 × 720). Sur un écran plus large, la carte grandit jusqu'à toucher le haut de
  l'écran (≈ 99 % en 1600 × 720), puis le surplus élargit les bandes ; sur un écran plus haut, la
  carte se pose sur la barre et le surplus reste en haut, où débordent arbres et toits ; un
  intérieur garde la même échelle, centré. Les bandes sont opaques et cachent le décor qui déborde de la carte.
- **Bande gauche** : le **nom de la carte** en haut, puis la **minicarte** (la carte du monde en réduit, 5 × 5 cartes par défaut, § 3)
  autour de la carte actuelle ; un clic dessus ouvre la carte du monde, hors combat), puis le
  **suivi de la quête** : son nom et cinq objectifs à faire au plus (« (+n) » s'il en reste
  d'autres), repliable ; un clic ouvre le journal (hors combat). Les deux restent en combat.
- **Bande droite** : en haut, les **messages** (« À vous de jouer », repère posé, objectif
  rempli…), qui s'effacent seuls ; dessous, en combat, l'**ordre de jeu** en colonne ; hors combat, un résumé du
  personnage (nom, palier de réputation, race et Voie, jauge de réputation, brumes).
- **Repères de quête** : dans la proposition d'une quête et le journal, les noms des PNJ, des
  cartes et des zones sont des liens (en bleu). Un clic pose un repère, une épingle sur la carte
  du monde (ouverte sur sa zone) et la minicarte (une flèche au bord s'il est plus loin dans la
  zone) : là où est le PNJ (devant la porte s'il est dans une maison), la carte, ou la Pierre de
  Passage de la zone. Un seul repère à la fois ; le même nom recliqué, le bouton « Retirer le
  repère » de la carte du monde ou l'arrivée sur sa carte le retirent.
- **Objectif de la quête suivie** : une épingle jaune, posée et déplacée toute seule, sur la carte
  du monde et la minicarte, à l'endroit du premier objectif à faire : la carte à atteindre, le PNJ
  à qui parler, la carte la plus proche (dans la zone du joueur) où vit le monstre à vaincre ou
  pousse la ressource, celle des monstres qui lâchent l'objet à apporter tant qu'il en manque, puis
  le PNJ. Rien pour fabriquer ou équiper (`QuestLinks.objective_pin`).
- **En combat :** ordre de jeu dans la bande droite (une ligne par combattant vivant : son
  portrait dans un petit cadre à la couleur de son camp, sa barre de PV en bas, cadre doré pour
  celui qui joue ; son nom, doré à son tour, et ses PV), prévisualisation de portée et de zone, **dégâts et soins
  estimés** au-dessus de chaque combattant que toucherait le sort visé (fourchette sans coup
  critique, à la couleur de l'élément ; soins limités aux PV qui manquent), **clic droit sur un
  sort** pour le lancer sur soi, bouton « fin de tour ». Au survol d'un combattant, ses informations (nom, niveau pour un monstre, PV, PA, PM,
  résistances aux 6 éléments) remplacent la barre de sorts, comme dans Dofus Rétro. Au survol d'un
  **ennemi**, les cases qu'il peut atteindre s'affichent en vert cerné (avec ses PM restants pendant son
  tour, sinon ceux de son prochain tour, `Combat.movement_zone`), comme la portée de déplacement du
  joueur ; elles s'effacent quand la souris le quitte. Quand un sort est choisi, aucune portée de
  déplacement ne s'affiche (ni celle du joueur ni celle d'un ennemi) : seulement la portée du sort.
  **Historique du combat** (canal Combat de l'historique commun, ci-dessous) : début de chaque tour, sorts lancés
  (coups critiques), dégâts, soins et boucliers à la couleur de leur élément, bonus, malus, poisons
  et PM retirés (avec le sort qui les a posés), glyphes et pièges posés ou déclenchés, poussées,
  changements de phase, combattants vaincus. Un piège ennemi reste secret, dans l'historique comme
  sur la carte. Les **chiffres flottants** (dégâts, soins, boucliers, poisons) prennent aussi la
  couleur de leur élément (un choc, sans élément, reste rouge), comme les **glyphes** au sol
  (celle de leur premier effet chiffré ; sans élément, la couleur du camp). Au **survol d'une glyphe** (des deux camps) ou d'un piège allié : nom du sort, qui
  l'a lancé, camp, et pour une glyphe les tours restants.
- **Historique commun** (`client/ui/message_log.gd`), à gauche de la barre du bas, en
  combat comme en exploration (repliable, touche H, état gardé pendant la partie). Chaque message
  est rangé dans un **canal** : *Combat* (rien ne s'efface entre deux combats, un séparateur
  « Nouveau combat » marque le début de chacun) et *Commerce* (achats et ventes : objet, quantité,
  marchand, brumes dépensées ou gagnées). Des onglets filtrent un canal, « Tout » les mêle ; chaque
  canal garde ses 300 dernières lignes, si bien qu'un long combat ne chasse pas le commerce.
  **Chat** (en ligne, jalon M3) : les canaux *Local*, *Groupe*, *Commerce*, *Recrut.* et *Privé*
  s'ajoutent comme onglets, chacun de sa couleur ; un message porte le nom de son auteur, cliquable
  (message privé, invitation, suivre). *Commerce* mêle les achats et ventes chez les marchands et
  les annonces des joueurs. Sous le texte, une **ligne de saisie** : Entrée l'ouvre et l'envoie
  (Entrée à vide la referme), le message part sur le canal de l'onglet ouvert ou sur celui de son
  préfixe (`/l`, `/g`, `/c`, `/rec`, `/w Pseudo`, `/r` pour répondre au dernier privé ; un pseudo peut
  contenir des espaces, `/w Soso la fusée salut` va bien à « Soso la fusée »). Pendant la
  saisie, les raccourcis de l'interface (I, H, Q, sorts…) se taisent. Les messages viennent du
  serveur, le client ne faisant que les ranger. Il est à la place du chat de Dofus.
- **Boutique** : barre de recherche au-dessus de la liste (achat et vente) ; chaque mot doit
  apparaître dans le nom ou le type de l'objet, sans tenir compte des majuscules ni des accents.
- Interface redimensionnable, lisible en 1280×720 minimum.

### 14.4 Encyclopédie (long terme)

Une fenêtre qui regroupe tout ce que le joueur peut vouloir vérifier sans quitter le jeu, avec une
recherche et des liens entre les fiches (un objet renvoie aux monstres qui le lâchent, un monstre à
ses objets) :

- **Objets** : icône, type, niveau, rareté, jets possibles, conditions, attaque des armes, panoplie
  et ses bonus, et comment l'obtenir (butin de quels monstres, recette de quel métier, marchand).
- **Monstres** : apparence, niveau, PV, PA, PM, résistances, sorts, butin avec les taux, zones où
  il vit, son élite et son butin.
- **Classes (Voies) et races** : rôle, éléments, sorts avec leur fiche, passif et sort racial ;
  plus tard les Voies Miroir.
- **Bestiaire** : la fiche d'un monstre se remplit un peu plus à chaque combat contre lui
  (silhouette et « ? » tant qu'on ne l'a pas croisé). Elle est complète en une dizaine de combats au
  plus, pour ne jamais devoir farmer une famille pendant des heures. Paliers proposés (combats
  gagnés contre ce monstre) :

  | Combats | Ce qui se révèle |
  |---|---|
  | 1 | Nom, apparence, niveau, description |
  | 2 | PV, PA, PM, initiative |
  | 3 | Résistances aux 6 éléments |
  | 5 | Sorts (avec leur fiche) |
  | 7 | Objets du butin (sans les taux) |
  | 10 | Taux de butin, zones où il vit, son élite (fiche complète) |

  Les objets et les classes restent visibles d'emblée.

- **Trophées de chasse** (décision de l'auteur, 23/10/2026 ; argumentaire dans l'avis de designer
  `avis/bestiaire_bonus_avis_designer.md` des fichiers du projet) : à côté de la connaissance, qui
  ne donne que de l'information, un second compteur par **famille** compte les **monstres vaincus**
  (l'élite compte pour 5). Paliers indicatifs, à ajuster selon la fréquence et la durée des combats
  contre la famille :

  | Palier | Monstres vaincus | Récompense |
  |---|---|---|
  | Bronze | 25 | +10 prospection contre la famille |
  | Argent | 75 | +20 prospection contre la famille (au total), objet d'apparence à l'effigie de la famille |
  | Or | 150, dont l'élite au moins une fois | familier à l'effigie de la famille, titre, trophée |

  - **La prospection contre la famille est la seule récompense de statistique** : elle ne s'applique
    qu'au butin des monstres de cette famille (élite comprise). Pas de dégâts ni de résistances
    contre la famille, pas de bonus global : le bestiaire ne rend personne plus fort en combat et
    n'est jamais obligatoire ; il fait du chasseur un fournisseur des artisans.
  - **Le reste est cosmétique, pour les collectionneurs** : équipements d'apparence (tenue affichée
    par-dessus l'équipement porté, sans statistique) et familiers décoratifs à l'effigie de la
    famille (chapeau d'épouvantail, bonnet en peau de loup, petite morille boudeuse qui suit le
    joueur…), titres parodiques sous le nom (« Ami des champignons, pas réciproque », « Ne passe
    plus sous les ponts »), trophées pour la future maison ou le comptoir de guilde.
  - En groupe, **tous les joueurs du combat** comptent chaque monstre vaincu. Les monstres trop bas
    pour le joueur (plus de 10 niveaux en dessous, à régler) ne comptent pas.
  - Mini-boss : pas de compteur, une entrée « vaincu une fois / dix fois » avec titre et trophée.
    Variantes cendrées : entrée à part.
  - Demande deux systèmes nouveaux : un **emplacement d'apparence** et des **familiers décoratifs**.

Les fiches sont générées à partir des données du jeu (`game/data/`), sans texte à tenir à jour à
la main.

---

## 15. Propriété intellectuelle

Le jeu est **inspiré** de Dofus et du Seigneur des Anneaux, il ne doit **rien en reprendre
directement** :

- **Pas de noms, lieux ou personnages de Tolkien** (Hobbit, Mordor, Sauron, Gondor, Anneau unique,
  etc.). Certains termes sont des marques déposées (par ex. « Hobbit », « Ent ») ; les termes
  génériques (Elfe, Nain, Orque, Géant, Lutin, Squelette…) peuvent être utilisés.
- **Pas d'assets, noms ou mécaniques nommées d'Ankama** (Kamas, Zaap, Iop, Wabbit…). Les mécaniques
  génériques (PA/PM, grille, prospection) ne sont pas protégeables en tant que telles, mais leurs noms
  et leur présentation exacte doivent être les nôtres.
- Avant toute publication : vérifier les noms retenus (recherche de marques, moteurs de recherche) et
  tenir un registre des assets tiers et de leurs licences (`game/assets/CREDITS.md`).

---

## 16. Architecture technique

### 16.1 Principe directeur

> **Le solo est un serveur local.** La logique de jeu (règles de combat, inventaire, quêtes, butin)
> vit dans un **noyau** indépendant de l'affichage. Le client affiche et envoie des **commandes** ; le
> noyau les valide et renvoie des **événements**. En solo, le noyau tourne dans le même processus ; en
> multi, il tourne sur le serveur. Ce choix est la condition pour passer en ligne sans tout réécrire.

```
┌────────────── Client ───────────────┐        ┌──────────── Serveur (multi) ────────────┐
│ Rendu iso, UI, audio, entrées       │        │ Passerelle (auth, sessions, websocket)  │
│        │ commandes   ▲ événements   │ réseau │ Gestionnaire d'instances                │
│        ▼             │              │ ◄────► │ Noyau de jeu (même code que le solo)    │
│  Noyau de jeu (solo, en local)      │        │ Persistance (PostgreSQL), cache (Redis) │
└─────────────────────────────────────┘        └──────────────────────────────────────────┘
                 ▲                                          ▲
                 └──── Données de contenu (JSON / YAML) ────┘
```

### 16.2 Choix de moteur

> **Décision : Godot 4 + GDScript** — voir [0001](decisions/0001-moteur-godot-4.md) et
> [0002](decisions/0002-langage-gdscript.md).

| Option | Avantages | Inconvénients |
|---|---|---|
| **Godot 4 (GDScript ou C#)** — ✅ *retenu* | Gratuit et libre, très bon en 2D/isométrique (TileMap), export PC et web, serveur sans affichage possible, même langage côté client et serveur | Réseau MMO à construire soi-même |
| TypeScript : Phaser (client) + Node/Colyseus (serveur) | Code partagé client/serveur trivial, natif navigateur, Colyseus gère salles et instances | Outils d'édition de niveaux moins intégrés, performances 2D moindres |
| Unity (C#) | Écosystème énorme | Licence, lourd pour de la 2D iso, historique de changements de licence |

### 16.3 Contenu piloté par les données

Races, classes, sorts, monstres, objets, recettes, quêtes, cartes et tables de butin sont décrits dans
des **fichiers JSON** (`game/data/`, [décision 0003](decisions/0003-donnees-json.md)), vérifiés en CI, éditables sans recompiler. Voir les
exemples en [annexe](#20-annexes--formats-de-données).

### 16.4 Qualité

- Tests automatisés du noyau (règles de combat, calculs de dégâts, butin, quêtes).
- **Combat déterministe** à partir d'une graine aléatoire, pour rejouer et déboguer un combat.
- Intégration continue (GitHub Actions) : tests + validation des fichiers de données à chaque push.

### 16.5 Plan d'architecture multijoueur

> **Statut : plan validé par l'auteur le 26/10/2026** (les sept décisions de fin de section, et
> un hébergement gratuit pour les tests). **M0 fait le 26/10/2026** (voir « Où en est M0 » plus
> bas) ; **prototype M1 en place le 26/10/2026** (« Où en est M1 »), essayé chez l'auteur ;
> **M2 (combat de groupe) codé le 26/10/2026, clos le 27/10/2026** (« Où en est M2 ») ;
> **M3 (social) en cours** (« Préparation de M3 », découpage validé le 27/10/2026) : **M3 codé le
> 27/10/2026** (chat, amis et ignorés, signalement : « Où en est M3 »), à essayer à plusieurs.
> **M4 (commerce) commencé le 28/10/2026 par l'échange entre joueurs** (« Où en est M4 ») ; l'hôtel
> des ventes et le journal complet des transactions viendront ensuite.

#### Quand

Le plus tôt possible une fois la boucle solo stable, et **avant d'ajouter beaucoup de contenu**
(Phase 3 : six races, cinq classes, donjons) : chaque système écrit pour un seul joueur devra être
repris pour le serveur. Calendrier proposé :

1. **Pendant l'alpha test 1** : jalon M0 (préparer le noyau), sans rien changer pour les testeurs.
2. **Juste après** : jalon M1 (prototype minimal), en parallèle de l'alpha test 2 (progression,
   art et son), qui touche surtout au contenu et à l'affichage.
3. **Phase 3 après M2** (combat de groupe) : le nouveau contenu s'écrit alors directement pour le
   multi. Les phases 3 et 4 du § 17 s'inversent donc en partie.

#### L'existant

Ce qui aide (le § 16.1 a été suivi depuis le début) :

- le noyau `game/core/` ne dépend pas de l'affichage ; le client envoie des commandes
  (`World.execute`) et reçoit des événements, des `Dictionary` décrits dans `Protocol` ;
- la partie entière se sauvegarde en un dictionnaire (`World.save_data`, `World.from_save`,
  `Character.to_dict`), ce qui donne déjà le format stocké côté serveur ;
- le butin est déjà tiré entre plusieurs joueurs (`Loot.roll` : limite par monstre, ordre de
  prospection) ;
- l'historique a déjà des canaux, un auteur et des canaux prévus pour le chat (§ 14.3 ; la commande s'appelle « écrire », `parler` étant celle des PNJ) ;
- le contenu est en JSON, lu de la même façon par le client et par le serveur ;
- les combats ont leur propre générateur aléatoire (`Combat.rng`) : avec une graine notée, un combat
  se rejoue à l'identique pour déboguer (§ 16.4).

Ce qu'il faut reprendre :

- **`World` ne connaît qu'un joueur** (`World.PLAYER_ID`, un seul `character`). Il mélange l'état
  d'une carte, partagé par tous ceux qui s'y trouvent (groupes de monstres et leur errance,
  réapparitions, mini-boss, ressources épuisées), et l'état d'un personnage (position, quêtes,
  cartes visitées, assis). Il faut les séparer.
- **Le client lit l'état du monde directement** (environ 150 accès à `world.character`,
  `world.map`, `world.combat`, `world.data`…, dont 50 dans `MapView`). En ligne, le client n'a plus
  le `World` : il tient une **copie locale** (instantané à l'entrée d'une carte, puis mise à jour par
  les événements) qui offre les mêmes lectures.
- **Les événements contiennent des `Vector2i`**, que le JSON ne sait pas écrire : il faut une
  conversion dans les deux sens (une case devient `[x, y]`).
- **Le combat n'a qu'un joueur** : placement, fin de combat, récompenses et retour sur la carte sont
  écrits pour `PLAYER_ID`. Le tour n'a pas de limite de temps.
- **La sauvegarde vit dans le navigateur** (`SaveGame`, `user://sauvegarde.json`) : en ligne, elle
  passe sur le serveur, et le client ne garde que ses options.

#### Principe : le serveur fait autorité

Le serveur calcule **tout ce qui a de la valeur** : déplacements, combats, butin, XP, inventaire,
brumes, récoltes, fabrication, quêtes, échanges. Le client n'envoie que des intentions (les
commandes actuelles) et affiche ce qu'on lui répond. Conséquences :

- le champ `entite` d'une commande est rempli par le serveur d'après la session, jamais lu du
  client ;
- les refus actuels du noyau (case hors de portée, pas assez de PA, objet absent…) deviennent la
  défense contre la triche, sans code en plus ;
- le client peut **anticiper** l'affichage d'un déplacement (le trajet est déterministe) mais se
  recale sur la réponse du serveur ;
- aucune donnée sensible n'est envoyée au client : pas de graine aléatoire, pas de butin avant sa
  révélation, pas de pièges invisibles des adversaires.

#### Découpage du noyau

| Aujourd'hui | Demain | Rôle |
|---|---|---|
| `World` (tout) | **`MapInstance`** | Une carte vivante : joueurs présents, groupes, errance, réapparitions, mini-boss, ressources épuisées |
| `World` (partie joueur) | **`PlayerState`** | Un personnage connecté : `Character`, position, quêtes, cartes visitées, assis, combat en cours |
| `Combat` à un joueur | `Combat` à N joueurs | Fighters de plusieurs joueurs, placement par camp, limite de temps par tour |
| `World` | `World` (façade solo) | Garde son interface actuelle : une `MapInstance` + un `PlayerState`, en local, pour que le solo et les tests ne changent pas |

- Les identifiants d'entité deviennent ceux des personnages (`"joueur"` n'existe plus qu'en solo).
- Chaque événement a une **portée** : personnel (inventaire, quêtes, brumes), carte (déplacements,
  groupes qui apparaissent ou partent) ou combat (tous ses participants et spectateurs). Le serveur
  s'en sert pour savoir à qui l'envoyer.
- Le **temps** reste piloté par `update(delta)` : le serveur fait avancer chaque carte occupée
  (une carte vide se met en veille et rattrape son retard quand quelqu'un y entre).

#### Client : une seule interface pour le solo et le multi

Le client parle à une **connexion** (`GameConnection`), avec deux versions :

- **locale** : le `World` tourne dans le même processus, comme aujourd'hui (jeu hors ligne, tests,
  captures, simulation) ;
- **distante** : les commandes partent par le réseau, les événements arrivent du serveur.

Le reste du client (carte, fenêtres, HUD) ne sait pas laquelle il utilise. C'est le plus gros du
travail côté client : remplacer les lectures directes de `world` par la copie locale.

#### Serveur

- **Godot 4.5 sans affichage** (export Linux « serveur dédié »), qui exécute **le même code
  `core/`** que le client : aucune règle n'est écrite deux fois. La piste Node/Colyseus (§ 16.2)
  est écartée pour cette raison.
- Un seul processus pour le prototype : une passerelle (connexions, authentification, sessions),
  un gestionnaire de cartes (une `MapInstance` par carte occupée, plus tard plusieurs instances par
  carte, § 13.2) et les combats. On découpera en plusieurs processus quand un seul ne suffira plus
  (tests de charge, Phase 4).
- **Pas l'API multijoueur de haut niveau de Godot** (RPC, synchronisation de nœuds) : elle est
  pensée pour des scènes partagées et fait confiance aux pairs. On garde nos commandes et
  événements, envoyés comme messages.

#### Protocole réseau

- **WebSocket** (chiffré, `wss://`) pour tous les clients, web et natif : un seul chemin à écrire
  et à tester. La page GitHub Pages est servie en HTTPS, donc le navigateur exige `wss`.
- Messages **JSON** : `{ "v": version, "n": numéro, "type": …, … }`, avec les commandes et
  événements actuels de `Protocol`. Lisible et facile à déboguer ; le volume d'un jeu au tour par
  tour est faible (quelques messages par seconde et par joueur). Jamais `bytes_to_var` sur ce qui
  vient du réseau (il peut créer des objets).
- **Version du protocole** vérifiée à la connexion : un client trop ancien reçoit « mettez le jeu à
  jour » (la version web se met à jour toute seule, le client natif doit être retéléchargé).
- **Reconnexion** : le client renvoie son jeton ; le serveur renvoie un instantané complet (carte,
  personnage, combat en cours) puis reprend le flux d'événements.
- **ENet (UDP)** n'est pas retenu : il n'existe pas dans le navigateur et son avantage (latence des
  jeux d'action) ne sert pas un jeu au tour par tour. **WebRTC** non plus : il sert au pair à pair,
  or le serveur fait autorité. On pourra ajouter ENet au client natif plus tard si un besoin
  apparaît, sans toucher aux messages.

#### Comptes et authentification

- Un **compte** (adresse et mot de passe, puis éventuellement Discord ou Google) porte plusieurs
  personnages ; le **pseudo est unique** sur le serveur (aujourd'hui il est libre).
- Les comptes sont confiés à un service géré (**Supabase Auth** proposé : inscription,
  confirmation par courriel, mot de passe oublié, connexion Discord, offre gratuite suffisante pour
  les tests) plutôt que de les écrire soi-même. Le hachage des mots de passe, les courriels et la
  réinitialisation sont la partie la plus risquée d'un système de comptes.
- Le client obtient un **jeton** du service de comptes et le présente au serveur de jeu à
  l'ouverture du WebSocket ; le serveur vérifie la signature du jeton et en tire l'identifiant du
  compte. Le mot de passe ne passe jamais par le serveur de jeu.
- Limitation de débit des connexions et des commandes (par compte et par adresse), dès le prototype.

#### Sauvegarde côté serveur

- **PostgreSQL** (fourni par Supabase dans la proposition ci-dessus, ou installé à côté du serveur).
- Tables du prototype : `comptes`, `personnages` (compte, pseudo unique, race, voie, niveau, carte,
  et l'état complet en **JSONB**, c'est-à-dire le `Character.to_dict` actuel avec quêtes et
  métiers). On sortira des colonnes ou des tables quand une recherche en aura besoin (hôtel des
  ventes, classements).
- Écriture à la fin de chaque combat, à chaque changement de carte, à la déconnexion et toutes les
  60 s ; les opérations entre joueurs (échange, hôtel des ventes) se feront en **une transaction**
  avec un **journal** (anti-duplication, § 13.5).
- Les états de carte (groupes, réapparitions) ne sont pas sauvegardés : un redémarrage du serveur
  repart des cartes d'origine. Les mini-boss réapparaissent comme aujourd'hui.
- **Pas de migration** des sauvegardes solo du navigateur (on ne peut pas savoir si
  elles ont été modifiées) ; tout le monde repart du niveau 1 en ligne, sauf peut-être pendant les
  tests fermés.

#### Client web et client natif

| | Navigateur (GitHub Pages) | Client natif (Windows, Linux, macOS) |
|---|---|---|
| Installation | Aucune, un lien suffit | Téléchargement (GitHub Releases, puis itch.io) |
| Mises à jour | Automatiques | À retélécharger (l'application itch.io peut le faire) |
| Performances | WebAssembly, pas de fils d'exécution (`thread_support=false`), WebGL 2, chargement plus long | Natif et multithread, Vulkan ou OpenGL, chargement rapide |
| Onglet en arrière-plan | Ralenti par le navigateur | Pas de ralentissement |
| Réseau | WebSocket | WebSocket (ENet possible plus tard) |
| Inconvénients | Plus lent sur les petites machines | Avertissements Windows et macOS sans certificat de signature (payant) |

- Le même projet Godot s'exporte vers les deux ; il suffit d'ajouter des préréglages d'export et
  une étape à la CI. **Proposé** : client natif Windows et Linux en archive sur GitHub Releases dès
  le prototype, macOS plus tard (signature Apple).
- Pour RV, l'écart de performances reste modéré (tour par tour, 2D) : le navigateur reste la porte
  d'entrée principale, le natif sert le confort des joueurs réguliers.

#### Hébergement

- **Client web** : GitHub Pages, comme aujourd'hui.
- **Serveur de jeu** : un petit serveur privé (VPS, de l'ordre de 5 € par mois chez Hetzner ou OVH)
  avec le serveur Godot dans un conteneur Docker et **Caddy** devant (certificat HTTPS automatique,
  donc `wss://`).
- **Gratuit pendant les tests, payant pour la bêta** (choix de l'auteur) : tout est en conteneur
  Docker, donc changer d'hébergeur revient à relancer le même conteneur ailleurs et à recopier la
  base. Pour le prototype (M1) et les premiers tests : le **PC de l'auteur** derrière un **tunnel
  Cloudflare** (gratuit, adresse `wss://` publique, aucun port à ouvrir ; le serveur ne tourne que
  quand le PC est allumé), ou une **machine virtuelle « Always Free » d'Oracle Cloud** (gratuite et
  allumée en permanence, mais inscription parfois refusée et machine reprise si elle reste inactive).
  Les hébergeurs gratuits qui mettent le service en veille (Render, Koyeb…) coupent les WebSocket
  et font attendre le premier joueur : à éviter pour un serveur de jeu. Supabase gratuit met en
  pause un projet inactif depuis une semaine (un clic pour le relancer). Passage sur un VPS payant
  au plus tard pour la bêta fermée (M5). Tarifs et offres à revérifier au moment du choix.
- **Choix de l'auteur (26/10/2026) : son PC comme serveur de test**, sur l'un ou l'autre de ses deux
  postes de travail : les comptes et les personnages sont chez Supabase, le serveur de jeu ne garde
  rien en local, il suffit d'avoir Docker sur les deux. **Un seul poste à la fois** : deux serveurs
  derrière le même tunnel se partageraient les joueurs (deux mondes séparés), donc le serveur
  refuse de démarrer si un autre est déjà actif (marqueur dans la base, rafraîchi pendant qu'il
  tourne). **Adresse du serveur** : le tunnel rapide gratuit de Cloudflare donne une adresse
  différente à chaque lancement ; au démarrage, le serveur l'écrit dans une table Supabase
  (« serveur actuel », la même que le marqueur ci-dessus) et le client, web ou natif, la lit avant
  de se connecter. Rien à saisir pour les joueurs ni à changer dans le code ; pas besoin de nom de
  domaine pendant les tests. Un champ « adresse du serveur » dans les options permet de forcer un
  serveur local pendant le développement. Un serveur de jeu garde des connexions ouvertes longtemps : les
  hébergeurs de fonctions sans serveur (Vercel, Netlify…) ne conviennent pas.
- **Base et comptes** : Supabase (offre gratuite pour les tests) ou PostgreSQL sur le même VPS.
- **Deux environnements** : `staging` (test, mis à jour par la CI à chaque push sur `main`) et
  `production` (mis à jour à la main), chacun avec sa base. Sauvegardes automatiques de la base.
- **Jeu hors ligne** : la version solo (connexion locale) reste disponible pour les alpha tests et
  le développement, au moins jusqu'à la bêta.

#### Où en est M0 (26/10/2026)

- **Noyau** : `World` tient des `MapInstance` (une par carte visitée, partagée) et des `PlayerState`
  (un par personnage connecté, par son id) ; en solo, un seul joueur (`World.PLAYER_ID`) et la façade
  d'avant. Un groupe engagé est réservé (`groupe_en_combat` pour les autres) ; un joueur qui arrive
  ou part est annoncé aux autres de la carte (`joueur_arrive`, `joueur_part`, jamais en solo).
- **Portée** : `Protocol.scope_of` (personnel, carte, combat) et `World.recipients` ; tout événement
  de carte porte son `carte`.
- **Protocole** : `Protocol.encode` / `decode` (`{ v, n, type… }`, cases `[x, y]`, entiers rendus en
  `int`, autre version refusée). Les tests font l'aller-retour en JSON de chaque commande et de chaque
  événement qu'ils produisent.
- **Client** : `GameConnection` (locale : `LocalConnection`, qui passe aussi par le JSON) et copie de
  l'état `ClientState` (instantané `World.snapshot` après chaque commande, événements du temps qui
  passe appliqués directement ; combat recréé d'après l'instantané pour les portées et aperçus, sans
  graine ni pièges adverses). Le client ne lit plus jamais le `World`.
- **Laissé à M1** : afficher les autres joueurs ; connexion distante asynchrone ; groupe engagé ou
  vaincu montré aux autres ; dans un combat à plusieurs, recréer les combattants des autres joueurs
  (la copie ne connaît que son personnage).

#### Où en est M1 (26/10/2026)

- **Serveur** (`game/server/`) : `GameServer` (sessions, un compte = un personnage, `entite` imposé
  par la session, limite de débit, sauvegarde en fin de combat, au changement de carte, à la
  déconnexion et toutes les 60 s), `WebSocketHost` (WebSocket en clair, chiffré devant par le
  tunnel), `server_main.gd` (sans affichage, réglé par variables d'environnement). Le monde du
  serveur est un `World.for_server` : aucun joueur au départ.
- **Messages** (`Protocol.MSG_*`, version 2) : `bonjour` (jeton) → `bienvenue` (personnage ou non)
  → `creer_personnage` au besoin → instantané ; `commande` → `reponse` (événements + instantané) ;
  `evenements` pour ce qui arrive sans commande ; `erreur` (version, authentification, pseudo pris,
  débit, compte connecté ailleurs) puis fermeture.
- **Comptes et base** : Supabase Auth (inscription confirmée par courriel, connexion ; le serveur
  vérifie le jeton auprès de Supabase, le mot de passe ne passe jamais par lui) ; table
  `personnages` (pseudo unique sans tenir compte des majuscules, état en JSONB) ; table
  `serveur_actuel` (adresse publique + garde-fou d'un seul poste à la fois, vue `serveur_en_ligne`
  des marqueurs de moins de 90 s). Schéma : `serveur/supabase/schema.sql`. Sans Supabase, serveur
  de développement (pseudo sans mot de passe, personnages dans un dossier).
- **Client** : `RemoteConnection` asynchrone ; la carte attend la réponse de chaque commande
  (`MapView._request`) ; les autres joueurs sont dessinés avec leur race et leur Voie, marchent,
  s'assoient, et se décrivent au survol ; un groupe engagé par un autre joueur disparaît
  (`groupe_engage`) et revient s'il n'est pas vaincu (`groupe_libere`). Menu « Jouer en ligne
  (prototype) », écran de connexion, création du personnage par le serveur, champ « Adresse du
  serveur » dans les options.
- **Hébergement** : `serveur/` (Dockerfile, `docker-compose.yml` avec le tunnel rapide Cloudflare,
  dont le serveur lit l'adresse et la publie dans `serveur_actuel` ; README avec les étapes de
  l'auteur). Image essayée : 64 Mo de mémoire, moins de 1 % d'un processeur au repos.
- **Outils et tests** : `tools/bot.gd` (un joueur automatique qui se promène, pour essayer seul) ;
  tests du serveur sans réseau, de bout en bout sur de vrais WebSocket, et du client asynchrone.
- **Client natif et staging** : la CI publie à chaque push sur `main` le client Windows et Linux
  (release « client-natif », archives zip, préréglages d'export « Linux » et « Windows » ; commit gravé dans
  `Session.BUILD_COMMIT`, comparé par le menu principal à l'étiquette de la release : bouton « Nouvelle version
  disponible » vers la page de téléchargement, 14/11/2026) et
  l'image Docker du serveur (`ghcr.io/ottoreg/retro-venture-serveur:staging`, essayée par la CI
  avant d'être publiée) ; `docker compose up -d` reprend la dernière image. Le staging suit donc
  toujours `main`, comme le jeu web : client et serveur parlent le même protocole.
- **Jeton** (26/10/2026) : la connexion garde le jeton de renouvellement de Supabase
  (`Supabase.refresh`, `Session.online_login`) ; une connexion coupée en jeu (réseau, serveur
  relancé) se rouvre toute seule depuis l'écran de connexion (`Session.online_resume`), sans le mot
  de passe, même au-delà de l'heure du jeton. Un refus du serveur (`RemoteConnection.refused` :
  version, compte connecté ailleurs) s'affiche sans reprise.
- **Pas encore** : plusieurs personnages par compte. Un combat solo abandonné (déconnexion) ne
  compte pas : le personnage reste tel qu'avant.
  L'adresse du tunnel est lue dans les métriques de cloudflared (`/quicktunnel`), pas encore
  essayée en vrai (repli : `RV_PUBLIC_ADDRESS`).

#### Où en est M2 (26/10/2026)

- **Groupes de joueurs** (`World.parties`, 8 au plus) : clic sur un autre joueur → « Inviter dans le
  groupe » (`PartyUi`), invitation à accepter ou refuser ; tout membre peut inviter (le nouveau rejoint le groupe de celui
  qui l'invite) ; le chef qui part
  laisse sa place au suivant, un groupe d'un seul joueur se dissout. Membres dans la bande droite
  (`CombatHud`, « (chef) » après son nom, « Quitter le groupe »), chez chaque membre. Commandes `inviter_groupe`,
  `repondre_invitation`, `quitter_groupe` ; événements `invitation_groupe`, `invitation_refusee`,
  `groupe_joueurs`, adressés par le champ `pour` (`Protocol.FIELD_FOR`).
- **Combat rejoint** : un joueur qui engage un groupe disparaît de la carte chez les autres, qui
  voient à sa place les épées du combat, dessinées par-dessus le décor (`groupe_engage` avec `case`, `World.snapshot` → `combats`,
  `ClientState.fights`) : dorées pendant le placement, grises ensuite. Un membre du groupe clique
  dessus pour rejoindre le combat pendant le placement (`rejoindre_combat`, première case de
  placement libre, `combattant_arrive`) ; il disparaît à son tour. Le combat commence quand tous les
  joueurs sont prêts (`pret` pour les autres). À la fin, les joueurs réapparaissent et les épées
  partent (`combat_termine`).
- **Temps** (en ligne seulement, `World.turn_seconds` réglé par le serveur) : 45 s de placement,
  30 s par tour de joueur, passé tout seul au bout (`tour_fin` avec `temps_ecoule`) ; compte à
  rebours dans la bande droite. Le solo reste sans limite.
- **Déconnexion en combat** : avec d'autres joueurs connectés dans le combat, le joueur reste dans
  le monde, absent (`combattant_absent`) : ses tours passent tout seuls, il compte comme prêt. S'il
  revient avant la fin, il retrouve son combat (le serveur ne recharge pas sa sauvegarde) ; sinon il
  reçoit sa part à la fin, est sauvegardé puis quitte le monde (`World.take_departed`). Quand plus
  personne n'est connecté, le combat est abandonné comme en solo.
- **Parts** : chaque joueur reçoit sa fin de combat (`combat_fin` avec `pour`). Depuis la refonte
  (§ 4.5) : chacun gagne la réputation et les caractéristiques de ses propres actions, au facteur de
  difficulté du groupe, plus un quart de l'XP des monstres vaincus partagé à parts égales (même en
  cas de défaite). *Avant : XP des monstres × bonus de groupe × part de niveaux, puis taux et
  Sagesse.* Brumes à parts égales (le reste au premier), puis le passif de race de chacun. Butin par
  `Loot.roll` entre tous (limite par monstre partagée). Objectifs « vaincre » : chaque joueur du
  combat compte les monstres. Chacun est sauvegardé à la fin. Le récapitulatif montre les gains de
  tous : la fin de combat de chacun porte `gains` (réputation, caractéristiques, brumes, butin,
  paliers par joueur).
- **Copie du client** : les alliés se recréent d'après leur profil (`Fighter.profile`,
  `GameData.create_profile_fighter` : valeurs de départ, sorts, arme, sans l'inventaire). Les
  événements du combat d'un autre joueur arrivent avec l'instantané (`evenements` + `instantane`,
  `Protocol.needs_snapshot`) et se lisent dans la file de la carte comme les siens
  (`MapView._is_fight_event`) ; `RemoteConnection` garde l'ordre du serveur entre réponses et
  événements (`_inbox`). Revenu en plein combat, la carte le reprend d'après la copie
  (`MapView._load_combat_from_state`).
- **Fin de M2 (27/10/2026)** :
  - **Inventaire en combat** : il s'ouvre (touche I, bouton), mais rien ne s'y change
    (`InventoryWindow.is_read_only` : ni équiper, ni jeter, ni glisser).
  - **Verrous du combat**, par le joueur qui l'a engagé (`chef_combat` de l'instantané) : cases
    « Fermé » (plus personne ne le rejoint, même du groupe) et « Spectateurs » dans la bande droite
    (`CMD_COMBAT_LOCK`, `Combat.locked`, `spectators_allowed`, `verrou_combat` pour toute la carte :
    les épées disent « (fermé) »). Seul un membre du groupe rejoint un combat (pas d'inconnus).
  - **Spectateurs** : clic sur les épées d'un combat qu'on ne peut pas rejoindre → on le regarde
    (`CMD_WATCH_COMBAT`, `PlayerState.watching`, `Combat.spectators`, `spectateur` de l'instantané) ;
    le spectateur reste sur la carte mais ne fait plus rien, reçoit les événements du combat
    (`World.recipients`, `PlayerState.last_combat` pour les derniers), « Quitter » à la place de
    « Fin du tour » (`CMD_STOP_WATCHING`) ; renvoyé à la fin du combat ou si les spectateurs sont
    interdits (`spectateur_fin`).
  - **Suivre un membre du groupe**, au choix de chacun (pas seulement le chef) : clic sur son nom
    dans la bande droite ou sur lui (« Suivre »). Le client repart là où le membre suivi marche, et
    par la même sortie ou porte quand il change de carte (`joueur_part` porte `case` et `sortie` ou
    `porte`) ; `MapView.follow_id`, `_follow`. Un clic pour marcher, ou le départ du groupe, arrête.
  - **Marqueurs partagés** : la carte et le repère de quête de chaque membre (`_party_view` :
    `carte`, `repere` ; `CMD_PARTY_PIN`, envoyé quand on pose ou retire un repère) ; sur la minicarte
    et la carte du monde, un point vert là où est chaque membre et ses repères en épingle verte
    (`WorldMapWindow.party_markers`).
- **Protocole** : version 4. **Tests** : `tests/core/test_group_combat.gd` (trois joueurs, parts,
  temps, déconnexion, verrous, spectateurs, sortie et repère), serveur (absent puis retour, absent
  sauvegardé à la fin), WebSocket (combat rejoint et retour), deux clients sur une carte
  (`test_online_client.gd` : combat de groupe, suivre jusque sur une autre carte, regarder un
  combat, inventaire en combat). Capture : action `groupe` de `tools/screenshot.gd`.
- **Pas encore** : chat de groupe (M3).

#### Préparation de M3 (27/10/2026, découpage validé par l'auteur)

M2 est clos par l'auteur le 27/10/2026. **Reporté de M2** : l'essai à plusieurs chez l'auteur
(déconnexion puis retour en plein combat, suivre, regarder, verrous, repères partagés, TODO
Phase 4) ; il peut se faire pendant M3, avec les premiers essais du chat.

**Point de départ** : l'historique (`client/ui/message_log.gd`) a déjà des canaux, un auteur et une
heure par message ; le serveur adresse déjà ses événements à une carte, un combat, un joueur
(`Protocol.FIELD_FOR`) ou un groupe (`World.parties`, `World.recipients`) ; les comptes et les
personnages sont dans Supabase (`serveur/supabase/schema.sql`). Rien de M3 ne touche au solo, où
la ligne de saisie reste cachée.

**Lots proposés** (chacun testé et poussé seul) :

1. **Chat côté serveur** (**fait le 27/10/2026**, « Où en est M3 ») : commande `ecrire` (`canal`,
   `texte`, `a` pour le privé) et événement `message_chat` (`canal`, `de`, `auteur`, `texte`) relayé par le serveur, seul juge des
   destinataires. Canaux : *Local* (la carte), *Groupe*, *Commerce* et *Recrutement* (tout le
   serveur), *Privé* (un pseudo, réponse « hors ligne » sinon). Garde-fous : 200 caractères,
   anti-flood (5 messages par 10 s, attente de 60 s sur les canaux de tout le serveur), texte
   sans BBCode. Journal des 200 derniers messages par canal gardé en mémoire (pour le
   signalement). Tests : noyau, serveur, et le critère de sortie par WebSocket (deux joueurs sur
   deux cartes discutent en privé et en groupe). Le joueur automatique (`tools/bot.gd`) répond
   en privé, pour essayer seul.
2. **Chat côté client** : onglets Local, Groupe, Commerce, Recrutement et Privé dans l'historique
   (à côté de Combat), ligne de saisie sous le texte (Entrée l'ouvre, Échap la ferme ; pendant la
   saisie, les raccourcis I, H, Q… ne jouent pas), une couleur par canal, préfixes `/l`, `/g`,
   `/c`, `/rec`, `/w Pseudo` et `/r` (répondre au dernier privé), sinon le canal de l'onglet
   ouvert. En combat comme en exploration. Clic sur un pseudo
   dans l'historique : menu *Message privé*, *Inviter dans le groupe*, *Ajouter en ami*,
   *Ignorer*, *Signaler*.
3. **Amis, ignorés, statut en ligne** (**fait le 27/10/2026**) : deux listes par personnage,
   finalement gardées dans sa sauvegarde, lues à la connexion. Fenêtre *Amis* (touche à choisir) : en ligne ou non, carte
   et « en combat » pour les amis réciproques seulement ; « X s'est connecté » dans l'historique.
   Un joueur ignoré n'atteint plus rien : ses messages (tous canaux), ses privés et ses
   invitations de groupe sont filtrés **par le serveur** (il ne le sait pas). Entrées depuis le
   menu du pseudo ou par nom dans la fenêtre.
4. **Signalement** (**fait le 27/10/2026**) : depuis le menu du pseudo, un motif dans une liste (insultes, triche, spam,
   autre) et un commentaire court facultatif ; le serveur range dans une table `signalements`
   l'auteur, la cible, le motif et les derniers messages de la cible (journal du lot 1). Pas encore
   d'outil de sanction : on les lit dans Supabase, la modération vient en M6.

**Décisions (validées par l'auteur le 27/10/2026, propositions retenues entre parenthèses)** :

- Canaux de tout le serveur : Commerce et Recrutement dès M3 ? (oui, faciles, utiles au test) ;
  canal *Camp* ? (plus tard, avec la règle de groupe entre camps).
- **Groupe entre camps opposés avant l'acte III** (§ 13.3, à décider avant la Phase 5, donc
  maintenant) : aujourd'hui rien ne l'interdit. (Laisser autorisé pendant les tests, quêtes de
  camp non partagées ; décider pour la bêta.)
- Amis : liste à sens unique comme Dofus, mais statut visible seulement si réciproque ? (oui).
- Commerce : un seul onglet *Commerce* mêle les achats et ventes chez les PNJ et les annonces des
  joueurs (« Vends… », « Achète… »), d'une autre couleur ; *Recrutement* sert à chercher un groupe
  (puis une guilde).
- Filtre de grossièretés ? (non pour M3 : ignorer + signaler suffit entre testeurs).
- Émotes (§ 13.3) : hors M3 (elles demandent des animations, alpha 2).

#### Où en est M3 (27/10/2026)

- **Lot 1, chat côté serveur** : règles dans `core/social/chat.gd` (`Chat` : canaux, texte nettoyé,
  anti-flood, journal), routage dans `World._chat_message`, accepté en exploration, en combat et en
  spectateur. Commande `CMD_CHAT` (`ecrire` : `canal`, `texte`, `a`) ; un `EVT_CHAT`
  (`message_chat` : `canal`, `de`, `auteur`, `texte`, `a` en privé) par destinataire, adressé par
  `pour`, l'auteur compris (il voit son message comme les autres) ; appliqué par la copie du client
  sans instantané (`SELF_APPLIED_EVENTS`), relayé par `MapView.chat_received` (pour le lot 2).
  Canaux : `local` (les joueurs de la carte de l'auteur, en combat compris), `groupe`, `commerce`
  et `recrutement` (tous les joueurs connectés), `prive` (pseudo sans tenir compte des majuscules,
  `joueur_hors_ligne` sinon, pas à soi-même). Les absents (déconnectés en plein combat) ne
  reçoivent rien. Texte sans caractères de contrôle, coupé à 200 caractères ; les crochets restent,
  le client devra les échapper (pas de BBCode venu d'un joueur). Anti-flood : 5 messages par 10 s,
  et un par minute sur chaque canal de tout le serveur (refus `chat_trop_rapide` avec `attente` en
  secondes). Journal des 200 derniers messages par canal, en mémoire (`Chat.recent_by` pour le
  signalement du lot 4).
- **Lot 2, chat côté client** (`client/ui/message_log.gd`) : onglets *Local*, *Groupe*,
  *Commerce* (partagé avec les marchands, choix de l'auteur), *Recrut.* et *Privé*, couleur par
  canal (`MessageLog.CHANNEL_COLORS`), ligne de saisie en ligne seulement
  (`set_chat_enabled`) ; Entrée ouvre la saisie, l'envoie et la referme (`CombatHud`), et
  `MessageLog.is_typing()` coupe les raccourcis. Préfixes `MessageLog.parse_input` (`/l`, `/g`,
  `/c`, `/rec`, `/w Pseudo`, `/r`) ; sans préfixe, le canal de l'onglet (Local par défaut), et
  l'onglet suit le canal où l'on vient d'écrire. Le texte d'un joueur est échappé
  (`MessageLog.escape` : jamais de BBCode d'un autre joueur) ; en privé, « à Pseudo : … » pour ses
  propres messages. Le nom d'un auteur est cliquable : `MessageLog.author_clicked` ouvre le menu de
  `PartyUi` (message privé, inviter, suivre) et « Message privé » prépare `/w Pseudo `. Les refus
  du serveur (trop vite, hors ligne) s'écrivent dans l'historique (`add_chat_refusal`). Capture :
  action `chat` de `tools/screenshot.gd`.
  Un pseudo peut contenir des espaces (« Soso la fusée ») : le client envoie le premier mot après
  `/w`, et le serveur (`World._private_target`) cherche le plus long pseudo connecté qui commence ce
  mot suivi du texte, puis l'ôte du texte (correction du 30/10/2026 : ces joueurs semblaient hors ligne).
- Le joueur automatique (`tools/bot.gd`) répond aux messages privés, pour essayer seul.
- **Protocole** : version 5. **Tests** : `tests/core/test_chat.gd` (canaux, deux cartes, flood,
  texte, combat et absent, journal), le critère de sortie par WebSocket (`test_websocket.gd` :
  privé puis groupe entre deux cartes), l'historique et la ligne de saisie
  (`test_interface.gd`) et le chat entre deux clients (`test_online_client.gd` : local, privé,
  réponse `/r`, menu de l'auteur, refus pour cause de débit).
- **Lot 3, amis, ignorés, statut en ligne** (`core/social/relations.gd`, `World` : section « Amis,
  ignorés et signalements ») : deux listes par pseudo (100 au plus), gardées **dans la sauvegarde
  du personnage** (`amis`, `ignores` de `World.player_save`, reprises par
  `World.restore_relations`) plutôt que dans une table à part. Commande `CMD_RELATIONS`
  (`relations` : `action` ajouter, retirer, ignorer, ne_plus_ignorer, ou vide pour redemander la
  liste ; `nom`) ; événement `EVT_RELATIONS` (amis avec `en_ligne`, `carte`, `combat`, ignorés,
  `annonce`), aussi dans l'instantané (`relations`). Liste à sens unique comme Dofus ; le statut
  d'un ami ne se voit que s'il nous compte aussi parmi les siens. Ami ou ignoré, pas les deux.
  Quand un joueur arrive ou part (ou s'absente en combat), ceux qui le comptent parmi leurs amis
  reçoivent leur liste à jour (`World.presence_events`), avec « X vient de se connecter. » dans
  l'historique si l'amitié est réciproque. Un ignoré n'atteint plus rien, sans le savoir : ses
  messages (tous canaux, privé compris : il voit son message partir) et ses invitations de groupe
  sont retenus par le serveur. Client : fenêtre **Amis** (`client/ui/friends_window.gd`, touche F
  ou bouton « Amis (F) » de la bande droite, en ligne seulement) : pour chaque ami un petit
  **portrait** de sa race et de sa Voie (gardées dans la sauvegarde, `apparences`, dès qu'on l'a vu
  connecté ; « ? » avant), son statut et sa carte, une croix pour le retirer ; **clic droit sur un
  pseudo** : le menu du joueur. Ajout par pseudo ; ignorés avec leur croix. Menu du joueur
  (`PartyUi`, aussi au clic sur un nom dans l'historique ou sur la carte) : message privé, inviter
  ou suivre, « Ajouter en ami » / « Retirer des amis », « Ignorer » / « Ne plus ignorer »,
  « Signaler… », et « Échanger » sur la même carte (actif depuis M4). Retours de
  l'auteur du 27/10/2026 (portrait, fenêtre plus large, croix, clic droit).
- **Lot 4, signalement** : commande `CMD_REPORT` (`signaler` : `nom`, `motif` parmi
  `Relations.REPORT_REASONS` — insultes, triche, spam, pseudo, autre —, `commentaire` de 200
  caractères au plus) pour un joueur connecté ou encore au journal du chat (`Chat.author_id` : on
  signale aussi un joueur parti après avoir écrit). Un même joueur une fois par heure
  (`deja_signale`). Le signalement emporte ses 20 derniers messages (`Chat.recent_by`) et sa
  carte ; `World.take_reports` les passe au serveur, qui les enregistre
  (`CharacterStore.save_report` : en mémoire et dans `signalements/` du dossier de développement ;
  `SupabaseStore` : table `signalements`, comptes sans « j: », colonne `traite` pour la suite).
  Accusé `EVT_REPORTED` (« Signalement de X envoyé. Merci. »). Fenêtre du motif et d'un
  commentaire dans `PartyUi`. Table créée dans le projet Supabase de l'auteur le 27/10/2026 (et
  dans `serveur/supabase/schema.sql`) ; on lit les signalements dans le Table Editor en attendant les
  outils de modération (M6).
- **Protocole** : version 6. **Tests** : `tests/core/test_relations.gd` (sens unique, statut
  réciproque, annonces, sauvegarde, ignorés filtrés, signalements), serveur (listes gardées d'une
  connexion à l'autre, signalement enregistré), client (`test_online_client.gd` : menu, fenêtre,
  signalement). Captures : actions `chat` et `amis` de `tools/screenshot.gd`.
- **M3 codé le 27/10/2026** : reste l'essai à plusieurs chez l'auteur (critère de sortie déjà
  vérifié par le test WebSocket).

#### Où en est M4 (28/10/2026)

Premier lot, demandé par l'auteur le 28/10/2026 : **l'échange sécurisé entre joueurs** seulement
(ni hôtel des ventes ni journal complet des transactions pour l'instant).

- **Règles** (`core/social/exchange.gd`, `Exchange` ; `World`, section « Échanges entre joueurs ») :
  avec un joueur de la même carte, en exploration, hors combat et hors spectateur. « Échanger avec
  X » du menu du joueur propose ; X accepte ou refuse (un ignoré ne peut rien proposer, sans le
  savoir). Chacun met dans son offre des objets **non portés** et pas de quête (20 lignes au plus,
  les piles en partie) et des brumes. Comme Dofus, **chaque changement d'une offre retire les deux
  validations**, et on ne peut valider que **3 s** après le dernier changement
  (`Exchange.VALIDATE_DELAY` : contre l'objet retiré au dernier moment). L'échange se fait quand
  les deux ont validé. Pendant un échange, le joueur ne fait rien d'autre que le chat, ses listes,
  son groupe, le suivi de quête et l'échange (`Protocol.EXCHANGE_ALLOWED`, refus `en_echange`) :
  il ne peut ni jeter, ni vendre, ni équiper ce qu'il propose. Annuler, changer de carte ou se
  déconnecter ferme l'échange sans rien déplacer.
- **Pas de duplication, côté jeu** : `Exchange.conclude` refait toutes les vérifications (objets
  présents en quantité, non portés, brumes, place dans les deux sacs) et fait le transfert **sur
  des copies des deux inventaires** avant de toucher aux vrais : tout ou rien. Les jets d'un
  équipement le suivent. Sac plein : rien ne bouge, les validations tombent et les deux voient
  pourquoi.
- **Pas de duplication, côté base** : `World.take_exchanges` donne les échanges conclus au serveur,
  qui sauvegarde aussitôt **les deux personnages en une seule écriture**
  (`CharacterStore.save_characters` ; `SupabaseStore` : une requête PostgREST pour les deux
  lignes, donc une transaction). Tant que cette écriture n'a pas réussi, les deux personnages
  restent **liés** (`GameServer._links`) : toute sauvegarde de l'un emporte l'autre (son état
  gardé s'il s'est déconnecté entre-temps), jamais l'un sans l'autre. Les sauvegardes passent
  **une à une, dans l'ordre** (`GameServer._saving`), pour qu'une ancienne n'écrase jamais une plus
  récente. Un arrêt du serveur avant l'écriture commune ramène donc les deux personnages d'avant
  l'échange. Chaque échange conclu laisse une ligne « Échange : A ↔ B » dans la console du
  serveur, en attendant le journal (table à créer avec l'hôtel des ventes).
- **Protocole** : version 7. Commande `CMD_EXCHANGE` (`echange` : `action` proposer, accepter,
  refuser, objet, brumes, valider, annuler) ; événements `EVT_EXCHANGE_REQUEST`
  (`demande_echange`), `EVT_EXCHANGE` (`echange_etat` : les deux offres, les validations,
  `attente`, `erreur`) et `EVT_EXCHANGE_CLOSED` (`echange_fin` : conclu, annule, refuse, parti),
  tous adressés par `pour` et appliqués sans instantané ; l'inventaire de l'autre joueur arrive
  avec son instantané.
- **Client** : proposition reçue dans `PartyUi` (Accepter / Refuser) ; fenêtre
  `client/ui/exchange_window.gd` : l'inventaire à gauche (sans ce qui est déjà proposé), sa propre
  offre avec ses brumes et celle de l'autre à droite, infobulles des objets, validations, bouton
  « Valider (3, 2, 1) » ; ×, Annuler ou Échap annulent. Capture : action `echange` de
  `tools/screenshot.gd`.
- **Tests** : `tests/core/test_exchange.gd` (échange complet et conservation des objets et
  brumes, validations retirées, offres refusées, commandes bloquées, **déconnexion en plein
  échange**, annulation, refus, ignoré, sac plein), serveur (`test_game_server.gd` : sauvegarde
  commune, base injoignable au moment de conclure puis déconnexion de l'un, déconnexion en plein
  échange) et deux clients (`test_online_client.gd`).
- Reste : l'essai à deux chez l'auteur (relancer le serveur Docker avec la nouvelle image), puis
  l'hôtel des ventes et le journal des transactions. **M4 en pause** depuis le 28/10/2026 (demande
  de l'auteur : pas d'hôtel des ventes ni de journal sans nouvelle demande).

#### Jalons

| Jalon | Contenu | Critère de sortie |
|---|---|---|
| **M0. Préparer le noyau** (pendant l'alpha 1) | Séparer `MapInstance` et `PlayerState`, `World` en façade solo ; ids de personnages ; portée des événements ; sérialisation JSON des commandes et événements (cases) et version du protocole ; `GameConnection` locale et copie locale de l'état côté client | Le solo marche comme avant, tous les tests passent, et un test fait tourner deux joueurs sur une même `MapInstance` sans réseau |
| **M1. Prototype minimal** | Serveur Godot sans affichage + WebSocket ; compte (inscription, connexion) ; création, chargement et sauvegarde du personnage sur le serveur ; deux joueurs sur la même carte se voient bouger, entrer et sortir ; combats encore en solo mais **calculés par le serveur** (le groupe attaqué disparaît pour les autres) ; client web et natif ; serveur de staging | Deux comptes sur deux machines se voient sur la même carte ; un combat gagné donne XP et butin enregistrés en base ; après déconnexion et reconnexion, on retrouve son personnage là où on l'a laissé |
| **M2. Combat de groupe** | Groupe (invitation, chef) ; rejoindre le combat d'un membre pendant le placement ; placement à plusieurs ; tour de 30 s (§ 7.2) ; déconnexion en combat (tours passés automatiquement, reprise à la reconnexion) ; butin entre joueurs par `Loot.roll` ; partage de l'XP et des brumes ; inventaire consultable mais non modifiable en combat (TODO, Phase 5) ; objectifs de quête « vaincre X » comptés pour le groupe | Trois joueurs finissent un combat ensemble, chacun reçoit sa part, et un joueur déconnecté peut revenir dans le combat |
| **M3. Social** | Chat par canaux (local, groupe, commerce, privé) branché sur l'historique ; amis, ignorés, statut en ligne ; signalement | Deux joueurs sur des cartes différentes discutent en privé et en groupe |
| **M4. Commerce** | Échange sécurisé entre joueurs ; hôtel des ventes ; journal des transactions | Aucun objet ni aucune brume ne peut être dupliqué (tests de déconnexion en plein échange) |
| **M5. Monde partagé** | Plusieurs instances par carte (§ 13.2) et deux mondes selon l'acte ; donjons et maisons instanciés ; guildes et métiers de guilde (§ 13.7) | Bêta fermée possible |
| **M6. Exploitation** | Supervision, sauvegardes, modération, déploiement sans perte, tests de charge | Bêta fermée ouverte |

M0 à M2 forment la Phase 4 (fondations réseau) et M3 à M6 la Phase 5 (multi) du § 17.

**Refonte de la progression (§ 4.5, alpha 2)** : elle ne change pas l'architecture. Elle change le
format des personnages en base (réputations, maîtrises et caractéristiques par activité au lieu du
niveau et de l'XP ; remise à zéro des personnages d'alpha acceptable), le protocole (nouveaux
événements de gains, plus de niveau des joueurs et des membres de groupe), les parts de groupe
(chacun gagne par ses actions) et oblige le serveur à compter les gains, avec les parades contre le
farm, en faisant autorité.

#### Décisions (validées par l'auteur le 26/10/2026)

1. **Calendrier** : M0 pendant l'alpha test 1, M1 juste après, Phase 3 après M2.
2. **Serveur** : Godot 4.5 sans affichage, même code `core/` (Node/Colyseus écarté).
3. **Transport** : WebSocket seul, web et natif, messages JSON (pas d'ENet ni de WebRTC pour
   l'instant).
4. **Comptes et base** : Supabase (comptes + PostgreSQL) pour commencer, ou tout héberger soi-même.
5. **Hébergement** : un VPS avec Docker et Caddy, un staging et une production.
6. **Client natif** : Windows et Linux sur GitHub Releases dès le prototype, macOS plus tard.
7. **Sauvegardes solo** : pas de migration vers le serveur ; le solo hors ligne reste jouable
   jusqu'à la bêta.

---

## 17. Périmètre par phase

| Phase | Contenu | Critère de sortie |
|---|---|---|
| **0. Pré-production** | Choix techniques, GDD validé, prototypes papier | Moteur choisi, structure du dépôt en place |
| **1. Prototype** | Une carte, déplacement, un combat 1 contre 1 | Un combat jouable de bout en bout |
| **2. Alpha solo** (court terme) | 3 races (une par camp), 5 classes (avec le Théologue et le Chronomancien Impie), combat + butin, quêtes simples, 3 métiers, équipement, 3 zones de départ + Hautepierre | **Alpha test 1** (mécaniques) : tout le contenu, l'interface et les quêtes, 4 à 5 h pour tout finir (XP ×3,5 jusqu'au 29/10/2026). **Alpha test 2** (progression) : refonte sans niveaux, réputation et maîtrises (§ 4.5 ; lots 0 à 3 déjà sur `main`), sorts par Voie et rang, art et son |
| **3. Solo étendu** (long terme) | 6 races de plus (Nains, Orcs, Arkhés, Géants, Squelettes, Mycéliens ; 9 au total), chacune avec sa sous-zone dans la zone de départ de son camp, 4 classes de plus (Paladin, Myrmidon, Ombre, Démoniste ; 9 au total) et la Voie Givre du Chronomancien (faite le 23/11/2026), Voies, donjons, quêtes complexes, légendaires, scénario complet | Quête des Reliques jouable jusqu'au boss final |
| **4. Fondations réseau** | Serveur autoritaire, comptes, une instance, synchronisation | Deux joueurs se voient et combattent ensemble |
| **5. Multi** | Instances, groupe, amis, chat, échanges, hôtel des ventes, guildes | Bêta fermée |

> Les phases 3 et 4 peuvent se chevaucher : la phase 4 peut démarrer dès que l'alpha solo est stable.
> Plan validé (§ 16.5) : préparer le noyau pendant l'alpha test 1, prototype juste après,
> et Phase 3 après le combat de groupe (jalon M2), pour écrire le nouveau contenu directement pour le multi.
> Détail des tâches : voir [TODO.md](TODO.md).

---

## 18. Risques

| Risque | Impact | Parade |
|---|---|---|
| Périmètre trop large (MMO) | Projet jamais terminé | Phases strictes, chaque phase doit être jouable et livrable |
| Charge graphique (races × équipements × animations) | Élevé | Personnages modulaires, recolorisation, nombre de races limité tant que le pipeline n'est pas rodé |
| Équilibrage des Voies | Sorts ou rangs abusifs | Simulateur de combat ; une classe par personnage (§ 5), pas de combos entre classes |
| Passage au multi | Réécriture | Noyau séparé, commandes/événements dès la phase 1 |
| Propriété intellectuelle | Juridique | § 15, noms originaux, registre des assets |
| Coût serveur | Financier | Combat au tour par tour (peu de bande passante), instances, montée en charge progressive |

---

## 19. Glossaire

| Terme | Définition |
|---|---|
| **PA** | Points d'Action, dépensés pour lancer sorts et attaques |
| **PM** | Points de Mouvement, dépensés pour se déplacer d'une case |
| **Voie** | Classe / école de sorts |
| **Spécialisation** | Voie principale donnant accès aux rangs II et III |
| **Prospection** | Statistique augmentant les chances de butin |
| **Instance** | Copie d'une carte ou zone, limitée en nombre de joueurs |
| **Relique** | Objet légendaire unique de la quête principale |
| **Corrompu** | Variante renforcée d'un monstre, touchée par les cendres |
| **Sacré / Impie** | Éléments composés : Acier + Flamme, Tempête + Givre |
| **Dommages** | Bonus de dégâts brut, sans élément, ajouté à chaque ligne de dégâts |
| **Panoplie** | Ensemble d'objets dont le bonus grandit avec le nombre de pièces équipées |
| **Voie Miroir** | Spécialisation opposée d'une Voie : même rôle, élément retourné |

---

## 20. Annexes : formats de données

Exemples indicatifs : le format final dépendra du moteur choisi.

**Sort :**

```json
{
  "id": "guerrier.charge",
  "nom": "Charge",
  "voie": "guerrier",
  "rang": 1,
  "niveau_requis": 1,
  "cout_pa": 3,
  "portee": { "min": 2, "max": 4, "modifiable": false, "ligne_de_vue": true, "en_ligne": true },
  "zone": { "type": "case" },
  "relance": { "par_tour": 1, "par_cible": 1, "delai": 0 },
  "effets": [
    { "type": "deplacement_vers_cible" },
    { "type": "degats", "element": "acier", "min": 8, "max": 12 }
  ],
  "critique": { "chance": 5, "effets": [{ "type": "degats", "element": "acier", "min": 12, "max": 16 }] }
}
```

**Monstre :**

```json
{
  "id": "loup_des_collines",
  "nom": "Loup des collines",
  "niveaux": [3, 7],
  "caracs": { "pv": 40, "pa": 6, "pm": 4, "initiative": 120 },
  "resistances": { "acier": 5, "flamme": -10, "givre": 10, "tempete": 0 },
  "sorts": ["monstre.morsure", "monstre.hurlement"],
  "ia": "melee",
  "xp": 35,
  "butin": [
    { "objet": "ressource.croc_de_loup", "taux": 0.30 },
    { "objet": "ressource.peau_de_loup", "taux": 0.20 },
    { "objet": "equipement.cape_du_loup", "taux": 0.01 }
  ]
}
```

**Quête :**

```json
{
  "id": "brumerive.loups_affames",
  "nom": "Les loups affamés",
  "conditions": { "niveau_min": 3, "quetes_terminees": ["brumerive.tutoriel"] },
  "etapes": [
    { "objectifs": [{ "type": "vaincre", "monstre": "loup_des_collines", "nombre": 5 }] },
    { "objectifs": [{ "type": "parler", "pnj": "berger_alric" }] }
  ],
  "recompenses": { "xp": 400, "monnaie": 150, "objets": [{ "id": "equipement.bottes_du_berger", "nombre": 1 }] }
}
```

**Recette :**

```json
{
  "id": "forgeron.epee_de_fer",
  "metier": "forgeron",
  "niveau_requis": 5,
  "ingredients": [
    { "objet": "ressource.minerai_de_fer", "nombre": 5 },
    { "objet": "ressource.bois_de_frene", "nombre": 2 },
    { "objet": "ressource.croc_de_loup", "nombre": 1 }
  ],
  "resultat": "equipement.epee_de_fer",
  "xp_metier": 20
}
```
