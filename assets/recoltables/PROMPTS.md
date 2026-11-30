# Récoltables : prompts PixelLab

Arbres (bûcheron), minerais (mineur), remous (pêcheur), céréales (agriculteur) et plantes (herboriste), pour passer du SVG
(`game/art/decor/`) au pixel art. Plantes (herboriste) ajoutées le 30/11/2026 : toutes les ressources récoltables du monde sont couvertes.

Chaque récoltable occupe **une case** (losange de 64 × 32), bloque le passage (sauf le remous, posé sur l'eau) et a
une **version épuisée**, affichée en attendant la repousse (`epuisees` dans `art.json`). Un arbre devient
transparent quand un personnage passe derrière, il n'y a donc rien à prévoir pour ça.

## Réglages communs

- Outil : **objet de carte / image fixe**, une seule vue, fond transparent, canevas indiqué pour chaque type
  (les mêmes que les SVG actuels, ancre = point posé au centre de la case).
- Même vue de 3/4 plongeante que les personnages et les sols, lumière d'en haut à gauche, contour sombre
  `#3a2618`, palette réduite, style fantasy granuleux.
- Pied de l'objet **à plat sur le losange de la case**, sans ombre portée longue (le jeu n'en ajoute pas) et sans
  herbe autour (le sol vient de la carte).
- Les ressources d'un même métier gardent **la même silhouette par famille** et se distinguent par la couleur et
  un détail : le joueur doit reconnaître le métier d'un coup d'œil, puis la ressource.

### Début commun des prompts

```
Pixel art RPG harvestable map object, transparent background, 3/4 top-down view, single object
standing on one isometric tile (64x32 diamond), base sitting flat at the bottom centre, no ground,
no grass around it, no cast shadow, light from the top left, dark brown-black outline (#3a2618),
limited palette, gritty fantasy style matching the characters.
```

## 1. Arbres (bûcheron)

Deux silhouettes, comme aujourd'hui : **haut** (canevas 72 × 120, ancre (36, 114)) et **large** (canevas
100 × 112, ancre (50, 106)). Le tronc reste étroit à la base (une case), le feuillage peut déborder.

**Frêne** (palier 1, haut)
```
72x120 canvas. A tall slender ash tree, straight light-brown trunk (#9a7650), airy oval crown of
small fresh green leaves (#86b84e, light #a8d26a, shadow #62923a), a few gaps showing branches.
```

**Chêne** (palier 1, large)
```
100x112 canvas. A broad sturdy oak, thick gnarled dark-brown trunk (#6a4526) with exposed roots,
wide dense rounded crown of deep green leaves (#3a6b30, light #548a3e, shadow #2a5024).
```

**If** (palier 2, haut)
```
72x120 canvas. A tall dark yew tree, reddish-brown flaky trunk (#6a3a2a), dense conical crown of
very dark green needles (#2a5a34, light #3e7a46, shadow #1a3e24), a few small red berries.
```

**Hêtre** (palier 3, large)
```
100x112 canvas. A wide elegant beech tree, smooth silver-grey trunk (#a8a8a0), broad crown of bright
spring-green leaves (#8ab84a, light #aad46a, shadow #6a9a3a), slightly layered foliage.
```

**Malorme** (palier 4, haut)
```
72x120 canvas. A strange twisted elm with a crooked pale grey trunk (#c8c8c0) bent in two odd
directions, as if it grew badly on purpose, crown of golden-yellow leaves (#e0b830, light #f8e070,
shadow #b88a20), rare and a little magical, slightly comical.
```

**Souche** (arbre coupé, canevas 40 × 24, ancre (20, 18))
```
40x24 canvas. A low cut tree stump with visible growth rings on top, short roots, a few wood chips
around it. Same light-brown bark as the trees.
```
(Facultatif : une souche par bois, à la couleur de son tronc.)

## 2. Minerais (mineur)

### Plein air ou grotte ?

Ta question est juste : un bloc de minerai seul au milieu de l'herbe, ça fait bizarre. Je te conseille de
**dessiner le minerai comme un morceau de paroi rocheuse** (un pan de falaise avec un filon) plutôt que comme un
caillou :

- **Tout de suite**, il se pose contre les rochers `R` et au pied des reliefs des cartes actuelles : on lit
  « je pioche dans la paroi ». Le Comptoir de Barbe-Fendue est déjà une mine à ciel ouvert, donc il y colle bien.
- **Plus tard**, la même image sert telle quelle dans de vraies cartes de mines (les Galeries de Crasse-Roc,
  les galeries des nains), avec un sol de grotte. Mais c'est un chantier de contenu à part (palette de grotte,
  sol, murs, entrées), à décider de ton côté.

Les prompts ci-dessous suivent ce choix. Canevas **64 × 64** (un peu plus grand que le SVG actuel de 50 × 40,
pour donner de la hauteur à la paroi), ancre (32, 56).

```
64x64 canvas. A chunk of rough grey rock wall (#7b746a, shadow #5a544c), like a small piece of cliff
face about 40 pixels tall, with an ore vein running through it.
```
Puis la ligne du minerai :

- **Cuivre** (palier 1) : `Copper vein: orange-brown metallic streaks (#d9803a) with a few green verdigris spots.`
- **Fer** (palier 1) : `Iron vein: dark rusty red-brown nodules with cold grey metallic glints (#c2ccd6).`
- **Étain** (palier 2) : `Tin vein: pale dull silver-white crystals (#e0e0d8) in thin flat layers.`
- **Argent** (palier 3) : `Silver vein: bright shining white-silver streaks (#f4f8ff) that sparkle, with tiny highlights.`
- **Obsidienne** (palier 4) : `Obsidian: glossy black-violet volcanic glass shards (#6a3a8a, black #1a1020) sticking out of the rock, sharp reflections.`

**Filon épuisé** (`minerai_vide`)
```
64x64 canvas. The same chunk of grey rock wall with empty pick marks and dark holes where the vein
was, a few rock fragments at the base, no ore left.
```

## 3. Remous (pêcheur)

Posé **sur une case d'eau** (canevas 60 × 30, ancre (30, 15)) : on ne dessine que les ronds dans l'eau et ce qui
dépasse du poisson, pas l'eau elle-même.

```
60x30 canvas, transparent background, 3/4 top-down view. Concentric white ripple rings (#e8f4ff),
brighter in the middle and fading outward, with part of a fish breaking the surface. No water
drawn, only the ripples and the fish.
```
Puis la ligne du poisson :

- **Goujon** (palier 1) : `A small slim fish tail flicking out, dull grey-beige scales (#a8a890), pale belly (#e8e0c8).`
- **Perche** (palier 1) : `A spiky dorsal fin with dark stripes on greenish scales (#8aa84a), orange-yellow belly (#e8c870).`
- **Truite** (palier 2) : `A trout leaping slightly, speckled olive back (#7a8a6a), pinkish belly (#e8b0a0).`
- **Brochet** (palier 3) : `A long pike snout and back, mottled dark green (#5a7a4a), pale belly (#d8d8a8), toothy grin.`
- **Anguille des galeries** (palier 4) : `A dark slate eel (#4a4a5a, belly #8a8a7a) curling out of the water in an S shape, faint pale glowing eyes.`

Animation facultative (4 images) : `The ripples slowly widen and fade, the fish dips and comes back, seamless loop.`

**Remous épuisé** (`remous_calme`)
```
60x30 canvas, transparent background. A single faint white ripple ring on water, no fish, very calm.
```

## 4. Céréales (agriculteur)

Un **carré de culture** sur la case (canevas 50 × 50, ancre (25, 42)) : une petite parcelle de terre labourée
couverte de tiges, qui tient sur le losange.

```
50x50 canvas. A small dense patch of crop planted on one isometric tile, a thin strip of ploughed
brown earth (#86704f) visible at its base, stalks about 25 pixels tall.
```
Puis la ligne de la céréale :

- **Blé** (palier 1) : `Golden wheat (#e8c860, stalks #c8a848), heavy upright ears with fine awns.`
- **Lin** (palier 1) : `Thin green flax stalks (#7a9a58) topped with small pale blue flowers (#8aa8e0).`
- **Avoine** (palier 2) : `Pale straw oats (#d8d0a0, stalks #a8a070), loose drooping grain clusters.`
- **Seigle** (palier 3) : `Tall brownish rye (#a88a58, stalks #8a7448), long thin bent ears with long awns.`
- **Chanvre** (palier 4) : `Tall leafy hemp plants, green serrated leaves (#6a9a3a, dark #4a7a2a), fibrous stems.`

**Champ moissonné** (`chaume`, même canevas)
```
50x50 canvas. The same small patch of ploughed earth covered with short cut yellow stubble, a few
loose straws, nothing taller than 6 pixels.
```

## 5. Plantes (herboriste)

Une **touffe sauvage** qui pousse seule dans l'herbe (canevas 44 × 40, ancre (22, 34)), plus basse et plus
irrégulière que les céréales, qui sont en carré cultivé : on distingue le champ (agriculteur) de la cueillette
(herboriste) au premier coup d'œil.

```
44x40 canvas. A single wild herb plant growing on its own, a loose bushy clump about 22 pixels tall,
a few leaves touching the ground, no soil patch, no pot.
```
Puis la ligne de la plante :

- **Ortie** (palier 1) : `Stinging nettle: upright stems with pointed serrated dark green leaves (#4a8a3a), tiny pale green-yellow flower tassels (#c8d890) hanging under the leaves, fine stinging hairs.`
- **Trèfle** (palier 1) : `Low clover patch: many round three-lobed leaves (#5aa84a) with a pale chevron mark, a few fluffy white flower balls (#f0f0f0).`
- **Menthe poivrée** (palier 2) : `Peppermint: square stems with fresh aromatic mint-green leaves (#3ac0a0), small spikes of lilac flowers (#c8a8e8).`
- **Sauge** (palier 3) : `Sage: soft velvety silver-grey-green oval leaves (#8aa898), tall spikes of violet flowers (#8a6ac8).`
- **Piment des forges** (palier 4) : `Forge pepper: a small dark green bush (#3a6a2a) bearing glossy bright red chili peppers (#e04020) with a faint glowing orange tip, a tiny wisp of heat shimmer above them, slightly comical.`

**Plante cueillie** (`plante_coupee`, même canevas)
```
44x40 canvas. The same wild herb cut down to a few short bare stems and one or two small leaves at
ground level, nothing taller than 8 pixels.
```

## Après le dépôt

Déposer les images dans `assets/recoltables/<ressource>/` (par exemple `assets/recoltables/chene/chene.png`),
puis demander de les brancher : il suffira de remplacer les entrées de `art.json` (`frene`, `minerai_cuivre`,
`noeud_ble`, `noeud_ortie`, `noeud_goujon`…) par les PNG, les SVG restant en secours. Si les minerais passent en paroi, il faudra
aussi revoir leur place sur les cartes (contre les rochers).
