# Métiers et forge : toutes les variables

Généré par `game/tools/equilibrage.py` à partir du code (`core/jobs/profession.gd`,
`core/items/forge.gd`, `core/character/`) et de `game/data/` : ne pas modifier à la main.
Vue d'ensemble pour l'équilibrage ; les règles sont dans le GDD (§ 10.2 à 10.4), le détail des
objets et des monstres dans [CATALOGUE.md](CATALOGUE.md), les classes dans [CLASSES.md](CLASSES.md).

## Principe

Tous les métiers sont ouverts dès le début, sans niveau : on gagne de la **réputation de métier** à
chaque récolte ou objet forgé, selon la difficulté (palier de ce qu'on fait contre niveau
équivalent de sa réputation), et des **points de maîtrise** à placer dans des compétences qui
améliorent la qualité, sans jamais faire échouer. Métiers codés : Agriculteur (recolte), Bûcheron (recolte), Costumier (artisanat), Éleveur (artisanat), Forgeron (artisanat), Herboriste (recolte), Joaillier (artisanat), Mineur (recolte), Pêcheur (recolte).

## Réputation et maîtrise

Même modèle pour chaque métier (`core/character/character.gd`) : la réputation est un total cumulé
qui débloque et donne des **points de maîtrise** à répartir : un par tranche de **500** de réputation.
Monter au rang *n* coûte *n* points : rang 5 = **15 points** par sort ou compétence.

| Palier | Réputation | Points de maîtrise gagnés | Niveau équivalent |
|---|---|---|---|
| Inconnu | 0 | 0 | 1 |
| Apprenti | 1000 | 2 | 7 |
| Compagnon | 5000 | 10 | 12 |
| Vétéran | 13000 | 26 | 18 |
| Maître | 29000 | 58 | 23 |
| Légende | 61000 | 122 | 30 |

**Niveau équivalent** (`Progression.equivalent_level`, jamais affiché) : la force tirée de la
réputation, l'ancienne courbe d'XP divisée par 3,5 (passer de *n* à *n*+1 coûte (60·*n* + 20·*n*²) / 3,5).
Il sert au **facteur de difficulté** : rapport niveau (monstre ou palier) / niveau équivalent,
interpolé entre les points 0,4 → 0,1, 1 → 0,5, 2 → 1, 3 → 1,5 (rapport → facteur), borné aux extrémités.

| Niveau équivalent | 1 | 2 | 3 | 5 | 8 | 10 | 12 | 15 | 20 | 25 | 30 | 40 | 50 | 60 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Réputation | 0 | 23 | 80 | 343 | 1280 | 2400 | 4023 | 7600 | 17371 | 33143 | 56343 | 130743 | 252000 | 431543 |

### Réputation gagnée

`Profession.reputation_gain` : base × 2 × facteur de difficulté (palier contre niveau équivalent)
× (100 + bonus de race) / 100, base = le champ `xp` du nœud pour une récolte. Forge : **2 par palier de
chaque ressource utilisée, au moins 25 × palier de l'objet**, × 0,5 / 0,75 / 0,25 (objet sous le palier de forgeron, au palier,
au-dessus). Passif humain : +10 % (« reputation_metier »). Récolte, pour une base de 10 :

| Palier \ niveau équivalent | 1 | 3 | 5 | 10 | 15 | 20 |
|---|---|---|---|---|---|---|
| 1 | 10 | 2 | 2 | 2 | 2 | 2 |
| 3 | 30 | 10 | 5 | 2 | 2 | 2 |
| 5 | 30 | 17 | 10 | 3 | 2 | 2 |
| 10 | 30 | 30 | 20 | 10 | 6 | 3 |
| 15 | 30 | 30 | 30 | 15 | 10 | 7 |
| 20 | 30 | 30 | 30 | 20 | 13 | 10 |

## Compétences

| Type | Compétence | Effet | Rang 1 | Rang 2 | Rang 3 | Rang 4 | Rang 5 |
|---|---|---|---|---|---|---|---|
| recolte | Abondance | +x % de chances d'une ressource de plus | 20 | 40 | 60 | 80 | 100 |
| recolte | Œil exercé | +x % de chances de ressource rare | 0,5 | 1 | 1,5 | 2 | 2,5 |
| recolte | Célérité | -x % de temps de récolte (1 s au moins) | 10 | 20 | 30 | 40 | 50 |
| artisanat | Précision | +x % au plancher des jets (75 % du maximum au départ) | 5 | 10 | 15 | 20 | 25 |
| eleveur | Apprivoisement | +x % de chances d'apprivoiser | 5 | 10 | 15 | 20 | 25 |
| eleveur | Dressage | -x % de temps de dressage à l'enclos | 10 | 20 | 30 | 40 | 50 |

- Récolte : quantité tirée dans [min, max], **+1** si le jet d'Abondance passe. Ressource rare :
  chance de base **1 %** + Œil exercé, un seul exemplaire à la place de la récolte.
- Temps de récolte (`Profession.harvest_time`) : (1,5 + 0,25 × palier) s × (1 − Célérité), 1 s au moins ;
  le personnage récolte sans bouger, la ressource lui est réservée.
- Forge : chaque ligne de total *T* se tire entre *T* × (0,75 + Précision) et *T*.

## Métiers de récolte

Colonnes : palier (`niveau` du nœud) ; quantité par récolte ; réputation de base (`xp`) et
réputation gagnée à niveau équivalent = palier (facteur 0,5) ; repousse en secondes ; temps de
récolte sans Célérité / au rang 5 ; ressource rare ; forge (caractéristique et matière de la
ressource récoltée) ; nombre de nœuds par carte.

### Agriculteur

*Fauche les champs sauvages : céréales et fibres.*

| Nœud | Palier | Objet | Qté | Rép. base | Rép. à sa mesure | Repousse (s) | Temps (s) | Rare | Forge | Cartes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Blé** (B) | 1 | Blé | 1–3 | 5 | 5 | 60–120 | 1,75 / 1 | Épi doré | — | grandesplaines_-1_1 ×2, grandesplaines_-2_0 ×4, grandesplaines_-3_1 ×3, grandesplaines_0_2 ×3, hautepierre_0_1 ×6 |
| **Lin** (J) | 3 | Lin | 1–2 | 8 | 8 | 60–120 | 2,25 / 1,12 | Lin des fées | Prospection, tissu | grandesplaines_-1_1 ×2, grandesplaines_-1_2 ×2, grandesplaines_-3_1 ×3, grandesplaines_-4_0 ×3, hautepierre_0_1 ×5 |
| **Avoine** (K) | 8 | Avoine | 1–2 | 12 | 12 | 90–150 | 3,5 / 1,75 | Avoine du Champion | — | grandesplaines_-2_2 ×3, grandesplaines_-4_1 ×2, grandesplaines_0_1 ×2, grandesplaines_0_2 ×2, hautepierre_0_1 ×4, hautepierre_1_4 ×2 |
| **Seigle** (S) | 15 | Seigle | 1–2 | 18 | 18 | 90–150 | 5,25 / 2,62 | Seigle ergoté | — | grandesplaines_-1_3 ×2, hautepierre_0_1 ×3, hautepierre_1_4 ×3 |
| **Chanvre** (V) | 22 | Chanvre | 1–2 | 25 | 25 | 120–180 | 7 / 3,5 | Chanvre d'acier | Initiative, tissu | hautepierre_0_1 ×2, hautepierre_1_4 ×3 |

### Bûcheron

*Abat les arbres pour en tirer du bois.*

| Nœud | Palier | Objet | Qté | Rép. base | Rép. à sa mesure | Repousse (s) | Temps (s) | Rare | Forge | Cartes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Frêne** (F) | 1 | Bois de frêne | 1–3 | 5 | 5 | 60–120 | 1,75 / 1 | Cœur de frêne | Agilité, bois | brumerive_-1_0 ×3, brumerive_-2_0 ×3, brumerive_0_0 ×5, brumerive_0_1 ×3, brumerive_1_-1 ×1, brumerive_1_-2 ×2, brumerive_1_1 ×2, brumerive_1_2 ×2, brumerive_2_0 ×3, crasse_roc_0_-1 ×3, crasse_roc_0_0 ×2, crasse_roc_0_1 ×1, crasse_roc_1_-1 ×3, crasse_roc_1_0 ×1, crasse_roc_3_0 ×3, crasse_roc_3_2 ×2, grandesplaines_-3_0 ×2, grandesplaines_0_1 ×2, hautepierre_2_0 ×2, sylvebrume_0_-1 ×3, sylvebrume_0_-2 ×2, sylvebrume_0_0 ×4, sylvebrume_0_1 ×3, sylvebrume_1_0 ×5, sylvebrume_2_0 ×2, sylvebrume_2_1 ×1, sylvebrume_3_0 ×3, sylvebrume_4_0 ×3 |
| **Chêne** (C) | 3 | Bois de chêne | 1–2 | 8 | 8 | 60–120 | 2,25 / 1,12 | Chêne des Anciens | Force, bois | brumerive_-1_0 ×1, brumerive_1_-2 ×1, brumerive_1_0 ×5, brumerive_1_1 ×2, brumerive_2_0 ×2, brumerive_2_1 ×2, crasse_roc_0_0 ×1, crasse_roc_0_2 ×1, crasse_roc_1_-1 ×1, crasse_roc_1_0 ×2, crasse_roc_1_1 ×1, crasse_roc_3_0 ×1, crasse_roc_3_2 ×2, hautepierre_0_2 ×2, hautepierre_2_0 ×2, hautepierre_4_2 ×1, sylvebrume_0_0 ×3, sylvebrume_1_0 ×3, sylvebrume_1_1 ×2, sylvebrume_1_2 ×1, sylvebrume_2_0 ×2, sylvebrume_3_0 ×1 |
| **If** (Y) | 8 | Bois d'if | 1–2 | 12 | 12 | 90–150 | 3,5 / 1,75 | If funèbre | Perception, bois | brumerive_1_2 ×2, brumerive_2_0 ×1, brumerive_2_1 ×2, brumerive_3_1 ×2, crasse_roc_0_2 ×1, crasse_roc_1_1 ×1, crasse_roc_2_1 ×1, hautepierre_0_2 ×2, hautepierre_1_0 ×2, hautepierre_1_3 ×1, hautepierre_2_0 ×1, sylvebrume_1_1 ×2, sylvebrume_1_2 ×2, sylvebrume_2_0 ×1, sylvebrume_2_1 ×2, sylvebrume_2_2 ×1 |
| **Hêtre** (H) | 15 | Bois de hêtre | 1–2 | 18 | 18 | 90–150 | 5,25 / 2,62 | Hêtre centenaire | Force, bois | hautepierre_1_0 ×2, hautepierre_1_1 ×1, hautepierre_1_3 ×2, hautepierre_2_3 ×2, hautepierre_2_4 ×1, hautepierre_3_0 ×1 |
| **Malorme** (L) | 22 | Bois de malorme | 1–2 | 25 | 25 | 120–180 | 7 / 3,5 | Malorme ensorcelée | Intelligence, bois | hautepierre_3_0 ×1, hautepierre_3_1 ×1, hautepierre_3_3 ×1, hautepierre_3_4 ×2, hautepierre_4_1 ×1, hautepierre_4_3 ×2 |

### Herboriste

*Cueille les plantes des prés et des berges.*

| Nœud | Palier | Objet | Qté | Rép. base | Rép. à sa mesure | Repousse (s) | Temps (s) | Rare | Forge | Cartes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Ortie** (O) | 1 | Ortie | 1–3 | 5 | 5 | 60–120 | 1,75 / 1 | Ortie royale | — | grandesplaines_-2_0 ×2, grandesplaines_-2_2 ×2, grandesplaines_-4_0 ×2, hautepierre_0_3 ×6 |
| **Trèfle** (Q) | 3 | Trèfle | 1–2 | 8 | 8 | 60–120 | 2,25 / 1,12 | Trèfle à quatre feuilles | — | grandesplaines_-2_1 ×3, grandesplaines_-3_0 ×2, grandesplaines_-3_2 ×2, hautepierre_0_3 ×5 |
| **Menthe** (P) | 8 | Menthe poivrée | 1–2 | 12 | 12 | 90–150 | 3,5 / 1,75 | Menthe glaciale | — | grandesplaines_-1_2 ×1, grandesplaines_-2_1 ×2, grandesplaines_-3_2 ×2, hautepierre_0_3 ×4 |
| **Sauge** (W) | 15 | Sauge | 1–2 | 18 | 18 | 90–150 | 5,25 / 2,62 | Sauge des Anciens | — | grandesplaines_-1_3 ×1, hautepierre_0_3 ×3, hautepierre_1_4 ×3 |
| **Piment** (Z) | 22 | Piment des forges | 1–2 | 25 | 25 | 120–180 | 7 / 3,5 | Piment du Dragon | — | hautepierre_0_3 ×2, hautepierre_1_4 ×3 |

### Mineur

*Extrait le minerai des rochers.*

| Nœud | Palier | Objet | Qté | Rép. base | Rép. à sa mesure | Repousse (s) | Temps (s) | Rare | Forge | Cartes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Cuivre** (U) | 1 | Minerai de cuivre | 1–3 | 5 | 5 | 60–120 | 1,75 / 1 | Cuivre vert-de-gris | Intelligence, minerai | brumerive_-1_2 ×2, brumerive_-2_1 ×2, brumerive_0_0 ×3, brumerive_0_1 ×2, brumerive_1_-1 ×3, brumerive_1_-3 ×1, brumerive_1_0 ×1, brumerive_2_-1 ×3, brumerive_2_-2 ×2, crasse_roc_0_-1 ×2, crasse_roc_0_-2 ×2, crasse_roc_0_0 ×3, crasse_roc_0_1 ×3, crasse_roc_1_-2 ×1, crasse_roc_1_0 ×3, crasse_roc_1_1 ×1, crasse_roc_2_0 ×2, crasse_roc_4_0 ×3, crasse_roc_4_1 ×2, grandesplaines_-4_1 ×2, grandesplaines_-4_2 ×1, sylvebrume_0_-1 ×1, sylvebrume_0_-3 ×1, sylvebrume_0_0 ×2, sylvebrume_0_1 ×2, sylvebrume_1_-1 ×3, sylvebrume_1_-2 ×2, sylvebrume_1_0 ×1, sylvebrume_3_2 ×2, sylvebrume_4_1 ×2 |
| **Fer** (I) | 3 | Minerai de fer | 1–2 | 8 | 8 | 60–120 | 2,25 / 1,12 | Fer météorique | Force, minerai | brumerive_-1_2 ×1, brumerive_-2_1 ×2, brumerive_1_-3 ×2, brumerive_1_0 ×3, brumerive_1_1 ×1, brumerive_2_-2 ×2, brumerive_2_1 ×2, brumerive_2_2 ×2, brumerive_3_1 ×1, crasse_roc_0_-2 ×1, crasse_roc_0_-3 ×2, crasse_roc_0_0 ×4, crasse_roc_0_2 ×1, crasse_roc_1_-2 ×2, crasse_roc_1_0 ×3, crasse_roc_1_1 ×2, crasse_roc_1_2 ×2, crasse_roc_2_0 ×2, crasse_roc_2_1 ×2, crasse_roc_2_2 ×2, crasse_roc_4_0 ×1, crasse_roc_4_1 ×2, grandesplaines_-2_3 ×1, grandesplaines_-4_2 ×2, hautepierre_4_2 ×2, sylvebrume_0_-3 ×2, sylvebrume_1_-2 ×2, sylvebrume_1_0 ×1, sylvebrume_1_1 ×2, sylvebrume_2_0 ×1, sylvebrume_2_1 ×1, sylvebrume_3_2 ×1, sylvebrume_4_1 ×2 |
| **Étain** (T) | 8 | Minerai d'étain | 1–2 | 12 | 12 | 90–150 | 3,5 / 1,75 | Étain chantant | Agilité, minerai | brumerive_1_2 ×2, brumerive_2_1 ×1, brumerive_2_2 ×2, brumerive_3_1 ×1, brumerive_3_2 ×1, crasse_roc_0_2 ×2, crasse_roc_1_1 ×1, crasse_roc_1_2 ×2, crasse_roc_2_1 ×2, crasse_roc_2_2 ×3, grandesplaines_-2_3 ×2, hautepierre_0_2 ×1, hautepierre_4_2 ×2, sylvebrume_1_2 ×1, sylvebrume_2_1 ×1, sylvebrume_2_2 ×2 |
| **Argent** (G) | 15 | Minerai d'argent | 1–2 | 18 | 18 | 90–150 | 5,25 / 2,62 | Argent lunaire | Perception, minerai | hautepierre_1_1 ×2, hautepierre_1_3 ×1, hautepierre_2_3 ×2, hautepierre_2_4 ×2, hautepierre_3_0 ×1, hautepierre_3_1 ×2, hautepierre_4_1 ×1, hautepierre_4_3 ×1 |
| **Obsidienne** (D) | 22 | Obsidienne | 1–2 | 25 | 25 | 120–180 | 7 / 3,5 | Obsidienne sanglante | Force, minerai | hautepierre_3_1 ×1, hautepierre_3_3 ×2, hautepierre_3_4 ×2, hautepierre_4_1 ×1, hautepierre_4_3 ×1, hautepierre_4_4 ×1 |

### Pêcheur

*Pêche depuis la berge, dans les remous des points d'eau.*

| Nœud | Palier | Objet | Qté | Rép. base | Rép. à sa mesure | Repousse (s) | Temps (s) | Rare | Forge | Cartes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Remous (goujon)** (Â) | 1 | Goujon | 1–3 | 5 | 5 | 60–120 | 1,75 / 1 | Goujon doré | — | brumerive_0_0 ×1, brumerive_0_1 ×2, brumerive_1_0 ×1, brumerive_1_1 ×1, crasse_roc_0_0 ×1, crasse_roc_0_1 ×1, crasse_roc_1_0 ×2, sylvebrume_0_0 ×2, sylvebrume_0_1 ×2, sylvebrume_1_0 ×1, sylvebrume_2_0 ×2 |
| **Remous (perche)** (Ê) | 3 | Perche | 1–2 | 8 | 8 | 60–120 | 2,25 / 1,12 | Perche arc-en-ciel | — | brumerive_0_0 ×1, brumerive_0_1 ×4, brumerive_1_0 ×1, brumerive_1_1 ×1, brumerive_3_1 ×2, crasse_roc_0_0 ×1, crasse_roc_0_1 ×1, crasse_roc_1_0 ×2, crasse_roc_1_2 ×6, crasse_roc_1_3 ×1, hautepierre_0_1 ×1, hautepierre_0_3 ×2, hautepierre_1_4 ×2, sylvebrume_0_0 ×3, sylvebrume_0_1 ×2, sylvebrume_1_0 ×1, sylvebrume_2_0 ×4, sylvebrume_2_1 ×1 |
| **Remous (truite)** (Î) | 8 | Truite | 1–2 | 12 | 12 | 90–150 | 3,5 / 1,75 | Truite saumonée | — | brumerive_3_1 ×4, crasse_roc_1_2 ×8, crasse_roc_1_3 ×2, hautepierre_0_1 ×2, hautepierre_0_2 ×4, hautepierre_0_3 ×4, hautepierre_1_3 ×1, hautepierre_1_4 ×4, hautepierre_2_3 ×2, hautepierre_2_4 ×3, sylvebrume_2_1 ×2 |
| **Remous (brochet)** (Ô) | 15 | Brochet | 1–2 | 18 | 18 | 90–150 | 5,25 / 2,62 | Brochet centenaire | — | cendre_0_0 ×4, hautepierre_0_2 ×4, hautepierre_1_3 ×2, hautepierre_2_3 ×4, hautepierre_2_4 ×3, hautepierre_3_4 ×2 |
| **Remous (anguille des galeries)** (Û) | 22 | Anguille des galeries | 1–2 | 25 | 25 | 120–180 | 7 / 3,5 | Anguille électrique | — | cendre_0_0 ×4, hautepierre_3_4 ×2 |

## Forge personnalisée

`core/items/forge.gd` (GDD § 10.4). À l'enclume de la maison, on choisit un type d'objet et on y
pose **8 ressources différentes au plus** (les cases de la recette, quantité libre), matières obligatoires comprises. Chaque ressource de monstre donne
une caractéristique (plusieurs pour certaines ressources de haut palier, chacune à sa valeur pleine)
selon son palier. Une ligne vaut au plus **20 points de score par palier de forge** (`Forge.line_cap`, palier de
réputation de forgeron : Apprenti 1 à Légende 5, Inconnu compté 1 ; PA 100 points de score, PM 80 points de score, Portée 60 points de score : perdus avant leur palier)
et un objet a au plus **8 lignes**. Le palier de l'objet est la moyenne des paliers (pondérée
par les quantités) ; les jets sont tirés entre 75 % et 100 % du total (plus avec Précision).
PA, PM, Portée : 1 par ressource quel que soit le palier, 1 au plus par objet. La caractéristique d'une ressource
n'est lisible qu'après un premier objet forgé, et seulement si le palier de réputation
de forgeron atteint son palier (`Forge.reveals`). Réputation : voir « Réputation gagnée ».

### Valeur d'une ressource

`Forge.value` : max(1, arrondi(palier × poids)) (palier 1 à 5), **× 3 pour une ressource rare** ; poids = points de
la caractéristique pour un point de score (le tableau donne la valeur d'une ressource non rare).

| Caractéristique | Poids | Plafond d'une ligne (paliers de forge 1 à 5) | P1 | P2 | P3 | P4 | P5 |
|---|---|---|---|---|---|---|---|
| Force | 1 | 20 / 40 / 60 / 80 / 100 | 1 | 2 | 3 | 4 | 5 |
| Intelligence | 1 | 20 / 40 / 60 / 80 / 100 | 1 | 2 | 3 | 4 | 5 |
| Perception | 1 | 20 / 40 / 60 / 80 / 100 | 1 | 2 | 3 | 4 | 5 |
| Agilité | 1 | 20 / 40 / 60 / 80 / 100 | 1 | 2 | 3 | 4 | 5 |
| Vitalité | 4 | 80 / 160 / 240 / 320 / 400 | 4 | 8 | 12 | 16 | 20 |
| Initiative | 10 | 200 / 400 / 600 / 800 / 1000 | 10 | 20 | 30 | 40 | 50 |
| Prospection | 0,34 | 6 / 13 / 20 / 27 / 34 | 1 | 1 | 1 | 1 | 2 |
| Dommages | 0,34 | 6 / 13 / 20 / 27 / 34 | 1 | 1 | 1 | 1 | 2 |
| % Critique | 0,1 | 2 / 4 / 6 / 8 / 10 | 1 | 1 | 1 | 1 | 1 |
| Soins | 0,34 | 6 / 13 / 20 / 27 / 34 | 1 | 1 | 1 | 1 | 2 |
| % Dégâts dévastateurs | 0,1 | 2 / 4 / 6 / 8 / 10 | 1 | 1 | 1 | 1 | 1 |
| Dégâts dévastateurs | 0,05 | 1 / 2 / 3 / 4 / 5 | 1 | 1 | 1 | 1 | 1 |
| % Dégâts spectraux | 0,1 | 2 / 4 / 6 / 8 / 10 | 1 | 1 | 1 | 1 | 1 |
| Dégâts spectraux | 0,05 | 1 / 2 / 3 / 4 / 5 | 1 | 1 | 1 | 1 | 1 |
| Réduction de dégâts | 0,08 | 1 / 3 / 4 / 6 / 8 | 1 | 1 | 1 | 1 | 1 |
| % Dommages de mêlée | 0,03 | 0 / 1 / 1 / 2 / 3 | 1 | 1 | 1 | 1 | 1 |
| Tacle | 0,1 | 2 / 4 / 6 / 8 / 10 | 1 | 1 | 1 | 1 | 1 |
| Fuite | 0,1 | 2 / 4 / 6 / 8 / 10 | 1 | 1 | 1 | 1 | 1 |
| Retrait PA | 0,2 | 4 / 8 / 12 / 16 / 20 | 1 | 1 | 1 | 1 | 1 |
| Retrait PM | 0,2 | 4 / 8 / 12 / 16 / 20 | 1 | 1 | 1 | 1 | 1 |
| % Épines brutes | 0,05 | 1 / 2 / 3 / 4 / 5 | 1 | 1 | 1 | 1 | 1 |
| Épines brutes | 0,07 | 1 / 2 / 4 / 5 / 7 | 1 | 1 | 1 | 1 | 1 |
| % Épines Acier | 0,06 | 1 / 2 / 3 / 5 / 6 | 1 | 1 | 1 | 1 | 1 |
| % Épines Flamme | 0,06 | 1 / 2 / 3 / 5 / 6 | 1 | 1 | 1 | 1 | 1 |
| % Épines Givre | 0,06 | 1 / 2 / 3 / 5 / 6 | 1 | 1 | 1 | 1 | 1 |
| % Épines Tempête | 0,06 | 1 / 2 / 3 / 5 / 6 | 1 | 1 | 1 | 1 | 1 |
| % Épines Sacré | 0,06 | 1 / 2 / 3 / 5 / 6 | 1 | 1 | 1 | 1 | 1 |
| % Épines Impie | 0,06 | 1 / 2 / 3 / 5 / 6 | 1 | 1 | 1 | 1 | 1 |
| Épines Acier | 0,09 | 1 / 3 / 5 / 7 / 9 | 1 | 1 | 1 | 1 | 1 |
| Épines Flamme | 0,09 | 1 / 3 / 5 / 7 / 9 | 1 | 1 | 1 | 1 | 1 |
| Épines Givre | 0,09 | 1 / 3 / 5 / 7 / 9 | 1 | 1 | 1 | 1 | 1 |
| Épines Tempête | 0,09 | 1 / 3 / 5 / 7 / 9 | 1 | 1 | 1 | 1 | 1 |
| Épines Sacré | 0,09 | 1 / 3 / 5 / 7 / 9 | 1 | 1 | 1 | 1 | 1 |
| Épines Impie | 0,09 | 1 / 3 / 5 / 7 / 9 | 1 | 1 | 1 | 1 | 1 |
| Dommages Acier | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Dommages Flamme | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Dommages Givre | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Dommages Tempête | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Dommages Sacré | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Dommages Impie | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Soins Acier | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Soins Flamme | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Soins Givre | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Soins Tempête | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Soins Sacré | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| Soins Impie | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| % Résistance Acier | 0,12 | 2 / 5 / 7 / 10 / 12 | 1 | 1 | 1 | 1 | 1 |
| % Résistance Flamme | 0,12 | 2 / 5 / 7 / 10 / 12 | 1 | 1 | 1 | 1 | 1 |
| % Résistance Givre | 0,12 | 2 / 5 / 7 / 10 / 12 | 1 | 1 | 1 | 1 | 1 |
| % Résistance Tempête | 0,12 | 2 / 5 / 7 / 10 / 12 | 1 | 1 | 1 | 1 | 1 |
| % Résistance Sacré | 0,12 | 2 / 5 / 7 / 10 / 12 | 1 | 1 | 1 | 1 | 1 |
| % Résistance Impie | 0,12 | 2 / 5 / 7 / 10 / 12 | 1 | 1 | 1 | 1 | 1 |
| % Profusion (outil) | 0,3 | 6 / 12 / 18 / 24 / 30 | 1 | 1 | 1 | 1 | 2 |
| Flair (outil) | 0,5 | 10 / 20 / 30 / 40 / 50 | 1 | 1 | 2 | 2 | 3 |
| % Dextérité (outil) | 0,15 | 3 / 6 / 9 / 12 / 15 | 1 | 1 | 1 | 1 | 1 |
| Minutie (outil) | 0,1 | 2 / 4 / 6 / 8 / 10 | 1 | 1 | 1 | 1 | 1 |
| % Épargne (outil) | 0,1 | 2 / 4 / 6 / 8 / 10 | 1 | 1 | 1 | 1 | 1 |
| Distillation (outil) | 0,1 | 2 / 4 / 6 / 8 / 10 | 1 | 1 | 1 | 1 | 1 |
| % Sagacité (outil) | 0,05 | 1 / 2 / 3 / 4 / 5 | 1 | 1 | 1 | 1 | 1 |
| % Main verte (outil) | 0,2 | 4 / 8 / 12 / 16 / 20 | 1 | 1 | 1 | 1 | 1 |
| PA | fixe | 0 / 0 / 0 / 0 / 1 | 1 | 1 | 1 | 1 | 1 |
| PM | fixe | 0 / 0 / 0 / 1 / 1 | 1 | 1 | 1 | 1 | 1 |
| Portée | fixe | 0 / 0 / 1 / 1 / 1 | 1 | 1 | 1 | 1 | 1 |

### Types d'objets

| Type | Métier | Matières obligatoires | Noms proposés | Attaque (dégâts selon le palier : × (1 + (P − 1) / 20) ; élément de la carac. élémentaire la plus forte, Sacré / Impie si leurs deux caracs sont à 10 % près) |
|---|---|---|---|---|
| epee | Forgeron | minerai, bois | Épée, Lame, Glaive | 4 PA, portée 1, 1/tour ; P1 : 7–11 Acier / P5 : 8–13 Acier / P10 : 10–16 Acier / P20 : 14–21 Acier / P30 : 17–27 Acier |
| arc | Forgeron | minerai, bois | Arc, Fronde | 4 PA, portée 2–5, 1/tour ; P1 : 5–8 Tempête / P5 : 6–10 Tempête / P10 : 7–12 Tempête / P20 : 10–16 Tempête / P30 : 12–20 Tempête |
| baton | Forgeron | minerai, bois | Bâton, Canne | 3 PA, portée 1–2, 1/tour ; P1 : 4–7 Givre / P5 : 5–8 Givre / P10 : 6–10 Givre / P20 : 8–14 Givre / P30 : 10–17 Givre |
| dague | Forgeron | minerai, bois | Dague, Couteau, Surin | 3 PA, portée 1, 2/tour ; P1 : 5–8 Impie / P5 : 6–10 Impie / P10 : 7–12 Impie / P20 : 10–16 Impie / P30 : 12–20 Impie |
| masse | Forgeron | minerai, bois | Masse, Marteau, Gourdin | 4 PA, portée 1, 1/tour ; P1 : 7–11 Sacré / P5 : 8–13 Sacré / P10 : 10–16 Sacré / P20 : 14–21 Sacré / P30 : 17–27 Sacré |
| sceptre | Forgeron | minerai, bois | Sceptre, Baguette | 4 PA, portée 2–5, 1/tour ; P1 : 5–8 Flamme / P5 : 6–10 Flamme / P10 : 7–12 Flamme / P20 : 10–16 Flamme / P30 : 12–20 Flamme |
| coiffe_metal | Forgeron | minerai | Heaume, Casque | — |
| cape_metal | Forgeron | minerai | Plastron, Cuirasse | — |
| ceinture_metal | Forgeron | minerai | Ceinture de mailles, Tassettes | — |
| bottes_metal | Forgeron | minerai | Solerets, Grèves | — |
| pioche | Forgeron | minerai, bois | Pioche, Pic | — |
| hache | Forgeron | minerai, bois | Hache, Cognée | — |
| faucille | Forgeron | minerai, bois | Faucille, Serpette | — |
| serpe | Forgeron | minerai, bois | Serpe, Sécateur | — |
| canne_a_peche | Forgeron | minerai, bois | Canne à pêche, Gaule | — |
| marteau_de_forgeron | Forgeron | minerai, bois | Marteau de forgeron, Maillet | — |
| coiffe | Costumier | tissu | Coiffe, Chapeau, Bonnet | — |
| coiffe_cuir | Costumier | cuir | Capuche, Casquette | — |
| cape | Costumier | tissu | Cape, Manteau, Pèlerine | — |
| cape_cuir | Costumier | cuir | Pelisse, Caban | — |
| ceinture_tissu | Costumier | tissu | Écharpe, Cordelière | — |
| ceinture | Costumier | cuir | Ceinture, Ceinturon | — |
| bottes_tissu | Costumier | tissu | Chaussons, Pantoufles | — |
| bottes | Costumier | cuir | Bottes, Souliers, Sandales | — |
| amulette | Joaillier | minerai | Amulette, Médaillon, Pendentif | — |
| anneau | Joaillier | minerai | Anneau, Bague, Chevalière | — |

### Ressources

Toutes les ressources qui servent à la forge (caractéristique ou matière), par palier.

| Ressource | Palier | Rareté | Caractéristique | Valeur | Matière | Obtention |
|---|---|---|---|---|---|---|
| **Aile de vampipistrelle** | 1 | commun | Force | +1 | cuir | Vampipistrelle comtesse (élite), palier 2 88 % ×2–4<br>Vampipistrelle, palier 1 55 % ×1–2 |
| **Bandeau de braillard** | 1 | commun | Agilité | +1 | — | Grand Gueulard (élite), palier 2 90 % ×2–4<br>Apprenti braillard, palier 1 55 % ×1–2 |
| **Bave de limace** | 1 | commun | Perception | +1 | — | Limace reine (élite), palier 1 90 % ×2–4<br>Limace gourmande, palier 1 60 % ×1–2 |
| **Bec de colombe** | 1 | rare | Dommages Sacré | +3 | — | Colombe baptiste, palier 1 10 % |
| **Bois de cerf enchanté** | 1 | peu_commun | Intelligence | +1 | — | Grand cerf de la Lisière (élite), palier 2 60 % ×1–2<br>Cerf enchanté, palier 1 20 % |
| **Bois de chêne** | 1 | peu_commun | Force | +1 | bois | Bûcheron (Chêne) |
| **Bois de frêne** | 1 | commun | Agilité | +1 | bois | Bûcheron (Frêne) |
| **Braise vive** | 1 | peu_commun | Vitalité | +4 | — | Grande Étincelle (élite), palier 1 60 % ×1–2<br>Étincelle folle, palier 1 15 % |
| **Caillou de fronde** | 1 | commun | Perception | +1 | — | Frondeur vétéran (élite), palier 2 90 % ×2–5<br>Gobelin frondeur, palier 1 60 % ×1–3 |
| **Carapace de grouilleur** | 1 | commun | Force | +1 | — | Grouilleur ancestral (élite), palier 2 90 % ×2–4<br>Grouilleur, palier 1 50 % ×1–2 |
| **Carnet de factures** | 1 | peu_commun | Intelligence | +1 | — | Contrôleur des Poids et Mesures (élite), palier 2 60 % ×1–2<br>Apprenti mineur, palier 1 15 % |
| **Chapeau de morille** | 1 | commun | Intelligence | +1 | — | Vieille Morille rancunière (élite), palier 1 90 % ×2–4<br>Morille grincheuse, palier 1 60 % ×1–2 |
| **Chapeau de vesse** | 1 | peu_commun | Agilité | +1 | — | Pied-de-Mouton ancestral (élite), palier 2 60 % ×1–2<br>Vesse-de-loup bavarde, palier 1 15 % |
| **Chêne des Anciens** | 1 | rare | % Résistance Acier | +3 | bois | Bûcheron (Chêne, rare) |
| **Cloche de poche** | 1 | peu_commun | Perception | +1 | — | Grand Gueulard (élite), palier 2 60 % ×1–2<br>Apprenti braillard, palier 1 15 % |
| **Corne spiralée** | 1 | peu_commun | Perception | +1 | — | Grand Bélier Corne-de-Brume (élite), palier 2 60 % ×1–2<br>Bélier des cimes, palier 1 15 % |
| **Croc de loup** | 1 | commun | Perception | +1 | — | Loup alpha (élite), palier 2 90 % ×2–4<br>Loup des collines, palier 1 50 % ×1–2 |
| **Cuivre vert-de-gris** | 1 | rare | Dommages Flamme | +3 | minerai | Mineur (Cuivre, rare) |
| **Cœur de frêne** | 1 | rare | % Résistance Tempête | +3 | bois | Bûcheron (Frêne, rare) |
| **Dent de rat** | 1 | commun | Agilité | +1 | — | Rat-roi (élite), palier 1 70 % ×1–2<br>Rat des galeries, palier 1 30 % |
| **Défense de goret** | 1 | peu_commun | Vitalité | +4 | — | Goret à trois défenses (élite), palier 1 60 % ×1–2<br>Goret de braise, palier 1 15 % |
| **Esquille d'os** | 1 | commun | Agilité | +1 | — | Fémur du Général (élite), palier 1 90 % ×2–4<br>Os errant, palier 1 60 % ×1–2 |
| **Fer météorique** | 1 | rare | Dommages Acier | +3 | minerai | Mineur (Fer, rare) |
| **Fiche de paie gobeline** | 1 | peu_commun | Vitalité | +4 | — | Frondeur vétéran (élite), palier 2 50 %<br>Gobelin frondeur, palier 1 15 % |
| **Fragment indécis** | 1 | commun | Intelligence | +1 | — | Grand Mal-Éclos (élite), palier 2 90 % ×2–4<br>Élémentaire mal éclos, palier 1 55 % ×1–2 |
| **Glande acide** | 1 | peu_commun | Vitalité | +4 | — | Grouilleur ancestral (élite), palier 2 50 % ×1–2<br>Grouilleur, palier 1 15 % |
| **Griffe de taupe** | 1 | commun | Force | +1 | — | Taupe contremaîtresse (élite), palier 1 90 % ×2–4<br>Taupe-pioche, palier 1 60 % ×1–2 |
| **Guano luisant** | 1 | peu_commun | % Critique | +1 | — | Vampipistrelle comtesse (élite), palier 2 48 %<br>Vampipistrelle, palier 1 12 % |
| **Laine d'agneau géant** | 1 | commun | Force | +1 | — | Agneau-Montagne (élite), palier 1 90 % ×2–4<br>Agneau géant, palier 1 60 % ×1–2 |
| **Larme de source** | 1 | peu_commun | Perception | +1 | — | Grand Mal-Éclos (élite), palier 2 60 % ×1–2<br>Élémentaire mal éclos, palier 1 15 % |
| **Larme gelée** | 1 | commun | Perception | +1 | — | Grande Pleureuse (élite), palier 1 90 % ×2–4<br>Pleureuse de l'Ossuaire, palier 1 55 % ×1–2 |
| **Lin** | 1 | commun | Prospection | +1 | tissu | Agriculteur (Lin) |
| **Lin des fées** | 1 | rare | Portée | +1 | tissu | Agriculteur (Lin, rare) |
| **Minerai de cuivre** | 1 | commun | Intelligence | +1 | minerai | Mineur (Cuivre) |
| **Minerai de fer** | 1 | peu_commun | Force | +1 | minerai | Mineur (Fer) |
| **Moelle fossile** | 1 | peu_commun | Vitalité | +4 | — | Fémur du Général (élite), palier 1 60 % ×1–2<br>Os errant, palier 1 15 % |
| **Mucus épais** | 1 | peu_commun | Vitalité | +4 | — | Limace reine (élite), palier 1 60 % ×1–2<br>Limace gourmande, palier 1 15 % |
| **Mèche de lampe** | 1 | commun | Agilité | +1 | — | Contrôleur des Poids et Mesures (élite), palier 2 90 % ×2–4<br>Apprenti mineur, palier 1 55 % ×1–2 |
| **Peau de loup** | 1 | commun | Initiative | +10 | cuir | Loup alpha (élite), palier 2 70 % ×1–2<br>Loup des collines, palier 1 30 % |
| **Plume de colombe** | 1 | commun | Force, Intelligence | +1, +1 | — | Colombe baptiste, palier 1 50 % |
| **Poil scintillant** | 1 | commun | Force | +1 | — | Grand cerf de la Lisière (élite), palier 2 90 % ×2–4<br>Cerf enchanté, palier 1 50 % ×1–2 |
| **Queue de rat** | 1 | commun | Prospection | +1 | cuir | Rat-roi (élite), palier 1 90 % ×2–4<br>Rat des galeries, palier 1 60 % ×1–2 |
| **Sabot d'agneau** | 1 | peu_commun | Vitalité | +4 | — | Agneau-Montagne (élite), palier 1 60 % ×1–2<br>Agneau géant, palier 1 15 % |
| **Soie de goret** | 1 | commun | Intelligence | +1 | — | Goret à trois défenses (élite), palier 1 90 % ×2–4<br>Goret de braise, palier 1 60 % ×1–2 |
| **Spores bavardes** | 1 | commun | Intelligence | +1 | — | Pied-de-Mouton ancestral (élite), palier 2 90 % ×2–4<br>Vesse-de-loup bavarde, palier 1 55 % ×1–2 |
| **Spores grincheuses** | 1 | peu_commun | Dommages | +1 | — | Vieille Morille rancunière (élite), palier 1 48 %<br>Morille grincheuse, palier 1 12 % |
| **Squelette de colombe** | 1 | legendaire | PM | +1 | — | Colombe baptiste, palier 1 0 % |
| **Sève ancienne** | 1 | rare | Intelligence | +3 | — | Arbre millénaire (élite), palier 2 40 % ×1–2<br>Arbre vivant, palier 1 10 % |
| **Toison crépitante** | 1 | commun | Agilité | +1 | — | Grand Bélier Corne-de-Brume (élite), palier 2 90 % ×2–4<br>Bélier des cimes, palier 1 55 % ×1–2 |
| **Velours de taupe** | 1 | peu_commun | Vitalité | +4 | — | Taupe contremaîtresse (élite), palier 1 60 % ×1–2<br>Taupe-pioche, palier 1 15 % |
| **Voile de deuil** | 1 | peu_commun | Vitalité | +4 | — | Grande Pleureuse (élite), palier 1 60 % ×1–2<br>Pleureuse de l'Ossuaire, palier 1 15 % |
| **Écorce vivante** | 1 | commun | Agilité | +1 | — | Arbre millénaire (élite), palier 2 90 % ×2–5<br>Arbre vivant, palier 1 60 % ×1–3 |
| **Étincelle captive** | 1 | commun | Agilité | +1 | — | Grande Étincelle (élite), palier 1 90 % ×2–4<br>Étincelle folle, palier 1 60 % ×1–2 |
| **Bec d'ampa brun** | 2 | rare | Intelligence, Agilité | +6, +6 | — | Grand ampa brun (élite), palier 2 30 %<br>Ampa brun, palier 2 10 % |
| **Bec d'ampa cramoisi** | 2 | rare | Force, Perception | +6, +6 | — | Grand ampa cramoisi (élite), palier 2 30 %<br>Ampa cramoisi, palier 2 10 % |
| **Bec d'ampa empire** | 2 | rare | Agilité, Perception | +6, +6 | — | Grand ampa empire (élite), palier 2 30 %<br>Ampa empire, palier 2 10 % |
| **Bec d'ampa ocre** | 2 | rare | Intelligence, Force | +6, +6 | — | Grand ampa ocre (élite), palier 2 30 %<br>Ampa ocre, palier 2 10 % |
| **Bec d'ampa roux** | 2 | rare | Intelligence, Perception | +6, +6 | — | Grand ampa roux (élite), palier 2 30 %<br>Ampa roux, palier 2 10 % |
| **Bec d'ampa stratos** | 2 | rare | Force, Agilité | +6, +6 | — | Grand ampa stratos (élite), palier 2 30 %<br>Ampa stratos, palier 2 10 % |
| **Bois d'if** | 2 | peu_commun | Perception | +2 | bois | Bûcheron (If) |
| **Bon de coupe** | 2 | peu_commun | Perception | +2 | — | Abatteur en chef (élite), palier 2 48 %<br>Bûcheron de Brumerive, palier 2 12 % |
| **Boulon tordu** | 2 | commun | Force | +2 | — | Ferrailleur blindé (élite), palier 2 90 % ×2–4<br>Ferrailleur orc, palier 2 50 % ×1–2 |
| **Certificat médical de paille** | 2 | rare | % Résistance Tempête | +3 | — | Épouvantail en arrêt maladie, palier 2 10 % |
| **Chapeau du Père Fauchard** | 2 | commun | Initiative | +20 | — | Père Fauchard, Épouvantail en chef (mini-boss), palier 2 60 % |
| **Citrouille grimaçante** | 2 | peu_commun | Agilité | +2 | — | Grand Épouvantail (élite), palier 2 48 %<br>Épouvantail démotivé, palier 2 12 % |
| **Contrat de golem** | 2 | peu_commun | Vitalité | +8 | — | Golem de filon d'or (élite), palier 2 50 % ×1–2<br>Golem de minerai, palier 2 12 % |
| **Copeaux de bois** | 2 | commun | Initiative | +20 | — | Abatteur en chef (élite), palier 2 88 % ×2–5<br>Bûcheron de Brumerive, palier 2 55 % ×1–3 |
| **Corne du Balourd** | 2 | rare | PA | +1 | — | Le Balourd des Abîmes (mini-boss), palier 2 100 % |
| **Crochet d'araignée** | 2 | peu_commun | Prospection | +1 | — | Grande Tisseuse (élite), palier 3 48 %<br>Tisseuse de brume, palier 2 12 % |
| **Cœur d'ampa brun** | 2 | legendaire | Dommages Flamme, Dommages Tempête | +3, +3 | — | Grand ampa brun (élite), palier 2 1 %<br>Ampa brun, palier 2 0 % |
| **Cœur d'ampa cramoisi** | 2 | legendaire | Dommages Acier, Dommages Givre | +3, +3 | — | Grand ampa cramoisi (élite), palier 2 1 %<br>Ampa cramoisi, palier 2 0 % |
| **Cœur d'ampa empire** | 2 | legendaire | Dommages Tempête, Dommages Givre | +3, +3 | — | Grand ampa empire (élite), palier 2 1 %<br>Ampa empire, palier 2 0 % |
| **Cœur d'ampa ocre** | 2 | legendaire | Dommages Flamme, Dommages Acier | +3, +3 | — | Grand ampa ocre (élite), palier 2 1 %<br>Ampa ocre, palier 2 0 % |
| **Cœur d'ampa roux** | 2 | legendaire | Dommages Flamme, Dommages Givre | +3, +3 | — | Grand ampa roux (élite), palier 2 1 %<br>Ampa roux, palier 2 0 % |
| **Cœur d'ampa stratos** | 2 | legendaire | Dommages Acier, Dommages Tempête | +3, +3 | — | Grand ampa stratos (élite), palier 2 1 %<br>Ampa stratos, palier 2 0 % |
| **Cœur de l'Indécis** | 2 | rare | Dommages Flamme | +3 | — | L'Indécis (mini-boss), palier 2 100 % |
| **Cœur de paille** | 2 | legendaire | Vitalité | +8 | — | Père Fauchard, Épouvantail en chef (mini-boss), palier 2 1 % |
| **Fil de brume** | 2 | commun | Perception | +2 | — | Grande Tisseuse (élite), palier 3 88 % ×2–5<br>Tisseuse de brume, palier 2 55 % ×1–3 |
| **Filament blanc** | 2 | commun | Force | +2 | — | Grand Réseau errant (élite), palier 2 90 % ×2–4<br>Mycélium errant, palier 2 50 % ×1–2 |
| **Galet de source** | 2 | commun | Force | +2 | — | Gardien du Puits (élite), palier 2 90 % ×2–4<br>Gardien de source, palier 2 50 % ×1–2 |
| **Glaive brisé d'ange** | 2 | rare | Dommages Acier | +3 | — | Ange, palier 2 12 % |
| **Gnôle de raid** | 2 | commun | Force | +2 | — | Défonceur de portes (élite), palier 3 88 % ×2–4<br>Gobelin briseur, palier 2 55 % ×1–2 |
| **If funèbre** | 2 | rare | % Résistance Givre | +3 | bois | Bûcheron (If, rare) |
| **Lame de la faux du Père Fauchard** | 2 | rare | Dommages Tempête | +3 | — | Père Fauchard, Épouvantail en chef (mini-boss), palier 2 15 % |
| **Louche de Krasbouk** | 2 | rare | Vitalité | +24 | — | Krasbouk, Chef de Raid (syndiqué) (mini-boss), palier 2 90 % ×2–4 |
| **Maillon de cotte** | 2 | commun | Intelligence | +2 | — | Sergent de la milice (élite), palier 2 80 % ×2–5<br>Milicien de Hautepierre, palier 2 50 % ×1–3 |
| **Minerai d'étain** | 2 | commun | Agilité | +2 | minerai | Mineur (Étain) |
| **Motte d'humus** | 2 | peu_commun | Vitalité | +8 | — | Grand Réseau errant (élite), palier 2 50 % ×1–2<br>Mycélium errant, palier 2 12 % |
| **Mâchoire de Gorgrak** | 2 | rare | Dommages Flamme | +3 | — | Gorgrak la Grande Gueule (mini-boss), palier 2 100 % |
| **Mèche de barbe du Doyen** | 2 | rare | Dommages Tempête | +3 | — | Le Doyen Lentissime (mini-boss), palier 2 100 % |
| **Médaille de service** | 2 | peu_commun | Intelligence | +2 | — | Adjudant Rotule (élite), palier 2 50 % ×1–2<br>Vétéran de la Première Ombre, palier 2 12 % |
| **Médaille en chocolat** | 2 | peu_commun | Intelligence | +2 | — | Défonceur de portes (élite), palier 3 48 %<br>Gobelin briseur, palier 2 12 % |
| **Noyau de gardien** | 2 | peu_commun | Vitalité | +8 | — | Gardien du Puits (élite), palier 2 50 % ×1–2<br>Gardien de source, palier 2 12 % |
| **Ordre de raid** | 2 | peu_commun | Perception | +2 | — | Pillard émérite (élite), palier 2 48 %<br>Gobelin pillard, palier 2 12 % |
| **Paille d'arrêt maladie** | 2 | commun | Agilité | +2 | — | Épouvantail en arrêt maladie, palier 2 50 % |
| **Paille ensorcelée** | 2 | commun | Agilité | +2 | — | Grand Épouvantail (élite), palier 2 90 % ×2–5<br>Épouvantail démotivé, palier 2 60 % ×1–3 |
| **Plan de casse** | 2 | peu_commun | Perception | +2 | — | Défonceur de portes (élite), palier 3 32 %<br>Gobelin briseur, palier 2 8 % |
| **Plaque rouillée** | 2 | commun | Force | +2 | — | Adjudant Rotule (élite), palier 2 90 % ×2–4<br>Vétéran de la Première Ombre, palier 2 50 % ×1–2 |
| **Plume d'ampa brun** | 2 | commun | % Résistance Flamme, % Résistance Tempête | +1, +1 | — | Grand ampa brun (élite), palier 2 90 % ×2–4<br>Ampa brun, palier 2 55 % ×1–2 |
| **Plume d'ampa cramoisi** | 2 | commun | % Résistance Acier, % Résistance Givre | +1, +1 | — | Grand ampa cramoisi (élite), palier 2 90 % ×2–4<br>Ampa cramoisi, palier 2 55 % ×1–2 |
| **Plume d'ampa empire** | 2 | commun | % Résistance Tempête, % Résistance Givre | +1, +1 | — | Grand ampa empire (élite), palier 2 90 % ×2–4<br>Ampa empire, palier 2 55 % ×1–2 |
| **Plume d'ampa ocre** | 2 | commun | % Résistance Flamme, % Résistance Acier | +1, +1 | — | Grand ampa ocre (élite), palier 2 90 % ×2–4<br>Ampa ocre, palier 2 55 % ×1–2 |
| **Plume d'ampa roux** | 2 | commun | % Résistance Flamme, % Résistance Givre | +1, +1 | — | Grand ampa roux (élite), palier 2 90 % ×2–4<br>Ampa roux, palier 2 55 % ×1–2 |
| **Plume d'ampa stratos** | 2 | commun | % Résistance Acier, % Résistance Tempête | +1, +1 | — | Grand ampa stratos (élite), palier 2 90 % ×2–4<br>Ampa stratos, palier 2 55 % ×1–2 |
| **Plume d'ange** | 2 | commun | Force, Intelligence | +3, +3 | — | Ange, palier 2 35 % |
| **Plume de bourrasque** | 2 | peu_commun | Vitalité | +8 | — | Grand Esprit des cimes (élite), palier 2 50 % ×1–2<br>Esprit des bourrasques, palier 2 12 % |
| **Pépite animée** | 2 | commun | Perception | +2 | — | Golem de filon d'or (élite), palier 2 90 % ×2–4<br>Golem de minerai, palier 2 50 % ×1–2 |
| **Registre des heures** | 2 | peu_commun | Dommages | +1 | — | Contremaître en chef (élite), palier 3 48 %<br>Contremaître zélé, palier 2 12 % |
| **Sac de rapine** | 2 | commun | Vitalité | +8 | — | Pillard émérite (élite), palier 2 88 % ×2–4<br>Gobelin pillard, palier 2 55 % ×1–2 |
| **Sacré cœur** | 2 | legendaire | Force, Intelligence | +30, +30 | — | Ange, palier 2 0 % |
| **Sceau du Trésorier** | 2 | rare | Dommages Acier | +3 | — | Grand Trésorier Orbaril (mini-boss), palier 2 100 % |
| **Sifflet de contremaître** | 2 | commun | Agilité | +2 | — | Contremaître en chef (élite), palier 3 80 % ×2–4<br>Contremaître zélé, palier 2 50 % ×1–2 |
| **Soie de la Mère-Toile** | 2 | rare | PM | +1 | — | La Mère-Toile (mini-boss), palier 2 100 % |
| **Souffle en bouteille** | 2 | commun | Intelligence | +2 | — | Grand Esprit des cimes (élite), palier 2 90 % ×2–4<br>Esprit des bourrasques, palier 2 50 % ×1–2 |
| **Tôle noircie** | 2 | peu_commun | Vitalité | +8 | — | Ferrailleur blindé (élite), palier 2 50 % ×1–2<br>Ferrailleur orc, palier 2 12 % |
| **Écho de la Rumeur** | 2 | rare | Dommages Givre | +3 | — | La Rumeur (mini-boss), palier 2 100 % |
| **Écusson de milice** | 2 | peu_commun | Force | +2 | — | Sergent de la milice (élite), palier 2 48 %<br>Milicien de Hautepierre, palier 2 12 % |
| **Épaulette du Colonel** | 2 | rare | Dommages | +3 | — | Le Colonel Ossature (mini-boss), palier 2 100 % |
| **Étain chantant** | 2 | rare | Dommages Tempête | +3 | minerai | Mineur (Étain, rare) |
| **Aile de Raphaël** | 3 | rare | Soins Sacré | +10 | — | Archange Raphaël (mini-boss), palier 3 10 % |
| **Argent lunaire** | 3 | rare | Dommages Givre | +6 | minerai | Mineur (Argent, rare) |
| **Bec d'ampa cristal** | 3 | rare | Dégâts dévastateurs | +3 | — | Grand ampa cristal (élite), palier 3 30 %<br>Ampa cristal, palier 3 10 % |
| **Bec d'ampa onyx** | 3 | rare | Dégâts spectraux | +3 | — | Grand ampa onyx (élite), palier 3 30 %<br>Ampa onyx, palier 3 10 % |
| **Bois de hêtre** | 3 | peu_commun | Force | +3 | bois | Bûcheron (Hêtre) |
| **Bourse vide** | 3 | commun | Initiative | +30 | — | Chef de bande (élite), palier 3 88 % ×2–4<br>Détrousseur des grands chemins, palier 3 55 % ×1–2 |
| **Braise de grouilleur** | 3 | commun | Initiative | +30 | — | Grouilleur de braise, palier 3 50 % ×1–2 |
| **Carapace fumante** | 3 | commun | Vitalité | +12 | — | Grouilleur de braise, palier 3 50 % ×1–2 |
| **Carte au trésor douteuse** | 3 | peu_commun | Vitalité | +12 | — | Chef de bande (élite), palier 3 48 %<br>Détrousseur des grands chemins, palier 3 12 % |
| **Cendre tiède** | 3 | commun | Force | +3 | — | Marraine Cendrée (élite), palier 4 88 % ×2–5<br>Cendrillon, palier 4 55 % ×1–3 |
| **Cortex féral** | 3 | legendaire | % Dégâts dévastateurs | +10 | — | Lion de Juda, palier 3 0 % |
| **Croc ardent** | 3 | rare | Dommages Flamme | +6 | — | Loup cendreux, palier 3 3 % |
| **Croc de lion féroce** | 3 | rare | Dommages Sacré | +9 | — | Lion de Juda, palier 3 5 % |
| **Croc de loup des cendres** | 3 | commun | Intelligence | +3 | — | Loup cendreux, palier 3 50 % ×1–2 |
| **Cœur d'ampa cristal** | 3 | legendaire | PA | +1 | — | Grand ampa cristal (élite), palier 3 1 %<br>Ampa cristal, palier 3 0 % |
| **Cœur d'ampa onyx** | 3 | legendaire | PM | +1 | — | Grand ampa onyx (élite), palier 3 1 %<br>Ampa onyx, palier 3 0 % |
| **Dent de troll** | 3 | commun | Intelligence | +3 | — | Troll gastronome (élite), palier 4 88 % ×2–4<br>Troll des ponts, palier 3 55 % ×1–2 |
| **Glande incandescente** | 3 | rare | Dommages Flamme | +6 | — | Grouilleur de braise, palier 3 3 % |
| **Hêtre centenaire** | 3 | rare | % Résistance Acier | +3 | bois | Bûcheron (Hêtre, rare) |
| **Message intercepté** | 3 | peu_commun | Agilité | +3 | — | Corbac chef espion (élite), palier 4 48 %<br>Corbac espion, palier 3 12 % |
| **Minerai d'argent** | 3 | peu_commun | Perception | +3 | minerai | Mineur (Argent) |
| **Nœud de braise** | 3 | rare | Dommages Flamme | +6 | — | Arbre calciné, palier 3 3 % |
| **Plume d'ampa cristal** | 3 | rare | % Dégâts dévastateurs | +3 | — | Grand ampa cristal (élite), palier 3 60 % ×2–4<br>Ampa cristal, palier 3 25 % ×1–2 |
| **Plume d'ampa onyx** | 3 | rare | % Dégâts spectraux | +3 | — | Grand ampa onyx (élite), palier 3 60 % ×2–4<br>Ampa onyx, palier 3 25 % ×1–2 |
| **Plume de corbac** | 3 | commun | Force | +3 | — | Corbac chef espion (élite), palier 4 88 % ×2–5<br>Corbac espion, palier 3 55 % ×1–3 |
| **Poil de crinière léonin** | 3 | commun | Dommages Sacré | +3 | — | Lion de Juda, palier 3 25 % |
| **Poil roussi** | 3 | commun | Force | +3 | — | Loup cendreux, palier 3 50 % ×1–2 |
| **Recette de troll** | 3 | peu_commun | Perception | +3 | — | Troll gastronome (élite), palier 4 48 %<br>Troll des ponts, palier 3 12 % |
| **Sacré cœur de Raphaël** | 3 | legendaire | Soins | +30 | — | Archange Raphaël (mini-boss), palier 3 0 % |
| **Sève brûlante** | 3 | commun | Agilité | +3 | — | Arbre calciné, palier 3 50 % ×1–2 |
| **Tunique déchirée de Raphaël** | 3 | commun | % Résistance Impie | +3 | — | Archange Raphaël (mini-boss), palier 3 55 % |
| **Éclat de cendre** | 3 | rare | Portée | +1 | — | Grondin, Bélier de la Brèche (mini-boss), palier 4 100 % ×1–2 |
| **Écorce calcinée** | 3 | commun | % Résistance Flamme | +1 | — | Arbre calciné, palier 3 50 % ×1–2 |
| **Bois de malorme** | 4 | rare | Intelligence | +12 | bois | Bûcheron (Malorme) |
| **Chanvre** | 4 | commun | Initiative | +40 | tissu | Agriculteur (Chanvre) |
| **Chanvre d'acier** | 4 | rare | Portée | +1 | tissu | Agriculteur (Chanvre, rare) |
| **Cuir d'olifant** | 4 | commun | Vitalité | +16 | cuir | Olifant-tour (élite), palier 5 88 % ×2–4<br>Olifant de guerre, palier 4 55 % ×1–2 |
| **Cœur de pierre** | 4 | peu_commun | Intelligence | +4 | — | Gargouille de la Grande Porte (élite), palier 4 48 %<br>Gargouille, palier 4 12 % |
| **Invitation au bal** | 4 | peu_commun | Agilité | +4 | — | Marraine Cendrée (élite), palier 4 48 %<br>Cendrillon, palier 4 12 % |
| **Ivoire d'olifant** | 4 | peu_commun | Initiative | +40 | — | Olifant-tour (élite), palier 5 48 %<br>Olifant de guerre, palier 4 12 % |
| **Malorme ensorcelée** | 4 | rare | % Résistance Flamme | +3 | bois | Bûcheron (Malorme, rare) |
| **Obsidienne** | 4 | rare | Force | +12 | minerai | Mineur (Obsidienne) |
| **Obsidienne sanglante** | 4 | rare | Dommages Acier | +6 | minerai | Mineur (Obsidienne, rare) |
| **Éclat de gargouille** | 4 | commun | Perception | +4 | — | Gargouille de la Grande Porte (élite), palier 4 88 % ×2–5<br>Gargouille, palier 4 55 % ×1–3 |
| **Fragment de cendre** | 5 | legendaire | PA | +1 | — | Le Souverain Cendré (mini-boss), palier 5 100 % |

Ressources par caractéristique : Force 24, Intelligence 22, Agilité 20, Vitalité 20, Perception 19, Dommages Flamme 9, Dommages Acier 7, Initiative 7, Dommages Tempête 6, % Résistance Acier 5, % Résistance Tempête 5, Dommages Givre 5, % Résistance Flamme 5, % Résistance Givre 4, Dommages Sacré 3, Prospection 3, Portée 3, Dommages 3, PM 3, PA 3, % Dégâts dévastateurs 2, % Critique 1, Soins Sacré 1, Dégâts dévastateurs 1, Dégâts spectraux 1, % Dégâts spectraux 1, Soins 1, % Résistance Impie 1.

### Plans

Un plan (objet de type « recette ») donne d'avance le type, les ressources et le nom ; l'aperçu
montre tout. Bonus calculés comme `Forge.preview` sans Précision (plage du jet), au palier de forge 5.

| Plan | Type | Palier | Ressources | Jets | Obtention |
|---|---|---|---|---|---|
| **Anneau de cuivre** | anneau | 1 | 1 Minerai de cuivre, 3 Chapeau de morille, 2 Croc de loup | Intelligence 3–4, Perception 2 | boutique |
| **Arc de frêne** | arc | 1 | 1 Minerai de cuivre, 1 Bois de frêne, 4 Dent de rat | Intelligence 1, Agilité 4–5 | boutique |
| **Bâton de novice** | baton | 1 | 1 Minerai de cuivre, 1 Bois de frêne, 4 Chapeau de morille | Intelligence 4–5, Agilité 1 | boutique |
| **Ceinture de corde** | ceinture | 1 | 1 Peau de loup, 5 Glande acide | Initiative 8–10, Vitalité 15–20 | boutique |
| **Sceptre de novice** | sceptre | 1 | 1 Minerai de cuivre, 1 Bois de frêne, 2 Chapeau de morille, 2 Carapace de grouilleur | Intelligence 2–3, Agilité 1, Force 2 | boutique |
| **Épée de fer** | epee | 1 | 1 Minerai de cuivre, 1 Bois de frêne, 4 Carapace de grouilleur | Intelligence 1, Agilité 1, Force 3–4 | boutique |
| **Amulette-croc** | amulette | 1 | 1 Minerai de cuivre, 3 Carapace de grouilleur, 2 Croc de loup | Intelligence 1, Force 2–3, Perception 2 | boutique |
| **Bottes de marche** | bottes | 1 | 3 Peau de loup, 3 Dent de rat | Initiative 23–30, Agilité 2–3 | « Aux armes, citoyens (surtout vous) » |
| **Bottes de mousse** | bottes | 1 | 1 Peau de loup, 3 Croc de loup, 2 Glande acide | Initiative 8–10, Perception 2–3, Vitalité 6–8 | « Observer sans intervenir » |
| **Bottes feutrées** | bottes | 1 | 1 Peau de loup, 3 Dent de rat, 2 Queue de rat | Initiative 8–10, Agilité 2–3, Prospection 2 | « Objectifs de productivité » |
| **Clé de la grange** | objet : Clé de la grange | 1 | 3 Paille ensorcelée, 3 Caillou de fronde, 2 Croc de loup | Agilité 5–6, Perception 4–5 | boutique |
| **Cape en peau de loup** | cape | 1 | 1 Poil scintillant, 2 Dent de rat, 2 Glande acide, 1 Peau de loup, 1 Lin | Force 1, Agilité 2, Vitalité 6–8, Initiative 8–10, Prospection 1 | boutique |
| **Ceinturon riveté** | ceinture | 1 | 1 Peau de loup, 3 Glande acide, 2 Carapace de grouilleur | Initiative 8–10, Vitalité 9–12, Force 2 | « Le verger de Mère Pomponne » |
| **Casque cabossé** | coiffe_metal | 1 | 1 Poil scintillant, 3 Fiche de paie gobeline, 2 Aile de vampipistrelle, 1 Minerai de fer | Force 3–4, Vitalité 9–12 | boutique, « Inspection surprise » |
| **Couronne de ramure** | coiffe | 1 | 1 Poil scintillant, 3 Queue de rat, 2 Bois de cerf enchanté, 1 Lin | Force 1, Prospection 3–4, Intelligence 2 | « Coupe rase » |
| **Dague du Mauvais Œil** | dague | 1 | 1 Minerai de fer, 1 Bois de chêne, 2 Écorce vivante, 2 Caillou de fronde | Force 2, Agilité 2, Perception 2 | boutique |
| **Masse cerclée** | masse | 1 | 1 Minerai de fer, 1 Bois de chêne, 2 Aile de vampipistrelle, 2 Fiche de paie gobeline | Force 3–4, Vitalité 6–8 | boutique |
| **Cape d'écorce** | cape | 1 | 1 Poil scintillant, 3 Fiche de paie gobeline, 2 Caillou de fronde, 1 Lin | Force 1, Vitalité 9–12, Perception 2, Prospection 1 | « Les arbres sont nerveux » |
| **Cape de vampipistrelle** | cape | 1 | 1 Poil scintillant, 2 Écorce vivante, 2 Caillou de fronde, 1 Peau de loup, 1 Lin | Force 1, Agilité 2, Perception 2, Initiative 8–10, Prospection 1 | « Heures supplémentaires (non payées) » |
| **Chevalière du Cogneur** | anneau | 1 | 1 Minerai de fer, 3 Spores grincheuses, 2 Aile de vampipistrelle | Force 2–3, Dommages 2–3 | « Les ordres du raid » |
| **Chapeau d'épouvantail** | coiffe | 2 | 1 Paille ensorcelée, 2 Citrouille grimaçante, 2 Sac de rapine, 1 Queue de rat, 1 Lin | Agilité 5–6, Vitalité 12–16, Prospection 2 | « La grève des épouvantails » |
| **Amulette-sifflet** | amulette | 2 | 1 Minerai d'étain, 2 Copeaux de bois, 2 Sifflet de contremaître, 1 Crochet d'araignée | Agilité 5–6, Initiative 30–40, Prospection 1 | « Le péage de Zibeline » |
| **Cape de soie grise** | cape | 2 | 1 Fil de brume, 2 Registre des heures, 2 Crochet d'araignée, 1 Sac de rapine, 1 Lin | Perception 2, Dommages 2, Prospection 2–3, Vitalité 6–8 | « Du fil de brume » |
| **Broche de la Lisière** | amulette | 2 | 1 Minerai d'étain, 2 Médaille en chocolat, 2 Sifflet de contremaître, 1 Crochet d'araignée | Agilité 5–6, Intelligence 3–4, Prospection 1 | « La Mère-Toile » |
| **Carte du syndicat** | amulette | 2 | 1 Minerai d'étain, 2 Sifflet de contremaître, 2 Registre des heures, 1 Crochet d'araignée | Agilité 5–6, Dommages 2, Prospection 1 | « Le Balourd des Abîmes » |
| **Écharpe du Héros de Brumerive** | cape | 2 | 1 Soie de la Mère-Toile, 2 Sac de rapine, 2 Gnôle de raid, 1 Médaille en chocolat, 1 Lin | PM 1, Vitalité 12–16, Force 3–4, Intelligence 2, Prospection 1 | « La palissade de Krasbouk » |
| **Amulette chantante** | amulette | 2 | 1 Minerai d'étain, 2 Médaille en chocolat, 2 Crochet d'araignée, 1 Carte au trésor douteuse | Agilité 2, Intelligence 3–4, Prospection 2, Vitalité 9–12 | « Notes d'observatrice » |
| **Bottes de grand chemin** | bottes | 2 | 1 Aile de vampipistrelle, 2 Sifflet de contremaître, 2 Carte au trésor douteuse, 1 Bourse vide | Force 1, Agilité 3–4, Vitalité 18–24, Initiative 23–30 | « Le tampon officiel » |
| **Cape de loup cendreux** | cape | 2 | 1 Soie de la Mère-Toile, 2 Sifflet de contremaître, 2 Carte au trésor douteuse, 1 Bourse vide, 1 Lin | PM 1, Agilité 3–4, Vitalité 18–24, Initiative 23–30, Prospection 1 | « Le convoi de Brokk » |
| **Ceinture de troll** | ceinture | 3 | 1 Aile de vampipistrelle, 3 Carte au trésor douteuse, 2 Cendre tiède | Force 5–7, Vitalité 27–36 | « Droit de passage » |
| **Heaume d'argent** | coiffe_metal | 3 | 3 Plume de corbac, 2 Carte au trésor douteuse, 1 Crochet d'araignée, 1 Minerai d'argent | Force 7–9, Vitalité 18–24, Prospection 1, Perception 2–3 | « Messages interceptés » |
| **Ceinture d'écorce calcinée** | ceinture | 3 | 1 Aile de vampipistrelle, 2 Carte au trésor douteuse, 2 Plume de corbac, 1 Dent de troll | Force 5–7, Vitalité 18–24, Intelligence 2–3 | « Les arbres qui brûlent » |
| **Brassard du délégué** | amulette | 3 | 1 Obsidienne, 2 Message intercepté, 2 Éclat de gargouille, 1 Crochet d'araignée | Force 9–12, Agilité 5–6, Perception 6–8, Prospection 1 | « Le registre des sacrifiés » |
| **Insigne de la Vieille Garde** | amulette | 3 | 1 Obsidienne, 2 Plume de corbac, 2 Carte au trésor douteuse, 1 Crochet d'araignée | Force 14–18, Vitalité 18–24, Prospection 1 | « La vieille garde » |
| **Feuille d'argent de l'ambassade** | anneau | 4 | 1 Obsidienne, 2 Cœur de pierre, 2 Invitation au bal, 1 Crochet d'araignée | Force 9–12, Intelligence 6–8, Agilité 6–8, Prospection 1 | « Le bal des Cendrillons » |
| **Cape en cuir d'olifant** | cape | 3 | 3 Plume de corbac, 2 Cuir d'olifant, 1 Crochet d'araignée, 1 Chanvre | Force 7–9, Vitalité 24–32, Prospection 1, Initiative 30–40 | « Le Conseil des Peuples Libres » |
| **Éclat de l'Aube** | anneau | 4 | 1 Obsidienne, 1 Cuir d'olifant, 1 Plume de corbac, 1 Cœur de pierre, 1 Éclat de gargouille, 1 Invitation au bal | Force 11–15, Vitalité 12–16, Intelligence 3–4, Perception 3–4, Agilité 3–4 | « La Brèche » |
