# Images du jeu

Tout est en **SVG** (dessin vectoriel), rendu par le jeu au chargement : pas d'import dans
l'éditeur, et les images restent nettes. Les fichiers ont l'extension `.svgt` (« modèle SVG ») :
ce sont des SVG ordinaires où certaines couleurs sont écrites `{{nom}}`, remplacées au moment du
rendu (peau, cheveux, tunique, feuillage…). Un même dessin sert ainsi à toutes les races, Voies,
PNJ ou essences d'arbres.

## `art.json`

- `couleurs` : couleur par défaut de chaque `{{nom}}` (sans `#`).
- `images` : nom → `fichier`, `ancre` (le point posé au sol, ou le pivot d'une pièce, en pixels du
  SVG), `couleurs` (remplacements propres à l'image), `emprise` (cases couvertes par un bâtiment). Un `fichier` PNG
  est du pixel art agrandi sans lissage (`Sprites.texture`) ; avec `images` (nombre d'images côte à côte), `Art.draw`
  les fait défiler à `Art.FPS` images par seconde : Pierre de Passage (`decor/pierre_passage.png`, runes qui pulsent,
  7 images de 64 × 96 tirées de `assets/pierre_passage/` (zip `portalstone` décompressé) par `python3 docs/design/pierre_passage/produire.py`).
- `personnages` : assemblages articulés, une liste de pièces par vue (`face` : de 3/4 vers le bas de
  l'écran, `dos` : vers le haut), dans l'ordre de dessin. Chaque pièce a un `role` (`jambe_avant`,
  `jambe_arriere`, `torse`, `tete`, `bras_arme`, `bras_libre`), une `image`, la `position` de son
  pivot par rapport aux pieds, et une `teinte` facultative (pièces du côté éloigné, plus sombres).
  Un assemblage peut reprendre un autre (`base`) en changeant des images (`remplacer`) et sa taille
  (`echelle`).
- `armes`, `accessoires` : objets tenus en main ou portés (chapeau, tablier, barbe), avec leur point
  d'attache sur la pièce parente.
- `tenues` (par Voie), `races`, `pnj`, `monstres` : apparence de chacun (assemblage ou image,
  couleurs, arme, accessoires).
- `palettes` : couleurs par zone (`couleurs`), couleurs propres à une image dans cette zone
  (`images`), et images remplacées (`remplacer` : des champignons au lieu des fleurs à Crasse-Roc,
  des fougères au lieu des touffes à Sylvebrume). La carte choisit sa palette (`"palette"`).
- `ressources` (caractère du plan → image), `epuisees` (image après récolte : par nom d'image d'abord, comme la souche propre à chaque arbre, sinon par apparence), `decor` (variantes des
  arbres et rochers de décor).
- `icones_armes` : objet arme → icône de son attaque dans la barre de sorts. Les icônes de sorts
  sont les images `sort_<id du sort>` (`sorts/`, 44 × 44, fond de la couleur de l'élément : acier
  brun, flamme rouge, givre bleu, tempête vert, soin doré, utilitaire violet) ; `sort_inconnu` sert
  à défaut. Chaque objet a son icône `objet_<id de l'objet>` (`objets/`, 44 × 44, fond
  transparent), `objet_inconnu` à défaut. Les jauges du bandeau (cœur des PV, étoile des PA, case des PM, cadre de sort) et les
  icônes des menus sont dans `interface/`.

## Pixel art (`sprites/`)

Une race peut avoir une **planche** de pixel art (`"planche": "sprites/gobelin.png"` et son
`echelle` dans `races`) : sur la carte, debout et en course, le personnage est dessiné avec elle en
8 directions (`client/art/sprites.gd`) ; l'assemblage reste pour ce qui n'a pas encore d'images
(attaque, assis, portraits, écran de création). La planche a une ligne par direction (sud, sud-est,
est, nord-est, nord, nord-ouest, ouest, sud-ouest) et 5 cases de 96 × 96 (image fixe puis 4 images
de course), pieds en (48, 80). Elle est assemblée à partir des PNG fixes et des GIF de course par
`python3 tools/planche_sprites.py dossier/ art/sprites/<nom>.png` (fichiers bruts de l'auteur : `assets/` à la racine du dépôt ;
export PixelLab en dossiers `walking/` et `running/` d'images 92 × 92 : image fixe tirée de `Idle_rotations_8dir.gif`
(sinon 1re image de la marche), une image sur deux de la course). À l'essai pour l'instant : les races gobelin, humaine, elfe, orc, squelette, géant, arkhé et mycélien
(images de course de 84 à 136 px centrées dans la case ; idle de 96 px, comme la géante : cases de 144 px, pieds posés au bas réel de l’image, enfoncés de `Sprites.SINK` dans l’ombre ;
une direction ouest absente est faite en miroir de l'est ; un dossier `strike/` ajoute 6 colonnes d'attaque, jouées pour le corps à corps comme pour les sorts, `Sprites.has_strike`) ; `recoloration.sauf_sous` garde les pixels pris sous un « chapeau » (lamelles blanches de l'amanite)
(sprites fournis par l'auteur ; l'attaque `strike` de l'orc et du squelette n'est pas encore utilisée). Chaque race a aussi une planche
par Voie, `sprites/<race>_<voie>.png`, où le vêtement prend la couleur de tunique de la Voie : la
`recoloration` de la race choisit ses pixels (teinte en degrés, saturation et valeur de 0 à 1,
`force` du mélange) et `python3 tools/couleurs_sprites.py` regénère ces planches, à relancer après
tout changement de planche, de recoloration ou de tenue. Elle écrit aussi `sprites/<race>_pnj.png`, tunique brune
`7b5b3a` réservée aux PNJ (aucune Voie ne doit la prendre) : chaque PNJ de la section `pnj` est dessiné sur la carte
avec la planche de sa race (`Rig.npc_look` : champ `race`, sinon gobelin pour l'assemblage gobelin, elfe s'il a les
`oreilles_elfe`, humain pour l'assemblage humain ; l'archange garde son assemblage), et regarde le joueur.

Un monstre dessiné d'un bloc peut aussi avoir une `planche` dans `monstres` (à côté de son `image`,
gardée en secours) : sur la carte il est dessiné en 8 directions, à son `echelle` et sous sa
`teinte`, et l'ordre de jeu montre son image fixe de trois quarts. Fournis en images fixes seulement
(pas de GIF de course), `planche_sprites.py` recopie l'image fixe dans les cases de la course et le
monstre garde son petit saut en marchant. Pour l'instant : loup (`loup.png` : Loup des collines,
Loup alpha, Loup cendreux), rat (`rat.png` : Rat des galeries, Rat-roi) et morille (`morille.png` :
Morille grincheuse, Vieille morille rancunière). Les `couleurs` des variantes (pelage du Loup alpha,
ventre de braise du Loup cendreux) ne s'appliquent pas aux planches. L'élite d'une famille en pixel
art fait 1,2 fois l'`echelle` de sa famille (vérifié par `tests/data/test_art.gd`) ; en combat, la
barre de vie se place juste au-dessus du sprite (`Sprites.height`).

## Herbe et intérieurs en pixel art (`sol/`, `interieurs/`)

Produits le 29/11/2026 par `python3 docs/design/interieurs/produire.py` à partir des zip PixelLab de l'auteur
(décompressés le 30/11/2026 dans `assets/sols/tilesets/` et `assets/interieurs/<pièce>/`) :
- `sol/herbe_<palette>.png` : tuiles de 64 × 40 (losange de 64 × 32 centré), seulement celles proches de la teinte de
  leur planche (`SEUIL`, pas de damier), bord adouci pour Sylvebrume (`BORDS_ADOUCIS`) ; les plus foncées de Crasse-Roc
  sont gardées à part dans `sol/boue_crasse_roc.png` pour de futures zones boueuses (pas encore dessinées) ;
- `sol/chemin_<palette>.png` : chemins (case `:`) en terre battue, tuiles de sol craquelé des Forges au bord adouci,
  recolorées à la couleur `terre` de chaque palette (`CONTRASTE`) ; dessinées là où l'herbe est en pixel art, sur le
  `chemin_bord` SVG gardé pour le contour ; `MapView._draw_ground` tire une
  tuile par case (palette vide = `brumerive`), sur le fond uni gardé pour les demi-cases du bord et les palettes sans
  planche (Cendre). Les taches SVG ne sont plus semées sur ces cartes, les touffes, fleurs et cailloux restent.
- `interieurs/<maison>/` : la pièce sans meubles (`piece.png`) et les meubles détourés, décrits dans le fragment
  `manifestes/interieurs.json` (section `interieurs`, par id de carte : `image` et `coin` en pixels par rapport au
  centre de la case (0, 0), `meubles` par case « x,y »). Le plan de chaque maison est refait à la forme de la pièce
  (7 × 6 cases) : coffre et lit du jeu sur ceux de la pièce, autres meubles en murs `M`, enclume au fond, porte dans
  l'ouverture du muret de devant. `Art.png` charge ces images. À relancer après `forge/produire.py` ou
  `sous_zones/produire_sous_zone.py`, qui recopient l'ancien plan des maisons.

## Conventions de dessin

- 1 unité SVG = 1 pixel à l'écran (le jeu rend les SVG en 2× puis les réduit).
- Case : losange de 64 × 32. Personnage : dessiné sur environ 82 px, affiché à 80 % (`echelle`),
  soit environ 66 px ; tête d'environ 1/5,5 de la hauteur (proportions normales, pas de « chibi »).
- Contours `#3a2618`, d'environ 1 px ; lumière venant d'en haut à gauche (côté droit plus sombre).

## Outils

```sh
# Planche de toutes les images (sans affichage) :
godot --headless --path game -s res://tools/art_sheet.gd -- planche.png 1.5
# Seulement les icônes d'objets (ou « sort_ »…) :
godot --headless --path game -s res://tools/art_sheet.gd -- icones.png 1 objet_
# Capture d'écran du jeu (avec un serveur X virtuel) ; carte et combat facultatifs :
xvfb-run -s "-screen 0 1280x720x24" godot --path game --rendering-driver opengl3 \
  -s res://tools/screenshot.gd -- capture.png [carte ou scène] [images] [combat|inventaire|metiers|sorts|pierre|carte|repliee]
```

## Fragments du manifeste (`manifestes/`)

Pour éviter que tout le monde modifie le même fichier, chaque zone ou lot de contenu peut décrire
ses images dans son propre fichier `art/manifestes/<nom>.json`, avec les mêmes sections que
`art.json` (`images`, `monstres`, `pnj`, `palettes`, `ressources`, `icones_armes`…). Au chargement,
leurs entrées sont ajoutées à celles d'`art.json` ; un nom déjà défini ailleurs est une erreur
(signalée par les tests).
Exemple : `tour_celeste.json` (palette `celeste` de nuages, accessoires `ailes` et `aureole` des anges,
arc rouge de Cupidon, assemblages `cupidon` et `archange` à leur taille, décors `colonne_celeste`, `cierges`,
`escalier_celeste` et `autel_celeste`).

```json
{
  "images": {"sanglier": {"fichier": "monstre/sanglier.svgt", "ancre": [34, 44]}},
  "monstres": {"sanglier_des_landes": {"image": "sanglier", "echelle": 0.85}}
}
```

## Musique

`musique/` : musique de fond du jeu (MP3, importée par Godot, jouée en boucle par `Options.apply`).

## Arbres du bûcheron en pixel art (`recolte/`)

Frêne, chêne, if, hêtre et malorme, chacun avec sa souche (`souche_<bois>.png`, montrée après la coupe), 120 × 120 px,
tirés le 30/11/2026 des zip PixelLab de l'auteur (rangés dans `assets/recoltables/arbres/<bois>/`) par
`python3 docs/design/recoltables/arbres.py` : ancre au pied du tronc, entrées des arbres dans `art.json` et
`manifestes/metiers.json`, souches et `epuisees` par arbre dans le fragment `manifestes/arbres.json`. Les arbres de
décor (`A`) gardent leurs SVG.
