# Catalogue des objets, des monstres et des sorts

Généré par `game/tools/catalogue.py` à partir de `game/data/` : ne pas modifier à la main,
relancer `python3 game/tools/catalogue.py` après un changement de contenu.

Lecture : les plages (8–12) sont des jets aléatoires ; « t. » = tours. Les sorts gagnent en
puissance avec la caractéristique de leur élément (Acier : Force, Flamme : Intelligence,
Givre : Perception, Tempête : Agilité, Sacré : Force et Intelligence, Impie : Agilité et Perception).
Prix de boutique : selon la rareté (revente à 25 %).

## Sommaire

- [Armes](#armes)
- [Coiffes](#coiffes)
- [Capes](#capes)
- [Amulettes](#amulettes)
- [Anneaux](#anneaux)
- [Ceintures](#ceintures)
- [Bottes](#bottes)
- [Ressources](#ressources)
- [Plans de forge](#plans-de-forge)
- [Objets de quête](#objets-de-quête)
- [Panoplies](#panoplies)
- [Éléments des dégâts](#éléments-des-dégâts)
- [Monstres](#monstres)
- [Sorts des Voies](#sorts-des-voies)
- [Sorts de race](#sorts-de-race)
- [Sorts des monstres](#sorts-des-monstres)

**393 objets** (18 armes, 20 coiffes, 20 capes, 20 amulettes, 20 anneaux, 20 ceintures, 20 bottes, 202 ressources, 37 plans de forge, 9 objets de quête), **115 monstres** et **373 sorts**.

## Armes

| Nom | Niv. | Rareté | Bonus | Conditions | Attaque | Obtention | Description |
|---|---|---|---|---|---|---|---|
| **Arc** | 1 | Commun | — | — | 4 PA, portée 2–5, 1/tour : 5–8 Tempête | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Bâton** | 1 | Commun | — | — | 3 PA, portée 1–2, 1/tour : 4–7 Givre | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Dague** | 1 | Commun | — | — | 3 PA, portée 1, 2/tour : 5–8 Impie | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Masse** | 1 | Commun | — | — | 4 PA, portée 1, 1/tour : 7–11 Sacré | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Sceptre** | 1 | Commun | — | — | 4 PA, portée 2–5, 1/tour : 5–8 Flamme | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Épée** | 1 | Commun | — | — | 4 PA, portée 1, 1/tour : 7–11 Acier | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Arc du Coup de Vent** *(Panoplie du Coup de Vent)* | 15 | Peu commun | Agilité 6–9, Vitalité 8–12 | — | 4 PA, portée 2–6, 1/tour : 12–17 Tempête | boutique 120 brumes<br>butin : Loup cendreux 3 % | Taillée pour aller vite. Les boutons, eux, sont partis devant. |
| **Bâton du Yéti Frileux** *(Panoplie du Yéti Frileux)* | 15 | Peu commun | Perception 6–9, Vitalité 8–12 | — | 3 PA, portée 1–4, 2/tour : 10–14 Givre | boutique 120 brumes<br>butin : Grande Tisseuse 10 %, Tisseuse de brume 2 % | Le yéti la portait par-dessus sa fourrure, avec une écharpe. Il avait quand même froid. |
| **Dague du Chat Noir** *(Panoplie du Chat Noir)* | 15 | Peu commun | Agilité 3–5, Perception 3–5, Vitalité 8–12 | — | 3 PA, portée 1, 2/tour : 9–13 Impie | boutique 120 brumes<br>butin : Chef de bande 10 %, Détrousseur des grands chemins 2 % | Elle vous croise la route à chaque pas. Vos ennemis, eux, n'ont plus aucune chance. |
| **Marteau de l'Enclume Rancunière** *(Panoplie de l'Enclume Rancunière)* | 15 | Peu commun | Force 6–9, Vitalité 8–12 | — | 4 PA, portée 1, 1/tour : 14–20 Acier | boutique 120 brumes<br>butin : Défonceur de portes 10 %, Gobelin briseur 2 % | Forgée par un forgeron qui n'a jamais digéré qu'on lui demande un rabais. |
| **Masse du Bedeau Zélé** *(Panoplie du Bedeau Zélé)* | 15 | Peu commun | Force 3–5, Intelligence 3–5, Vitalité 8–12 | — | 4 PA, portée 1, 1/tour : 14–20 Sacré | boutique 120 brumes<br>butin : Abatteur en chef 10 %, Bûcheron de Brumerive 2 % | Il sonne les cloches à l'heure, mouche les cierges à l'heure et frappe les hérétiques à l'heure. |
| **Sceptre du Pyromane Récidiviste** *(Panoplie du Pyromane Récidiviste)* | 15 | Peu commun | Intelligence 6–9, Vitalité 8–12 | — | 4 PA, portée 2–6, 1/tour : 12–17 Flamme | boutique 120 brumes<br>butin : Contremaître en chef 10 %, Contremaître zélé 2 % | Il avait juré de ne plus rien brûler. Il a tenu trois semaines. Ses vêtements l'avaient prévenu. |
| **Arc de la Tornade Mal Lunée** *(Panoplie de la Tornade Mal Lunée)* | 30 | Rare | Agilité 12–17, Vitalité 15–22 | — | 4 PA, portée 2–7, 1/tour : 17–25 Tempête | boutique 350 brumes<br>butin : Olifant-tour 8 %, Olifant de guerre 2 % | Elle se lève du mauvais pied et emporte tout le monde avec elle. |
| **Bâton de l'Hiver Qui Vient** *(Panoplie de l'Hiver Qui Vient)* | 30 | Rare | Perception 12–17, Vitalité 15–22 | — | 3 PA, portée 1–4, 2/tour : 14–20 Givre | boutique 350 brumes<br>butin : Gargouille de la Grande Porte 8 %, Gargouille 2 % | On l'annonce depuis des années. Il est enfin arrivé, et il a apporté ses affaires. |
| **Dague du Porte-Malheur** *(Panoplie du Porte-Malheur)* | 30 | Rare | Agilité 7–9, Perception 7–9, Vitalité 15–22 | — | 3 PA, portée 1, 2/tour : 13–19 Impie | boutique 350 brumes<br>butin : Chef de bande 6 % | Tout ce qui peut mal tourner tourne mal. Pour les autres, surtout. |
| **Marteau du Seigneur des Enclumes** *(Panoplie du Seigneur des Enclumes)* | 30 | Rare | Force 12–17, Vitalité 15–22 | — | 4 PA, portée 1, 1/tour : 21–30 Acier | boutique 350 brumes<br>butin : Grondin, Bélier de la Brèche 6 % | Une enclume pour les gouverner toutes. Et dans le métal, les marteler. |
| **Masse de l'Inquisiteur Bienveillant** *(Panoplie de l'Inquisiteur Bienveillant)* | 30 | Rare | Force 7–9, Intelligence 7–9, Vitalité 15–22 | — | 4 PA, portée 1, 1/tour : 21–30 Sacré | boutique 350 brumes<br>butin : Le Souverain Cendré 6 % | Il pose ses questions gentiment. Puis il insiste. Toujours avec bienveillance. |
| **Sceptre du Dragon Retraité** *(Panoplie du Dragon Retraité)* | 30 | Rare | Intelligence 12–17, Vitalité 15–22 | — | 4 PA, portée 2–6, 1/tour : 17–25 Flamme | boutique 350 brumes<br>butin : Marraine Cendrée 8 %, Cendrillon 2 % | La garde-robe d'un dragon parti à la retraite. Il touche une pension en or et ne crache plus que sur la météo. |

## Coiffes

| Nom | Niv. | Rareté | Bonus | Conditions | Obtention | Description |
|---|---|---|---|---|---|---|
| **Coiffe** | 1 | Commun | — | — | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Coiffe de l'Enfant de Chœur** *(Panoplie de l'Enfant de Chœur)* | 3 | Commun | Force 2–4, Intelligence 2–4, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Pillard émérite 13 %, Gobelin pillard 3 % | Immaculé, béni, repassé. On se demande comment il reste aussi propre en combat. |
| **Coiffe du Bonhomme de Neige** *(Panoplie du Bonhomme de Neige)* | 3 | Commun | Perception 5–8, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Grande Tisseuse 13 %, Tisseuse de brume 3 % | Frais toute l'année. Ne pas porter près d'un feu de camp, ni d'un pyromane, même repenti. |
| **Coiffe du Courant d'Air** *(Panoplie du Courant d'Air)* | 3 | Commun | Agilité 5–8, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Grand cerf de la Lisière 8 %, Cerf enchanté 3 % | On ne le voit pas arriver. On le sent passer, surtout dans le dos. |
| **Coiffe du Forgeron Hargneux** *(Panoplie du Forgeron Hargneux)* | 3 | Commun | Force 5–8, Vitalité 5–10 | — | boutique 40 brumes | Coulé dans la même fonte que l'enclume du forgeron. Et dans la même humeur. |
| **Coiffe du Fouineur** *(Panoplie du Fouineur)* | 3 | Commun | Prospection 10–20, Perception 2–4 | — | boutique 40 brumes<br>butin : Rat-roi 6 %, Rat des galeries 2 % | Il trouve toujours quelque chose. Parfois même ce qu'il cherchait. |
| **Coiffe du Mauvais Œil** *(Panoplie du Mauvais Œil)* | 3 | Commun | Agilité 2–4, Perception 2–4, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Vieille Morille rancunière 12 %, Morille grincheuse 2 % | Porte malheur à tout le monde, sauf à son propriétaire. Pour l'instant. |
| **Coiffe du Pyromane Repenti** *(Panoplie du Pyromane Repenti)* | 3 | Commun | Intelligence 5–8, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Grand Épouvantail 13 %, Épouvantail démotivé 3 % | Il a juré de ne plus rien brûler. Ses vêtements, eux, n'ont rien juré. |
| **Coiffe de l'Enclume Rancunière** *(Panoplie de l'Enclume Rancunière)* | 15 | Peu commun | Force 9–13, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Défonceur de portes 13 %, Gobelin briseur 3 % | Forgée par un forgeron qui n'a jamais digéré qu'on lui demande un rabais. |
| **Coiffe du Bedeau Zélé** *(Panoplie du Bedeau Zélé)* | 15 | Peu commun | Force 5–7, Intelligence 5–7, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Abatteur en chef 13 %, Bûcheron de Brumerive 3 % | Il sonne les cloches à l'heure, mouche les cierges à l'heure et frappe les hérétiques à l'heure. |
| **Coiffe du Chat Noir** *(Panoplie du Chat Noir)* | 15 | Peu commun | Agilité 5–7, Perception 5–7, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Chef de bande 13 %, Détrousseur des grands chemins 3 % | Elle vous croise la route à chaque pas. Vos ennemis, eux, n'ont plus aucune chance. |
| **Coiffe du Coup de Vent** *(Panoplie du Coup de Vent)* | 15 | Peu commun | Agilité 9–13, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Loup cendreux 4 % | Taillée pour aller vite. Les boutons, eux, sont partis devant. |
| **Coiffe du Pyromane Récidiviste** *(Panoplie du Pyromane Récidiviste)* | 15 | Peu commun | Intelligence 9–13, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Contremaître en chef 13 %, Contremaître zélé 3 % | Il avait juré de ne plus rien brûler. Il a tenu trois semaines. Ses vêtements l'avaient prévenu. |
| **Coiffe du Yéti Frileux** *(Panoplie du Yéti Frileux)* | 15 | Peu commun | Perception 9–13, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Grande Tisseuse 13 %, Tisseuse de brume 3 % | Le yéti la portait par-dessus sa fourrure, avec une écharpe. Il avait quand même froid. |
| **Coiffe de l'Hiver Qui Vient** *(Panoplie de l'Hiver Qui Vient)* | 30 | Rare | Perception 16–22, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Gargouille de la Grande Porte 10 %, Gargouille 2 % | On l'annonce depuis des années. Il est enfin arrivé, et il a apporté ses affaires. |
| **Coiffe de l'Inquisiteur Bienveillant** *(Panoplie de l'Inquisiteur Bienveillant)* | 30 | Rare | Force 9–12, Intelligence 9–12, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Le Souverain Cendré 8 % | Il pose ses questions gentiment. Puis il insiste. Toujours avec bienveillance. |
| **Coiffe de la Tornade Mal Lunée** *(Panoplie de la Tornade Mal Lunée)* | 30 | Rare | Agilité 16–22, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Olifant-tour 10 %, Olifant de guerre 2 % | Elle se lève du mauvais pied et emporte tout le monde avec elle. |
| **Coiffe du Dragon Retraité** *(Panoplie du Dragon Retraité)* | 30 | Rare | Intelligence 16–22, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Marraine Cendrée 10 %, Cendrillon 2 % | La garde-robe d'un dragon parti à la retraite. Il touche une pension en or et ne crache plus que sur la météo. |
| **Coiffe du Porte-Malheur** *(Panoplie du Porte-Malheur)* | 30 | Rare | Agilité 9–12, Perception 9–12, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Chef de bande 8 % | Tout ce qui peut mal tourner tourne mal. Pour les autres, surtout. |
| **Coiffe du Seigneur des Enclumes** *(Panoplie du Seigneur des Enclumes)* | 30 | Rare | Force 16–22, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Grondin, Bélier de la Brèche 8 % | Une enclume pour les gouverner toutes. Et dans le métal, les marteler. |

## Capes

| Nom | Niv. | Rareté | Bonus | Conditions | Obtention | Description |
|---|---|---|---|---|---|---|
| **Cape** | 1 | Commun | — | — | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Cape de l'Enfant de Chœur** *(Panoplie de l'Enfant de Chœur)* | 3 | Commun | Force 2–4, Intelligence 2–4, Prospection 2–4 | — | boutique 40 brumes<br>butin : Pillard émérite 13 %, Gobelin pillard 3 % | Immaculé, béni, repassé. On se demande comment il reste aussi propre en combat. |
| **Cape du Bonhomme de Neige** *(Panoplie du Bonhomme de Neige)* | 3 | Commun | Perception 4–7, Prospection 2–4 | — | boutique 40 brumes<br>butin : Grande Tisseuse 13 %, Tisseuse de brume 3 % | Frais toute l'année. Ne pas porter près d'un feu de camp, ni d'un pyromane, même repenti. |
| **Cape du Courant d'Air** *(Panoplie du Courant d'Air)* | 3 | Commun | Agilité 4–7, Prospection 2–4 | — | boutique 40 brumes<br>butin : Grand cerf de la Lisière 8 %, Cerf enchanté 3 % | On ne le voit pas arriver. On le sent passer, surtout dans le dos. |
| **Cape du Forgeron Hargneux** *(Panoplie du Forgeron Hargneux)* | 3 | Commun | Force 4–7, Prospection 2–4 | — | boutique 40 brumes<br>butin : Sergent de la milice 13 %, Milicien de Hautepierre 3 % | Coulé dans la même fonte que l'enclume du forgeron. Et dans la même humeur. |
| **Cape du Fouineur** *(Panoplie du Fouineur)* | 3 | Commun | Prospection 12–24 | — | boutique 40 brumes<br>butin : Rat-roi 6 %, Rat des galeries 2 % | Il trouve toujours quelque chose. Parfois même ce qu'il cherchait. |
| **Cape du Mauvais Œil** *(Panoplie du Mauvais Œil)* | 3 | Commun | Agilité 2–4, Perception 2–4, Prospection 2–4 | — | boutique 40 brumes<br>butin : Vieille Morille rancunière 12 %, Morille grincheuse 2 % | Porte malheur à tout le monde, sauf à son propriétaire. Pour l'instant. |
| **Cape du Pyromane Repenti** *(Panoplie du Pyromane Repenti)* | 3 | Commun | Intelligence 4–7, Prospection 2–4 | — | boutique 40 brumes<br>butin : Grand Épouvantail 13 %, Épouvantail démotivé 3 % | Il a juré de ne plus rien brûler. Ses vêtements, eux, n'ont rien juré. |
| **Cape de l'Enclume Rancunière** *(Panoplie de l'Enclume Rancunière)* | 15 | Peu commun | Force 8–12, Prospection 4–6 | — | boutique 120 brumes<br>butin : Défonceur de portes 13 %, Gobelin briseur 3 % | Forgée par un forgeron qui n'a jamais digéré qu'on lui demande un rabais. |
| **Cape du Bedeau Zélé** *(Panoplie du Bedeau Zélé)* | 15 | Peu commun | Force 4–7, Intelligence 4–7, Prospection 4–6 | — | boutique 120 brumes<br>butin : Abatteur en chef 13 %, Bûcheron de Brumerive 3 % | Il sonne les cloches à l'heure, mouche les cierges à l'heure et frappe les hérétiques à l'heure. |
| **Cape du Chat Noir** *(Panoplie du Chat Noir)* | 15 | Peu commun | Agilité 4–7, Perception 4–7, Prospection 4–6 | — | boutique 120 brumes<br>butin : Chef de bande 13 %, Détrousseur des grands chemins 3 % | Elle vous croise la route à chaque pas. Vos ennemis, eux, n'ont plus aucune chance. |
| **Cape du Coup de Vent** *(Panoplie du Coup de Vent)* | 15 | Peu commun | Agilité 8–12, Prospection 4–6 | — | boutique 120 brumes<br>butin : Loup cendreux 4 % | Taillée pour aller vite. Les boutons, eux, sont partis devant. |
| **Cape du Pyromane Récidiviste** *(Panoplie du Pyromane Récidiviste)* | 15 | Peu commun | Intelligence 8–12, Prospection 4–6 | — | boutique 120 brumes<br>butin : Contremaître en chef 13 %, Contremaître zélé 3 % | Il avait juré de ne plus rien brûler. Il a tenu trois semaines. Ses vêtements l'avaient prévenu. |
| **Cape du Yéti Frileux** *(Panoplie du Yéti Frileux)* | 15 | Peu commun | Perception 8–12, Prospection 4–6 | — | boutique 120 brumes<br>butin : Grande Tisseuse 13 %, Tisseuse de brume 3 % | Le yéti la portait par-dessus sa fourrure, avec une écharpe. Il avait quand même froid. |
| **Cape de l'Hiver Qui Vient** *(Panoplie de l'Hiver Qui Vient)* | 30 | Rare | Perception 14–20, Prospection 7–10 | — | boutique 350 brumes<br>butin : Gargouille de la Grande Porte 10 %, Gargouille 2 % | On l'annonce depuis des années. Il est enfin arrivé, et il a apporté ses affaires. |
| **Cape de l'Inquisiteur Bienveillant** *(Panoplie de l'Inquisiteur Bienveillant)* | 30 | Rare | Force 8–11, Intelligence 8–11, Prospection 7–10 | — | boutique 350 brumes<br>butin : Le Souverain Cendré 8 % | Il pose ses questions gentiment. Puis il insiste. Toujours avec bienveillance. |
| **Cape de la Tornade Mal Lunée** *(Panoplie de la Tornade Mal Lunée)* | 30 | Rare | Agilité 14–20, Prospection 7–10 | — | boutique 350 brumes<br>butin : Olifant-tour 10 %, Olifant de guerre 2 % | Elle se lève du mauvais pied et emporte tout le monde avec elle. |
| **Cape du Dragon Retraité** *(Panoplie du Dragon Retraité)* | 30 | Rare | Intelligence 14–20, Prospection 7–10 | — | boutique 350 brumes<br>butin : Marraine Cendrée 10 %, Cendrillon 2 % | La garde-robe d'un dragon parti à la retraite. Il touche une pension en or et ne crache plus que sur la météo. |
| **Cape du Porte-Malheur** *(Panoplie du Porte-Malheur)* | 30 | Rare | Agilité 8–11, Perception 8–11, Prospection 7–10 | — | boutique 350 brumes<br>butin : Chef de bande 8 % | Tout ce qui peut mal tourner tourne mal. Pour les autres, surtout. |
| **Cape du Seigneur des Enclumes** *(Panoplie du Seigneur des Enclumes)* | 30 | Rare | Force 14–20, Prospection 7–10 | — | boutique 350 brumes<br>butin : Grondin, Bélier de la Brèche 8 % | Une enclume pour les gouverner toutes. Et dans le métal, les marteler. |

## Amulettes

| Nom | Niv. | Rareté | Bonus | Conditions | Obtention | Description |
|---|---|---|---|---|---|---|
| **Amulette** | 1 | Commun | — | — | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Amulette de l'Enfant de Chœur** *(Panoplie de l'Enfant de Chœur)* | 3 | Commun | Force 3–5, Intelligence 3–5 | — | boutique 40 brumes<br>butin : Pillard émérite 13 %, Gobelin pillard 3 % | Immaculé, béni, repassé. On se demande comment il reste aussi propre en combat. |
| **Amulette du Bonhomme de Neige** *(Panoplie du Bonhomme de Neige)* | 3 | Commun | Perception 6–10 | — | boutique 40 brumes<br>butin : Grande Tisseuse 13 %, Tisseuse de brume 3 % | Frais toute l'année. Ne pas porter près d'un feu de camp, ni d'un pyromane, même repenti. |
| **Amulette du Courant d'Air** *(Panoplie du Courant d'Air)* | 3 | Commun | Agilité 6–10 | — | boutique 40 brumes<br>butin : Grand cerf de la Lisière 8 %, Cerf enchanté 3 % | On ne le voit pas arriver. On le sent passer, surtout dans le dos. |
| **Amulette du Forgeron Hargneux** *(Panoplie du Forgeron Hargneux)* | 3 | Commun | Force 6–10 | — | boutique 40 brumes | Coulé dans la même fonte que l'enclume du forgeron. Et dans la même humeur. |
| **Amulette du Fouineur** *(Panoplie du Fouineur)* | 3 | Commun | Prospection 15–25 | — | boutique 40 brumes<br>butin : Rat-roi 6 %, Rat des galeries 2 % | Il trouve toujours quelque chose. Parfois même ce qu'il cherchait. |
| **Amulette du Mauvais Œil** *(Panoplie du Mauvais Œil)* | 3 | Commun | Agilité 3–5, Perception 3–5 | — | boutique 40 brumes<br>butin : Vieille Morille rancunière 12 %, Morille grincheuse 2 % | Porte malheur à tout le monde, sauf à son propriétaire. Pour l'instant. |
| **Amulette du Pyromane Repenti** *(Panoplie du Pyromane Repenti)* | 3 | Commun | Intelligence 6–10 | — | boutique 40 brumes<br>butin : Grand Épouvantail 13 %, Épouvantail démotivé 3 % | Il a juré de ne plus rien brûler. Ses vêtements, eux, n'ont rien juré. |
| **Amulette de l'Enclume Rancunière** *(Panoplie de l'Enclume Rancunière)* | 15 | Peu commun | Force 6–9, PA 1 | — | boutique 120 brumes<br>butin : Défonceur de portes 13 %, Gobelin briseur 3 % | Forgée par un forgeron qui n'a jamais digéré qu'on lui demande un rabais. |
| **Amulette du Bedeau Zélé** *(Panoplie du Bedeau Zélé)* | 15 | Peu commun | Force 3–5, Intelligence 3–5, PA 1 | — | boutique 120 brumes<br>butin : Abatteur en chef 13 %, Bûcheron de Brumerive 3 % | Il sonne les cloches à l'heure, mouche les cierges à l'heure et frappe les hérétiques à l'heure. |
| **Amulette du Chat Noir** *(Panoplie du Chat Noir)* | 15 | Peu commun | Agilité 3–5, Perception 3–5, PA 1 | — | boutique 120 brumes<br>butin : Chef de bande 13 %, Détrousseur des grands chemins 3 % | Elle vous croise la route à chaque pas. Vos ennemis, eux, n'ont plus aucune chance. |
| **Amulette du Coup de Vent** *(Panoplie du Coup de Vent)* | 15 | Peu commun | Agilité 6–9, PA 1 | — | boutique 120 brumes<br>butin : Loup cendreux 4 % | Taillée pour aller vite. Les boutons, eux, sont partis devant. |
| **Amulette du Pyromane Récidiviste** *(Panoplie du Pyromane Récidiviste)* | 15 | Peu commun | Intelligence 6–9, PA 1 | — | boutique 120 brumes<br>butin : Contremaître en chef 13 %, Contremaître zélé 3 % | Il avait juré de ne plus rien brûler. Il a tenu trois semaines. Ses vêtements l'avaient prévenu. |
| **Amulette du Yéti Frileux** *(Panoplie du Yéti Frileux)* | 15 | Peu commun | Perception 6–9, PA 1 | — | boutique 120 brumes<br>butin : Grande Tisseuse 13 %, Tisseuse de brume 3 % | Le yéti la portait par-dessus sa fourrure, avec une écharpe. Il avait quand même froid. |
| **Amulette de l'Hiver Qui Vient** *(Panoplie de l'Hiver Qui Vient)* | 30 | Rare | Perception 10–14, PA 1 | — | boutique 350 brumes<br>butin : Gargouille de la Grande Porte 10 %, Gargouille 2 % | On l'annonce depuis des années. Il est enfin arrivé, et il a apporté ses affaires. |
| **Amulette de l'Inquisiteur Bienveillant** *(Panoplie de l'Inquisiteur Bienveillant)* | 30 | Rare | Force 6–8, Intelligence 6–8, PA 1 | — | boutique 350 brumes<br>butin : Le Souverain Cendré 8 % | Il pose ses questions gentiment. Puis il insiste. Toujours avec bienveillance. |
| **Amulette de la Tornade Mal Lunée** *(Panoplie de la Tornade Mal Lunée)* | 30 | Rare | Agilité 10–14, PA 1 | — | boutique 350 brumes<br>butin : Olifant-tour 10 %, Olifant de guerre 2 % | Elle se lève du mauvais pied et emporte tout le monde avec elle. |
| **Amulette du Dragon Retraité** *(Panoplie du Dragon Retraité)* | 30 | Rare | Intelligence 10–14, PA 1 | — | boutique 350 brumes<br>butin : Marraine Cendrée 10 %, Cendrillon 2 % | La garde-robe d'un dragon parti à la retraite. Il touche une pension en or et ne crache plus que sur la météo. |
| **Amulette du Porte-Malheur** *(Panoplie du Porte-Malheur)* | 30 | Rare | Agilité 6–8, Perception 6–8, PA 1 | — | boutique 350 brumes<br>butin : Chef de bande 8 % | Tout ce qui peut mal tourner tourne mal. Pour les autres, surtout. |
| **Amulette du Seigneur des Enclumes** *(Panoplie du Seigneur des Enclumes)* | 30 | Rare | Force 10–14, PA 1 | — | boutique 350 brumes<br>butin : Grondin, Bélier de la Brèche 8 % | Une enclume pour les gouverner toutes. Et dans le métal, les marteler. |

## Anneaux

| Nom | Niv. | Rareté | Bonus | Conditions | Obtention | Description |
|---|---|---|---|---|---|---|
| **Anneau** | 1 | Commun | — | — | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Anneau de l'Enfant de Chœur** *(Panoplie de l'Enfant de Chœur)* | 3 | Commun | Force 1–3, Intelligence 1–3, Vitalité 3–6 | — | boutique 40 brumes<br>butin : Abatteur en chef 13 %, Bûcheron de Brumerive 3 % | Immaculé, béni, repassé. On se demande comment il reste aussi propre en combat. |
| **Anneau du Bonhomme de Neige** *(Panoplie du Bonhomme de Neige)* | 3 | Commun | Perception 3–6, Vitalité 3–6 | — | boutique 40 brumes<br>butin : Vampipistrelle comtesse 13 %, Vampipistrelle 3 % | Frais toute l'année. Ne pas porter près d'un feu de camp, ni d'un pyromane, même repenti. |
| **Anneau du Courant d'Air** *(Panoplie du Courant d'Air)* | 3 | Commun | Agilité 3–6, Vitalité 3–6 | — | boutique 40 brumes<br>butin : Frondeur vétéran 6 %, Gobelin frondeur 2 % | On ne le voit pas arriver. On le sent passer, surtout dans le dos. |
| **Anneau du Forgeron Hargneux** *(Panoplie du Forgeron Hargneux)* | 3 | Commun | Force 3–6, Vitalité 3–6 | — | boutique 40 brumes | Coulé dans la même fonte que l'enclume du forgeron. Et dans la même humeur. |
| **Anneau du Mauvais Œil** *(Panoplie du Mauvais Œil)* | 3 | Commun | Agilité 1–3, Perception 1–3, Vitalité 3–6 | — | boutique 40 brumes<br>butin : Loup alpha 6 %, Loup des collines 2 % | Porte malheur à tout le monde, sauf à son propriétaire. Pour l'instant. |
| **Anneau du Pressé** *(Panoplie du Pressé)* | 3 | Commun | Initiative 10–20, Dommages 1 | — | boutique 40 brumes<br>butin : Grouilleur ancestral 6 %, Grouilleur 2 % | Toujours le premier, jamais à l'heure. |
| **Anneau du Pyromane Repenti** *(Panoplie du Pyromane Repenti)* | 3 | Commun | Intelligence 3–6, Vitalité 3–6 | — | boutique 40 brumes<br>butin : Contremaître en chef 13 %, Contremaître zélé 3 % | Il a juré de ne plus rien brûler. Ses vêtements, eux, n'ont rien juré. |
| **Anneau de l'Enclume Rancunière** *(Panoplie de l'Enclume Rancunière)* | 15 | Peu commun | Force 7–10, Vitalité 8–12 | — | boutique 120 brumes<br>butin : Troll gastronome 13 %, Troll des ponts 3 % | Forgée par un forgeron qui n'a jamais digéré qu'on lui demande un rabais. |
| **Anneau du Bedeau Zélé** *(Panoplie du Bedeau Zélé)* | 15 | Peu commun | Force 4–6, Intelligence 4–6, Vitalité 8–12 | — | boutique 120 brumes<br>butin : Pillard émérite 13 %, Gobelin pillard 3 % | Il sonne les cloches à l'heure, mouche les cierges à l'heure et frappe les hérétiques à l'heure. |
| **Anneau du Chat Noir** *(Panoplie du Chat Noir)* | 15 | Peu commun | Agilité 4–6, Perception 4–6, Vitalité 8–12 | — | boutique 120 brumes<br>butin : Grand Épouvantail 13 %, Épouvantail démotivé 3 % | Elle vous croise la route à chaque pas. Vos ennemis, eux, n'ont plus aucune chance. |
| **Anneau du Coup de Vent** *(Panoplie du Coup de Vent)* | 15 | Peu commun | Agilité 7–10, Vitalité 8–12 | — | boutique 120 brumes<br>butin : Corbac chef espion 13 %, Corbac espion 3 % | Taillée pour aller vite. Les boutons, eux, sont partis devant. |
| **Anneau du Pyromane Récidiviste** *(Panoplie du Pyromane Récidiviste)* | 15 | Peu commun | Intelligence 7–10, Vitalité 8–12 | — | boutique 120 brumes<br>butin : Grouilleur de braise 4 % | Il avait juré de ne plus rien brûler. Il a tenu trois semaines. Ses vêtements l'avaient prévenu. |
| **Anneau du Yéti Frileux** *(Panoplie du Yéti Frileux)* | 15 | Peu commun | Perception 7–10, Vitalité 8–12 | — | boutique 120 brumes<br>butin : Arbre calciné 4 % | Le yéti la portait par-dessus sa fourrure, avec une écharpe. Il avait quand même froid. |
| **Anneau de l'Hiver Qui Vient** *(Panoplie de l'Hiver Qui Vient)* | 30 | Rare | Perception 12–17, Vitalité 15–22 | — | boutique 350 brumes<br>butin : Troll gastronome 8 % | On l'annonce depuis des années. Il est enfin arrivé, et il a apporté ses affaires. |
| **Anneau de l'Inquisiteur Bienveillant** *(Panoplie de l'Inquisiteur Bienveillant)* | 30 | Rare | Force 7–9, Intelligence 7–9, Vitalité 15–22 | — | boutique 350 brumes<br>butin : Grondin, Bélier de la Brèche 8 % | Il pose ses questions gentiment. Puis il insiste. Toujours avec bienveillance. |
| **Anneau de la Tornade Mal Lunée** *(Panoplie de la Tornade Mal Lunée)* | 30 | Rare | Agilité 12–17, Vitalité 15–22 | — | boutique 350 brumes<br>butin : Corbac chef espion 8 % | Elle se lève du mauvais pied et emporte tout le monde avec elle. |
| **Anneau du Dragon Retraité** *(Panoplie du Dragon Retraité)* | 30 | Rare | Intelligence 12–17, Vitalité 15–22 | — | boutique 350 brumes<br>butin : Le Souverain Cendré 8 % | La garde-robe d'un dragon parti à la retraite. Il touche une pension en or et ne crache plus que sur la météo. |
| **Anneau du Porte-Malheur** *(Panoplie du Porte-Malheur)* | 30 | Rare | Agilité 7–9, Perception 7–9, Vitalité 15–22 | — | boutique 350 brumes<br>butin : Gargouille de la Grande Porte 10 %, Gargouille 2 % | Tout ce qui peut mal tourner tourne mal. Pour les autres, surtout. |
| **Anneau du Seigneur des Enclumes** *(Panoplie du Seigneur des Enclumes)* | 30 | Rare | Force 12–17, Vitalité 15–22 | — | boutique 350 brumes<br>butin : Olifant-tour 10 %, Olifant de guerre 2 % | Une enclume pour les gouverner toutes. Et dans le métal, les marteler. |

## Ceintures

| Nom | Niv. | Rareté | Bonus | Conditions | Obtention | Description |
|---|---|---|---|---|---|---|
| **Ceinture** | 1 | Commun | — | — | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Ceinture de l'Enfant de Chœur** *(Panoplie de l'Enfant de Chœur)* | 3 | Commun | Force 2–4, Intelligence 2–4, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Abatteur en chef 13 %, Bûcheron de Brumerive 3 % | Immaculé, béni, repassé. On se demande comment il reste aussi propre en combat. |
| **Ceinture du Bonhomme de Neige** *(Panoplie du Bonhomme de Neige)* | 3 | Commun | Perception 4–7, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Vampipistrelle comtesse 13 %, Vampipistrelle 3 % | Frais toute l'année. Ne pas porter près d'un feu de camp, ni d'un pyromane, même repenti. |
| **Ceinture du Courant d'Air** *(Panoplie du Courant d'Air)* | 3 | Commun | Agilité 4–7, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Frondeur vétéran 6 %, Gobelin frondeur 2 % | On ne le voit pas arriver. On le sent passer, surtout dans le dos. |
| **Ceinture du Forgeron Hargneux** *(Panoplie du Forgeron Hargneux)* | 3 | Commun | Force 4–7, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Sergent de la milice 13 %, Milicien de Hautepierre 3 % | Coulé dans la même fonte que l'enclume du forgeron. Et dans la même humeur. |
| **Ceinture du Mauvais Œil** *(Panoplie du Mauvais Œil)* | 3 | Commun | Agilité 2–4, Perception 2–4, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Loup alpha 6 %, Loup des collines 2 % | Porte malheur à tout le monde, sauf à son propriétaire. Pour l'instant. |
| **Ceinture du Pressé** *(Panoplie du Pressé)* | 3 | Commun | Initiative 10–20, Dommages 1–2 | — | boutique 40 brumes<br>butin : Grouilleur ancestral 6 %, Grouilleur 2 % | Toujours le premier, jamais à l'heure. |
| **Ceinture du Pyromane Repenti** *(Panoplie du Pyromane Repenti)* | 3 | Commun | Intelligence 4–7, Vitalité 5–10 | — | boutique 40 brumes<br>butin : Contremaître en chef 13 %, Contremaître zélé 3 % | Il a juré de ne plus rien brûler. Ses vêtements, eux, n'ont rien juré. |
| **Ceinture de l'Enclume Rancunière** *(Panoplie de l'Enclume Rancunière)* | 15 | Peu commun | Force 8–12, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Troll gastronome 13 %, Troll des ponts 3 % | Forgée par un forgeron qui n'a jamais digéré qu'on lui demande un rabais. |
| **Ceinture du Bedeau Zélé** *(Panoplie du Bedeau Zélé)* | 15 | Peu commun | Force 4–7, Intelligence 4–7, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Pillard émérite 13 %, Gobelin pillard 3 % | Il sonne les cloches à l'heure, mouche les cierges à l'heure et frappe les hérétiques à l'heure. |
| **Ceinture du Chat Noir** *(Panoplie du Chat Noir)* | 15 | Peu commun | Agilité 4–7, Perception 4–7, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Grand Épouvantail 13 %, Épouvantail démotivé 3 % | Elle vous croise la route à chaque pas. Vos ennemis, eux, n'ont plus aucune chance. |
| **Ceinture du Coup de Vent** *(Panoplie du Coup de Vent)* | 15 | Peu commun | Agilité 8–12, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Corbac chef espion 13 %, Corbac espion 3 % | Taillée pour aller vite. Les boutons, eux, sont partis devant. |
| **Ceinture du Pyromane Récidiviste** *(Panoplie du Pyromane Récidiviste)* | 15 | Peu commun | Intelligence 8–12, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Grouilleur de braise 4 % | Il avait juré de ne plus rien brûler. Il a tenu trois semaines. Ses vêtements l'avaient prévenu. |
| **Ceinture du Yéti Frileux** *(Panoplie du Yéti Frileux)* | 15 | Peu commun | Perception 8–12, Vitalité 12–18 | — | boutique 120 brumes<br>butin : Arbre calciné 4 % | Le yéti la portait par-dessus sa fourrure, avec une écharpe. Il avait quand même froid. |
| **Ceinture de l'Hiver Qui Vient** *(Panoplie de l'Hiver Qui Vient)* | 30 | Rare | Perception 14–20, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Troll gastronome 8 % | On l'annonce depuis des années. Il est enfin arrivé, et il a apporté ses affaires. |
| **Ceinture de l'Inquisiteur Bienveillant** *(Panoplie de l'Inquisiteur Bienveillant)* | 30 | Rare | Force 8–11, Intelligence 8–11, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Grondin, Bélier de la Brèche 8 % | Il pose ses questions gentiment. Puis il insiste. Toujours avec bienveillance. |
| **Ceinture de la Tornade Mal Lunée** *(Panoplie de la Tornade Mal Lunée)* | 30 | Rare | Agilité 14–20, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Corbac chef espion 8 % | Elle se lève du mauvais pied et emporte tout le monde avec elle. |
| **Ceinture du Dragon Retraité** *(Panoplie du Dragon Retraité)* | 30 | Rare | Intelligence 14–20, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Le Souverain Cendré 8 % | La garde-robe d'un dragon parti à la retraite. Il touche une pension en or et ne crache plus que sur la météo. |
| **Ceinture du Porte-Malheur** *(Panoplie du Porte-Malheur)* | 30 | Rare | Agilité 8–11, Perception 8–11, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Gargouille de la Grande Porte 10 %, Gargouille 2 % | Tout ce qui peut mal tourner tourne mal. Pour les autres, surtout. |
| **Ceinture du Seigneur des Enclumes** *(Panoplie du Seigneur des Enclumes)* | 30 | Rare | Force 14–20, Vitalité 25–35 | — | boutique 350 brumes<br>butin : Olifant-tour 10 %, Olifant de guerre 2 % | Une enclume pour les gouverner toutes. Et dans le métal, les marteler. |

## Bottes

| Nom | Niv. | Rareté | Bonus | Conditions | Obtention | Description |
|---|---|---|---|---|---|---|
| **Bottes** | 1 | Commun | — | — | forgé à l'enclume (modèle de la forge) | Objet forgé à l'enclume. |
| **Bottes de l'Enfant de Chœur** *(Panoplie de l'Enfant de Chœur)* | 3 | Commun | Force 1–3, Intelligence 1–3, Initiative 5–10 | — | boutique 40 brumes<br>butin : Abatteur en chef 13 %, Bûcheron de Brumerive 3 % | Immaculé, béni, repassé. On se demande comment il reste aussi propre en combat. |
| **Bottes du Bonhomme de Neige** *(Panoplie du Bonhomme de Neige)* | 3 | Commun | Perception 3–6, Initiative 5–10 | — | boutique 40 brumes<br>butin : Vampipistrelle comtesse 13 %, Vampipistrelle 3 % | Frais toute l'année. Ne pas porter près d'un feu de camp, ni d'un pyromane, même repenti. |
| **Bottes du Courant d'Air** *(Panoplie du Courant d'Air)* | 3 | Commun | Agilité 3–6, Initiative 5–10 | — | boutique 40 brumes<br>butin : Frondeur vétéran 6 %, Gobelin frondeur 2 % | On ne le voit pas arriver. On le sent passer, surtout dans le dos. |
| **Bottes du Forgeron Hargneux** *(Panoplie du Forgeron Hargneux)* | 3 | Commun | Force 3–6, Initiative 5–10 | — | boutique 40 brumes<br>butin : Sergent de la milice 13 %, Milicien de Hautepierre 3 % | Coulé dans la même fonte que l'enclume du forgeron. Et dans la même humeur. |
| **Bottes du Mauvais Œil** *(Panoplie du Mauvais Œil)* | 3 | Commun | Agilité 1–3, Perception 1–3, Initiative 5–10 | — | boutique 40 brumes<br>butin : Loup alpha 6 %, Loup des collines 2 % | Porte malheur à tout le monde, sauf à son propriétaire. Pour l'instant. |
| **Bottes du Pressé** *(Panoplie du Pressé)* | 3 | Commun | Initiative 15–25, Agilité 2–4 | — | boutique 40 brumes<br>butin : Grouilleur ancestral 6 %, Grouilleur 2 % | Toujours le premier, jamais à l'heure. |
| **Bottes du Pyromane Repenti** *(Panoplie du Pyromane Repenti)* | 3 | Commun | Intelligence 3–6, Initiative 5–10 | — | boutique 40 brumes<br>butin : Contremaître en chef 13 %, Contremaître zélé 3 % | Il a juré de ne plus rien brûler. Ses vêtements, eux, n'ont rien juré. |
| **Bottes de l'Enclume Rancunière** *(Panoplie de l'Enclume Rancunière)* | 15 | Peu commun | Force 7–10, Initiative 25–40 | — | boutique 120 brumes<br>butin : Troll gastronome 13 %, Troll des ponts 3 % | Forgée par un forgeron qui n'a jamais digéré qu'on lui demande un rabais. |
| **Bottes du Bedeau Zélé** *(Panoplie du Bedeau Zélé)* | 15 | Peu commun | Force 4–6, Intelligence 4–6, Initiative 25–40 | — | boutique 120 brumes<br>butin : Pillard émérite 13 %, Gobelin pillard 3 % | Il sonne les cloches à l'heure, mouche les cierges à l'heure et frappe les hérétiques à l'heure. |
| **Bottes du Chat Noir** *(Panoplie du Chat Noir)* | 15 | Peu commun | Agilité 4–6, Perception 4–6, Initiative 25–40 | — | boutique 120 brumes<br>butin : Grand Épouvantail 13 %, Épouvantail démotivé 3 % | Elle vous croise la route à chaque pas. Vos ennemis, eux, n'ont plus aucune chance. |
| **Bottes du Coup de Vent** *(Panoplie du Coup de Vent)* | 15 | Peu commun | Agilité 7–10, Initiative 25–40 | — | boutique 120 brumes<br>butin : Corbac chef espion 13 %, Corbac espion 3 % | Taillée pour aller vite. Les boutons, eux, sont partis devant. |
| **Bottes du Pyromane Récidiviste** *(Panoplie du Pyromane Récidiviste)* | 15 | Peu commun | Intelligence 7–10, Initiative 25–40 | — | boutique 120 brumes<br>butin : Grouilleur de braise 4 % | Il avait juré de ne plus rien brûler. Il a tenu trois semaines. Ses vêtements l'avaient prévenu. |
| **Bottes du Yéti Frileux** *(Panoplie du Yéti Frileux)* | 15 | Peu commun | Perception 7–10, Initiative 25–40 | — | boutique 120 brumes<br>butin : Arbre calciné 4 % | Le yéti la portait par-dessus sa fourrure, avec une écharpe. Il avait quand même froid. |
| **Bottes de l'Hiver Qui Vient** *(Panoplie de l'Hiver Qui Vient)* | 30 | Rare | Perception 10–14, PM 1 | — | boutique 350 brumes<br>butin : Troll gastronome 8 % | On l'annonce depuis des années. Il est enfin arrivé, et il a apporté ses affaires. |
| **Bottes de l'Inquisiteur Bienveillant** *(Panoplie de l'Inquisiteur Bienveillant)* | 30 | Rare | Force 6–8, Intelligence 6–8, PM 1 | — | boutique 350 brumes<br>butin : Grondin, Bélier de la Brèche 8 % | Il pose ses questions gentiment. Puis il insiste. Toujours avec bienveillance. |
| **Bottes de la Tornade Mal Lunée** *(Panoplie de la Tornade Mal Lunée)* | 30 | Rare | Agilité 10–14, PM 1 | — | boutique 350 brumes<br>butin : Corbac chef espion 8 % | Elle se lève du mauvais pied et emporte tout le monde avec elle. |
| **Bottes du Dragon Retraité** *(Panoplie du Dragon Retraité)* | 30 | Rare | Intelligence 10–14, PM 1 | — | boutique 350 brumes<br>butin : Le Souverain Cendré 8 % | La garde-robe d'un dragon parti à la retraite. Il touche une pension en or et ne crache plus que sur la météo. |
| **Bottes du Porte-Malheur** *(Panoplie du Porte-Malheur)* | 30 | Rare | Agilité 6–8, Perception 6–8, PM 1 | — | boutique 350 brumes<br>butin : Gargouille de la Grande Porte 10 %, Gargouille 2 % | Tout ce qui peut mal tourner tourne mal. Pour les autres, surtout. |
| **Bottes du Seigneur des Enclumes** *(Panoplie du Seigneur des Enclumes)* | 30 | Rare | Force 10–14, PM 1 | — | boutique 350 brumes<br>butin : Olifant-tour 10 %, Olifant de guerre 2 % | Une enclume pour les gouverner toutes. Et dans le métal, les marteler. |

## Ressources

| Nom | Niv. | Rareté | Forge | Obtention | Description |
|---|---|---|---|---|---|
| **Abreuvoir** | 1 | Commun | — | boutique 4 brumes | Un baquet d'eau claire, au début. Posé à l'enclos, il accélère le dressage. |
| **Aile de vampipistrelle** | 1 | Commun | +1 Force, cuir | boutique 4 brumes<br>butin : Vampipistrelle comtesse 88 %, Vampipistrelle 55 % | Fine comme du papier, solide comme du cuir, et elle sent la cave. |
| **Bandeau de braillard** | 1 | Commun | +1 Agilité | boutique 4 brumes<br>butin : Grand Gueulard 90 %, Apprenti braillard 55 % | Il empêche la sueur de couler dans les yeux pendant qu'on crie. |
| **Bave de limace** | 1 | Commun | +1 Perception | boutique 4 brumes<br>butin : Limace reine 90 %, Limace gourmande 60 % | Froide, gluante et étrangement brillante. Les Mycéliens la détestent. |
| **Bec de colombe** | 1 | Rare | +3 Dommages Sacré | butin : Colombe baptiste 10 % | Il a béni bien des crânes. |
| **Blé** | 1 | Commun | — | boutique 4 brumes<br>Agriculteur : Blé niv. 1 | Du blé. Les humains en font du pain, les gobelins des projectiles. |
| **Bois de cerf enchanté** | 1 | Peu commun | +1 Intelligence | boutique 12 brumes<br>butin : Grand cerf de la Lisière 60 %, Cerf enchanté 20 % | Une ramure qui murmure quand le vent passe. |
| **Bois de chêne** | 1 | Peu commun | +1 Force, bois | boutique 12 brumes<br>Bûcheron : Chêne niv. 3 | Dur comme une tête de nain, et presque aussi vieux. |
| **Bois de frêne** | 1 | Commun | +1 Agilité, bois | boutique 4 brumes<br>Bûcheron : Frêne niv. 1 | Souple et droit. Les elfes en font des arcs, les humains des manches de pioche. |
| **Braise vive** | 1 | Peu commun | +4 Vitalité | boutique 12 brumes<br>butin : Grande Étincelle 60 %, Étincelle folle 15 % | Elle ne s'éteint jamais. Elle boude, parfois. |
| **Brosse** | 1 | Commun | — | boutique 4 brumes | Pour les plumes. L'ampa adore, l'éleveur un peu moins. Posée à l'enclos, elle accélère le dressage. |
| **Caillou de fronde** | 1 | Commun | +1 Perception | boutique 4 brumes<br>butin : Frondeur vétéran 90 %, Gobelin frondeur 60 % | Un caillou. Rond. Réglementaire, d'après le gobelin qui le tenait. |
| **Carapace de grouilleur** | 1 | Commun | +1 Force | boutique 4 brumes<br>butin : Grouilleur ancestral 90 %, Grouilleur 50 % | Un anneau de carapace verte. Il en manque une centaine pour faire le tour. |
| **Carnet de factures** | 1 | Peu commun | +1 Intelligence | boutique 12 brumes<br>butin : Contrôleur des Poids et Mesures 60 %, Apprenti mineur 15 % | Toutes adressées à « Monsieur Quelqu'un ». Toutes impayées. |
| **Chapeau de morille** | 1 | Commun | +1 Intelligence | boutique 4 brumes<br>butin : Vieille Morille rancunière 90 %, Morille grincheuse 60 %<br>« Des champignons qui insultent » : sur Morille grincheuse, Vieille Morille rancunière (50 %) | Alvéolé, parfumé, vexé. Il continue de bouder même détaché. |
| **Chapeau de vesse** | 1 | Peu commun | +1 Agilité | boutique 12 brumes<br>butin : Pied-de-Mouton ancestral 60 %, Vesse-de-loup bavarde 15 % | Il fait « pouf » quand on appuie dessus. Personne ne résiste. |
| **Chêne des Anciens** | 1 | Rare | +1 % Résistance Acier, bois | Bûcheron : Chêne niv. 3, récolte rare | Une bûche si vieille qu'elle se souvient de l'Âge de l'Aube. Elle refuse d'en parler. |
| **Cloche de poche** | 1 | Peu commun | +1 Perception | boutique 12 brumes<br>butin : Grand Gueulard 60 %, Apprenti braillard 15 % | Pour s'entraîner à crier plus fort qu'elle. Elle a perdu. |
| **Corne spiralée** | 1 | Peu commun | +1 Perception | boutique 12 brumes<br>butin : Grand Bélier Corne-de-Brume 60 %, Bélier des cimes 15 % | En y collant l'oreille, on entend le vent. Et un bêlement lointain. |
| **Croc de loup** | 1 | Commun | +1 Perception | boutique 4 brumes<br>butin : Loup alpha 90 %, Loup des collines 50 % | Pointu, un peu baveux. Les forgerons en raffolent pour une raison qu'ils gardent pour eux. |
| **Cuivre vert-de-gris** | 1 | Rare | +1 Dommages Flamme, minerai | Mineur : Cuivre niv. 1, récolte rare | Un cuivre qui a pris l'air pendant un siècle. Il a de la patine, et de l'opinion. |
| **Cœur de frêne** | 1 | Rare | +1 % Résistance Tempête, bois | Bûcheron : Frêne niv. 1, récolte rare | Le centre d'un frêne qui a tenu trois tempêtes. Il en garde la souplesse, et la rancune. |
| **Dent de rat** | 1 | Commun | +1 Agilité | boutique 4 brumes<br>butin : Rat-roi 70 %, Rat des galeries 30 %<br>« Le dentier de Mamie Ratine » : sur Rat des galeries, Rat-roi (50 %) | Jaune, pointue, et encore un peu mordante. |
| **Défense de goret** | 1 | Peu commun | +4 Vitalité | boutique 12 brumes<br>butin : Goret à trois défenses 60 %, Goret de braise 15 % | Une défense de goret. La troisième, celle de l'élite, vaut plus cher. |
| **Esquille d'os** | 1 | Commun | +1 Agilité | boutique 4 brumes<br>butin : Fémur du Général 90 %, Os errant 60 % | Un éclat d'os errant. Il cherche encore son squelette. |
| **Essence** | 1 | Rare | — | **aucune** | Essence infusée à l'enclume : appliquée à un équipement, elle y ajoute sa caractéristique (ou renforce la ligne). |
| **Fer météorique** | 1 | Rare | +1 Dommages Acier, minerai | Mineur : Fer niv. 3, récolte rare | Tombé du ciel il y a longtemps. Les gobelins disent que c'était une réclamation. |
| **Feuille de papier** | 1 | Commun | — | boutique 4 brumes | Posée sur l'enclume, elle reçoit le patron de l'objet forgé. En attendant que l'agriculteur en fasse, les marchands la vendent. |
| **Fiche de paie gobeline** | 1 | Peu commun | +4 Vitalité | boutique 12 brumes<br>butin : Frondeur vétéran 50 %, Gobelin frondeur 15 %<br>« Aux armes, citoyens (surtout vous) » : sur Gobelin frondeur, Frondeur vétéran (50 %)<br>« Fausse fiche de présence » : sur Gobelin frondeur, Frondeur vétéran (50 %) | « Salaire : 0. Primes : 0. Retenue pour usure de cailloux : 3. » Document historique. |
| **Fragment indécis** | 1 | Commun | +1 Intelligence | boutique 4 brumes<br>butin : Grand Mal-Éclos 90 %, Élémentaire mal éclos 55 % | Un bout d'élémentaire qui change de couleur quand on ne le regarde pas. |
| **Fumier** | 1 | Commun | — | **aucune** | Ce que rend l'enclos. Posé sur une ressource qui pousse dans une instance de métier, il divise par deux le temps qui reste. |
| **Glande acide** | 1 | Peu commun | +4 Vitalité | boutique 12 brumes<br>butin : Grouilleur ancestral 50 %, Grouilleur 15 % | À manipuler avec des gants. Et une pince. Et de loin. |
| **Goujon** | 1 | Commun | — | boutique 4 brumes<br>Pêcheur : Remous (goujon) niv. 1 | Petit, gris, et persuadé d'être un brochet. |
| **Goujon doré** | 1 | Rare | — | Pêcheur : Remous (goujon) niv. 1, récolte rare | Un goujon qui a réussi. Il ne parle plus aux autres. |
| **Griffe de taupe** | 1 | Commun | +1 Force | boutique 4 brumes<br>butin : Taupe contremaîtresse 90 %, Taupe-pioche 60 % | Plus solide qu'une pioche naine. Ne le dites pas aux nains. |
| **Guano luisant** | 1 | Peu commun | +1 % Critique | boutique 12 brumes<br>butin : Vampipistrelle comtesse 48 %, Vampipistrelle 12 %<br>« Guano-culture » : sur Vampipistrelle, Vampipistrelle comtesse (50 %)<br>« Heures supplémentaires (non payées) » : sur Vampipistrelle, Vampipistrelle comtesse (50 %) | De l'or, d'après Gnark. De l'or qui sent mauvais, mais de l'or. |
| **Laine d'agneau géant** | 1 | Commun | +1 Force | boutique 4 brumes<br>butin : Agneau-Montagne 90 %, Agneau géant 60 % | Assez pour un pull. Un pull de géant, donc un seul brin. |
| **Larme de source** | 1 | Peu commun | +1 Perception | boutique 12 brumes<br>butin : Grand Mal-Éclos 60 %, Élémentaire mal éclos 15 % | Une goutte des quatre sources à la fois. Elle ne sait pas si elle est chaude ou froide. |
| **Larme gelée** | 1 | Commun | +1 Perception | boutique 4 brumes<br>butin : Grande Pleureuse 90 %, Pleureuse de l'Ossuaire 55 % | Une larme de pleureuse. Elle ne fond jamais, elle non plus ne s'arrête pas. |
| **Licol** | 1 | Commun | — | boutique 4 brumes | Une corde, un nœud, beaucoup d'optimisme. Il en faut un pour apprivoiser un monstre. En attendant que le Costumier en tresse, les marchands le vendent. |
| **Lin** | 1 | Commun | +1 Prospection, tissu | boutique 4 brumes<br>Agriculteur : Lin niv. 3 | Fibre souple et bleutée : la base des chemises qui grattent. |
| **Lin des fées** | 1 | Rare | +1 Portée, tissu | Agriculteur : Lin niv. 3, récolte rare | Si fin qu'on le voit à peine. Les elfes jurent l'avoir inventé. |
| **Mangeoire** | 1 | Commun | — | boutique 4 brumes | Une auge en bois. L'ampa y mange, donc il écoute. Posée à l'enclos, elle accélère le dressage. |
| **Minerai de cuivre** | 1 | Commun | +1 Intelligence, minerai | boutique 4 brumes<br>Mineur : Cuivre niv. 1 | Ça brille un peu, ça verdit beaucoup. |
| **Minerai de fer** | 1 | Peu commun | +1 Force, minerai | boutique 12 brumes<br>Mineur : Fer niv. 3 | Lourd, terne, indispensable. Comme un garde de Hautepierre. |
| **Moelle fossile** | 1 | Peu commun | +4 Vitalité | boutique 12 brumes<br>butin : Fémur du Général 60 %, Os errant 15 % | Trois siècles d'âge. Toujours nourrissante, paraît-il. |
| **Monture sauvage** | 1 | Rare | — | **aucune** | Une bête apprivoisée, pas encore dressée : elle vous suit, mais seulement quand elle l'a décidé. Il faudra la dresser à l'enclos avant de la monter. |
| **Mucus épais** | 1 | Peu commun | +4 Vitalité | boutique 12 brumes<br>butin : Limace reine 60 %, Limace gourmande 15 % | Ça colle. Ça colle vraiment beaucoup. |
| **Mèche de lampe** | 1 | Commun | +1 Agilité | boutique 4 brumes<br>butin : Contrôleur des Poids et Mesures 90 %, Apprenti mineur 55 % | Elle grésille encore. Facturée à la minute d'éclairage. |
| **Ortie** | 1 | Commun | — | boutique 4 brumes<br>Herboriste : Ortie niv. 1 | Elle pique. C'est sa façon de dire bonjour. |
| **Ortie royale** | 1 | Rare | — | Herboriste : Ortie niv. 1, récolte rare | Elle pique avec distinction, et exige qu'on la cueille avec des gants brodés. |
| **Patron** | 1 | Peu commun | — | **aucune** | Patron d'un objet forgé : ses ressources, ses jets et ses effets. |
| **Peau de loup** | 1 | Commun | +10 Initiative, cuir | boutique 4 brumes<br>butin : Loup alpha 70 %, Loup des collines 30 %<br>« Les moutons d'Alric » : sur Loup des collines, Loup alpha (50 %) | Chaude, souple, et presque pas trouée. |
| **Perche** | 1 | Commun | — | boutique 4 brumes<br>Pêcheur : Remous (perche) niv. 3 | Rayée comme un garde de la Citadelle, et aussi aimable. |
| **Perche arc-en-ciel** | 1 | Rare | — | Pêcheur : Remous (perche) niv. 3, récolte rare | Toutes les couleurs à la fois. Les elfes la trouvent vulgaire. |
| **Plume de colombe** | 1 | Commun | +1 Force, +1 Intelligence | butin : Colombe baptiste 50 % | Blanche comme une âme avant le premier mensonge. |
| **Poil scintillant** | 1 | Commun | +1 Force | boutique 4 brumes<br>butin : Grand cerf de la Lisière 90 %, Cerf enchanté 50 %<br>« L'ode au Grand Cerf » : sur Cerf enchanté, Grand cerf de la Lisière (50 %) | Il brille encore un peu dans le noir, comme le cerf qui l'a perdu. |
| **Queue de rat** | 1 | Commun | +1 Prospection, cuir | boutique 4 brumes<br>butin : Rat-roi 90 %, Rat des galeries 60 %<br>« Objectifs de productivité » : sur Rat des galeries, Rat-roi (50 %) | Ne demandez pas à quoi ça sert. Les gobelins, eux, savent. |
| **Sabot d'agneau** | 1 | Peu commun | +4 Vitalité | boutique 12 brumes<br>butin : Agneau-Montagne 60 %, Agneau géant 15 % | De la taille d'une enclume. Il en a le poids aussi. |
| **Soie de goret** | 1 | Commun | +1 Intelligence | boutique 4 brumes<br>butin : Goret à trois défenses 90 %, Goret de braise 60 % | Un poil de cochon de guerre, roussi au bout. Il sent la grillade. |
| **Spores bavardes** | 1 | Commun | +1 Intelligence | boutique 4 brumes<br>butin : Pied-de-Mouton ancestral 90 %, Vesse-de-loup bavarde 55 % | En tendant l'oreille, on les entend chuchoter des ragots. |
| **Spores grincheuses** | 1 | Peu commun | +1 Dommages | boutique 12 brumes<br>butin : Vieille Morille rancunière 48 %, Morille grincheuse 12 % | Une pincée suffit à gâcher une fête. Les elfes en mettent dans les lettres de refus. |
| **Squelette de colombe** | 1 | Légendaire | +1 PM | butin : Colombe baptiste 0 % | Léger, si léger qu'il vole encore un peu. |
| **Sève ancienne** | 1 | Rare | +1 Intelligence | boutique 35 brumes<br>butin : Arbre millénaire 40 %, Arbre vivant 10 %<br>« Les arbres sont nerveux » : sur Arbre vivant, Arbre millénaire (50 %) | Ambrée, épaisse, plus vieille que Brumerive. |
| **Toison crépitante** | 1 | Commun | +1 Agilité | boutique 4 brumes<br>butin : Grand Bélier Corne-de-Brume 90 %, Bélier des cimes 55 % | Elle grésille encore. Ne la portez pas sous l'orage. |
| **Trèfle** | 1 | Commun | — | boutique 4 brumes<br>Herboriste : Trèfle niv. 3 | Trois feuilles. Toujours trois. On a compté. |
| **Trèfle à quatre feuilles** | 1 | Rare | — | Herboriste : Trèfle niv. 3, récolte rare | La chance en personne. Elle a pourtant mis du temps à se montrer. |
| **Velours de taupe** | 1 | Peu commun | +4 Vitalité | boutique 12 brumes<br>butin : Taupe contremaîtresse 60 %, Taupe-pioche 15 % | Doux comme la terre meuble. Sent aussi la terre meuble. |
| **Voile de deuil** | 1 | Peu commun | +4 Vitalité | boutique 12 brumes<br>butin : Grande Pleureuse 60 %, Pleureuse de l'Ossuaire 15 % | Noir, léger, et toujours un peu humide. |
| **Écorce vivante** | 1 | Commun | +1 Agilité | boutique 4 brumes<br>butin : Arbre millénaire 90 %, Arbre vivant 60 % | Elle bouge encore un peu. C'est normal, paraît-il. |
| **Épi doré** | 1 | Rare | — | Agriculteur : Blé niv. 1, récolte rare | Un épi qui brille au soleil. Personne ne sait s'il se mange ou s'il se porte. |
| **Épouvantail** | 1 | Commun | — | boutique 4 brumes | Il ne fait peur à personne, mais l'ampa s'habitue aux silhouettes. Posé à l'enclos, il accélère le dressage. |
| **Étincelle captive** | 1 | Commun | +1 Agilité | boutique 4 brumes<br>butin : Grande Étincelle 90 %, Étincelle folle 60 % | Elle saute dans le bocal. Ne l'ouvrez pas près des cheveux. |
| **Avoine** | 2 | Commun | — | boutique 4 brumes<br>Agriculteur : Avoine niv. 8 | Les chevaux en raffolent, les aventuriers s'en contentent. |
| **Avoine du Champion** | 2 | Rare | — | Agriculteur : Avoine niv. 8, récolte rare | Un cheval en a mangé une fois. Il a gagné une course qu'il ne courait pas. |
| **Bec d'ampa brun** | 2 | Rare | +2 Intelligence, +2 Agilité | butin : Grand ampa brun 30 %, Ampa brun 10 % | Crochu, jaune, et encore vexé. Les forgerons s'en servent ; les ampas s'en souviennent. |
| **Bec d'ampa cramoisi** | 2 | Rare | +2 Force, +2 Perception | butin : Grand ampa cramoisi 30 %, Ampa cramoisi 10 % | Crochu, jaune, et encore vexé. Les forgerons s'en servent ; les ampas s'en souviennent. |
| **Bec d'ampa empire** | 2 | Rare | +2 Agilité, +2 Perception | butin : Grand ampa empire 30 %, Ampa empire 10 % | Crochu, jaune, et encore vexé. Les forgerons s'en servent ; les ampas s'en souviennent. |
| **Bec d'ampa ocre** | 2 | Rare | +2 Intelligence, +2 Force | butin : Grand ampa ocre 30 %, Ampa ocre 10 % | Crochu, jaune, et encore vexé. Les forgerons s'en servent ; les ampas s'en souviennent. |
| **Bec d'ampa roux** | 2 | Rare | +2 Intelligence, +2 Perception | butin : Grand ampa roux 30 %, Ampa roux 10 % | Crochu, jaune, et encore vexé. Les forgerons s'en servent ; les ampas s'en souviennent. |
| **Bec d'ampa stratos** | 2 | Rare | +2 Force, +2 Agilité | butin : Grand ampa stratos 30 %, Ampa stratos 10 % | Crochu, jaune, et encore vexé. Les forgerons s'en servent ; les ampas s'en souviennent. |
| **Bois d'if** | 2 | Peu commun | +2 Perception, bois | boutique 12 brumes<br>Bûcheron : If niv. 8 | Sombre, souple, toxique. Les rôdeurs l'adorent, les chèvres beaucoup moins. |
| **Bon de coupe** | 2 | Peu commun | +2 Perception | boutique 12 brumes<br>butin : Abatteur en chef 48 %, Bûcheron de Brumerive 12 %<br>« Coupe rase » : sur Bûcheron de Brumerive, Abatteur en chef (50 %) | Autorisation de couper « quelques arbres ». Le mot « quelques » a été rayé. |
| **Boulon tordu** | 2 | Commun | +2 Force | boutique 4 brumes<br>butin : Ferrailleur blindé 90 %, Ferrailleur orc 50 % | Un boulon de ferrailleur. Il a été droit, une fois, peut-être. |
| **Certificat médical de paille** | 2 | Rare | +1 % Résistance Tempête | butin : Épouvantail en arrêt maladie 10 % | Signé par un médecin introuvable. Valable trois semaines, renouvelable. |
| **Chapeau du Père Fauchard** | 2 | Commun | +20 Initiative | butin : Père Fauchard, Épouvantail en chef 60 % | Troué par quarante ans d'orages et de corbeaux. |
| **Citrouille grimaçante** | 2 | Peu commun | +2 Agilité | boutique 12 brumes<br>butin : Grand Épouvantail 48 %, Épouvantail démotivé 12 % | Elle a été sculptée par personne. C'est bien ce qui inquiète. |
| **Clé de la grange** | 2 | Commun | — | boutique 4 brumes | Certifiée inviolable par son forgeron. La serrure de la grange, elle, n'a rien certifié du tout. |
| **Contrat de golem** | 2 | Peu commun | +8 Vitalité | boutique 12 brumes<br>butin : Golem de filon d'or 50 %, Golem de minerai 12 % | « Le golem s'engage à travailler pour l'éternité, pauses non comprises. » |
| **Copeaux de bois** | 2 | Commun | +20 Initiative | boutique 4 brumes<br>butin : Abatteur en chef 88 %, Bûcheron de Brumerive 55 %<br>« La dette de Vieux-Branchu » : sur Bûcheron de Brumerive, Abatteur en chef (50 %) | Ce qui reste d'un arbre quand un bûcheron est passé. Les elfes les ramassent en pleurant. |
| **Corne du Balourd** | 2 | Rare | +1 PA | boutique 35 brumes<br>butin : Le Balourd des Abîmes 100 % | Encore tiède. Si on la porte à l'oreille, on entend les galeries s'effondrer. |
| **Crochet d'araignée** | 2 | Peu commun | +1 Prospection | boutique 12 brumes<br>butin : Grande Tisseuse 48 %, Tisseuse de brume 12 % | Encore une goutte de venin au bout. Ne pas s'en servir comme cure-dent. |
| **Cœur d'ampa brun** | 2 | Légendaire | +3 Dommages Flamme, +3 Dommages Tempête | butin : Grand ampa brun 1 %, Ampa brun 0 % | Il bat encore, au rythme d'une course. Ne le posez pas trop près de la porte. |
| **Cœur d'ampa cramoisi** | 2 | Légendaire | +3 Dommages Acier, +3 Dommages Givre | butin : Grand ampa cramoisi 1 %, Ampa cramoisi 0 % | Il bat encore, au rythme d'une course. Ne le posez pas trop près de la porte. |
| **Cœur d'ampa empire** | 2 | Légendaire | +3 Dommages Tempête, +3 Dommages Givre | butin : Grand ampa empire 1 %, Ampa empire 0 % | Il bat encore, au rythme d'une course. Ne le posez pas trop près de la porte. |
| **Cœur d'ampa ocre** | 2 | Légendaire | +3 Dommages Flamme, +3 Dommages Acier | butin : Grand ampa ocre 1 %, Ampa ocre 0 % | Il bat encore, au rythme d'une course. Ne le posez pas trop près de la porte. |
| **Cœur d'ampa roux** | 2 | Légendaire | +3 Dommages Flamme, +3 Dommages Givre | butin : Grand ampa roux 1 %, Ampa roux 0 % | Il bat encore, au rythme d'une course. Ne le posez pas trop près de la porte. |
| **Cœur d'ampa stratos** | 2 | Légendaire | +3 Dommages Acier, +3 Dommages Tempête | butin : Grand ampa stratos 1 %, Ampa stratos 0 % | Il bat encore, au rythme d'une course. Ne le posez pas trop près de la porte. |
| **Cœur de l'Indécis** | 2 | Rare | +1 Dommages Flamme | boutique 35 brumes<br>butin : L'Indécis 100 % | Il change d'élément toutes les dix secondes. Il est revenu au feu. |
| **Cœur de paille** | 2 | Légendaire | +8 Vitalité | butin : Père Fauchard, Épouvantail en chef 1 % | Il bat à peine, mais il ne s'arrête jamais. |
| **Fil de brume** | 2 | Commun | +2 Perception | boutique 4 brumes<br>butin : Grande Tisseuse 88 %, Tisseuse de brume 55 %<br>« Du fil de brume » : sur Tisseuse de brume, Grande Tisseuse (50 %) | Un fil d'araignée si fin qu'on le voit seulement quand il fait humide. Il fait toujours humide. |
| **Filament blanc** | 2 | Commun | +2 Force | boutique 4 brumes<br>butin : Grand Réseau errant 90 %, Mycélium errant 50 % | Plus solide qu'une corde. Il pousse encore un peu, la nuit. |
| **Galet de source** | 2 | Commun | +2 Force | boutique 4 brumes<br>butin : Gardien du Puits 90 %, Gardien de source 50 % | Poli par les quatre éléments. Très dur, très lisse, très fier. |
| **Glaive brisé d'ange** | 2 | Rare | +3 Dommages Acier | butin : Ange 12 % | La paix, oui, mais armée. |
| **Gnôle de raid** | 2 | Commun | +2 Force | boutique 4 brumes<br>butin : Défonceur de portes 88 %, Gobelin briseur 55 % | Désinfecte, dégraisse, décape. Se boit aussi, paraît-il. |
| **If funèbre** | 2 | Rare | +1 % Résistance Givre, bois | Bûcheron : If niv. 8, récolte rare | Il pousse près des tombes. Les archers l'adorent ; les fossoyeurs, moins. |
| **Lame de la faux du Père Fauchard** | 2 | Rare | +1 Dommages Tempête | butin : Père Fauchard, Épouvantail en chef 15 % | Aiguisée tous les dimanches, par principe. |
| **Louche de Krasbouk** | 2 | Rare | +8 Vitalité | boutique 35 brumes<br>butin : Krasbouk, Chef de Raid (syndiqué) 90 % | Elle a servi la soupe et assommé des héros. Parfois les deux. |
| **Maillon de cotte** | 2 | Commun | +2 Intelligence | boutique 4 brumes<br>butin : Sergent de la milice 80 %, Milicien de Hautepierre 50 % | Un anneau de cotte de mailles. Il en faut beaucoup pour faire une cotte, et un milicien pour la remplir. |
| **Menthe glaciale** | 2 | Rare | — | Herboriste : Menthe niv. 8, récolte rare | Une feuille et l'haleine gèle. Les dragons la détestent. |
| **Menthe poivrée** | 2 | Commun | — | boutique 4 brumes<br>Herboriste : Menthe niv. 8 | Fraîche au nez, brûlante au palais. Indécise, comme un elfe au marché. |
| **Minerai d'étain** | 2 | Commun | +2 Agilité, minerai | boutique 4 brumes<br>Mineur : Étain niv. 8 | Il crie quand on le tord. Si, si : écoutez bien. |
| **Motte d'humus** | 2 | Peu commun | +8 Vitalité | boutique 12 brumes<br>butin : Grand Réseau errant 50 %, Mycélium errant 12 % | De la terre riche, très riche. On y entend des rumeurs. |
| **Mâchoire de Gorgrak** | 2 | Rare | +1 Dommages Flamme | boutique 35 brumes<br>butin : Gorgrak la Grande Gueule 100 % | Une mâchoire de rechange du chef. Elle claque encore toute seule. |
| **Mèche de barbe du Doyen** | 2 | Rare | +1 Dommages Tempête | boutique 35 brumes<br>butin : Le Doyen Lentissime 100 % | Il a mis trois jours à remarquer qu'elle manquait. |
| **Médaille de service** | 2 | Peu commun | +2 Intelligence | boutique 12 brumes<br>butin : Adjudant Rotule 50 %, Vétéran de la Première Ombre 12 % | « Trois siècles de bons et loyaux services. » Aucune pension associée. |
| **Médaille en chocolat** | 2 | Peu commun | +2 Intelligence | boutique 12 brumes<br>butin : Défonceur de portes 48 %, Gobelin briseur 12 % | Décernée au briseur du mois. Il en a mangé la moitié pendant la cérémonie. |
| **Noyau de gardien** | 2 | Peu commun | +8 Vitalité | boutique 12 brumes<br>butin : Gardien du Puits 50 %, Gardien de source 12 % | Le cœur d'un gardien. Il bat encore, lentement. |
| **Ordre de raid** | 2 | Peu commun | +2 Perception | boutique 12 brumes<br>butin : Pillard émérite 48 %, Gobelin pillard 12 %<br>« Les ordres du raid » : sur Gobelin briseur, Gobelin pillard, Défonceur de portes, Pillard émérite (35 %) | Signé par un Héraut Cendré. L'orthographe est approximative, la menace très claire. |
| **Paille d'arrêt maladie** | 2 | Commun | +2 Agilité | butin : Épouvantail en arrêt maladie 50 % | Elle tousse encore un peu. |
| **Paille ensorcelée** | 2 | Commun | +2 Agilité | boutique 4 brumes<br>butin : Grand Épouvantail 90 %, Épouvantail démotivé 60 %<br>« La grève des épouvantails » : sur Épouvantail démotivé, Grand Épouvantail (50 %) | Elle frissonne quand on parle de feu. On la comprend. |
| **Plan de casse** | 2 | Peu commun | +2 Perception | boutique 12 brumes<br>butin : Défonceur de portes 32 %, Gobelin briseur 8 % | Tout y est : la porte, la masse, l'heure de la pause. |
| **Plaque rouillée** | 2 | Commun | +2 Force | boutique 4 brumes<br>butin : Adjudant Rotule 90 %, Vétéran de la Première Ombre 50 % | Un morceau d'armure réglementaire, modèle Première Ombre. |
| **Plume d'ampa brun** | 2 | Commun | +1 % Résistance Flamme, +1 % Résistance Tempête | boutique 4 brumes<br>butin : Grand ampa brun 90 %, Ampa brun 55 % | Une plume brun. Les éleveurs la reconnaissent à l'odeur, les autres à la couleur. |
| **Plume d'ampa cramoisi** | 2 | Commun | +1 % Résistance Acier, +1 % Résistance Givre | boutique 4 brumes<br>butin : Grand ampa cramoisi 90 %, Ampa cramoisi 55 % | Une plume cramoisi. Les éleveurs la reconnaissent à l'odeur, les autres à la couleur. |
| **Plume d'ampa empire** | 2 | Commun | +1 % Résistance Tempête, +1 % Résistance Givre | boutique 4 brumes<br>butin : Grand ampa empire 90 %, Ampa empire 55 % | Une plume empire. Les éleveurs la reconnaissent à l'odeur, les autres à la couleur. |
| **Plume d'ampa ocre** | 2 | Commun | +1 % Résistance Flamme, +1 % Résistance Acier | boutique 4 brumes<br>butin : Grand ampa ocre 90 %, Ampa ocre 55 % | Une plume ocre. Les éleveurs la reconnaissent à l'odeur, les autres à la couleur. |
| **Plume d'ampa roux** | 2 | Commun | +1 % Résistance Flamme, +1 % Résistance Givre | boutique 4 brumes<br>butin : Grand ampa roux 90 %, Ampa roux 55 % | Une plume roux. Les éleveurs la reconnaissent à l'odeur, les autres à la couleur. |
| **Plume d'ampa stratos** | 2 | Commun | +1 % Résistance Acier, +1 % Résistance Tempête | boutique 4 brumes<br>butin : Grand ampa stratos 90 %, Ampa stratos 55 % | Une plume stratos. Les éleveurs la reconnaissent à l'odeur, les autres à la couleur. |
| **Plume d'ange** | 2 | Commun | +3 Force, +3 Intelligence | butin : Ange 35 % | Tombée pendant une prière un peu trop agitée. |
| **Plume de bourrasque** | 2 | Peu commun | +8 Vitalité | boutique 12 brumes<br>butin : Grand Esprit des cimes 50 %, Esprit des bourrasques 12 % | Elle ne tombe jamais. Elle remonte. |
| **Pépite animée** | 2 | Commun | +2 Perception | boutique 4 brumes<br>butin : Golem de filon d'or 90 %, Golem de minerai 50 % | Elle bouge encore. Elle cherche le reste du golem. |
| **Registre des heures** | 2 | Peu commun | +1 Dommages | boutique 12 brumes<br>butin : Contremaître en chef 48 %, Contremaître zélé 12 % | Toutes les heures supplémentaires y sont notées. Aucune n'a été payée. |
| **Sac de rapine** | 2 | Commun | +8 Vitalité | boutique 4 brumes<br>butin : Pillard émérite 88 %, Gobelin pillard 55 % | Dedans : une poule, un chandelier et un seul soulier. |
| **Sacré cœur** | 2 | Légendaire | +30 Force, +30 Intelligence | butin : Ange 0 % | Il bat encore, et il juge. |
| **Sceau du Trésorier** | 2 | Rare | +1 Dommages Acier | boutique 35 brumes<br>butin : Grand Trésorier Orbaril 100 % | Le sceau qui valide toutes les factures. Il en a validé trop. |
| **Sifflet de contremaître** | 2 | Commun | +2 Agilité | boutique 4 brumes<br>butin : Contremaître en chef 80 %, Contremaître zélé 50 %<br>« Le péage de Zibeline » : sur Contremaître zélé, Contremaître en chef (50 %) | Trois coups : au travail. Deux coups : plus vite. Un coup : vous êtes viré. |
| **Soie de la Mère-Toile** | 2 | Rare | +1 PM | boutique 35 brumes<br>butin : La Mère-Toile 100 % | Un écheveau tissé depuis l'Âge de l'Aube. Elle n'a jamais fini un seul napperon. |
| **Souffle en bouteille** | 2 | Commun | +2 Intelligence | boutique 4 brumes<br>butin : Grand Esprit des cimes 90 %, Esprit des bourrasques 50 % | Une bourrasque mise en bouteille. Ouvrez-la dehors. |
| **Truite** | 2 | Commun | — | boutique 4 brumes<br>Pêcheur : Remous (truite) niv. 8 | Elle remonte le courant par principe. |
| **Truite saumonée** | 2 | Rare | — | Pêcheur : Remous (truite) niv. 8, récolte rare | Elle se prend pour un saumon. On n'ose pas la contrarier. |
| **Tôle noircie** | 2 | Peu commun | +8 Vitalité | boutique 12 brumes<br>butin : Ferrailleur blindé 50 %, Ferrailleur orc 12 % | Un morceau d'armure de récupération. Récupéré, puis récupéré encore. |
| **Écho de la Rumeur** | 2 | Rare | +1 Dommages Givre | boutique 35 brumes<br>butin : La Rumeur 100 % | Un ragot condensé. Il répète sans fin quelque chose sur vous. |
| **Écusson de milice** | 2 | Peu commun | +2 Force | boutique 12 brumes<br>butin : Sergent de la milice 48 %, Milicien de Hautepierre 12 %<br>« Inspection surprise » : sur Milicien de Hautepierre, Sergent de la milice (50 %) | Une tour blanche sur fond bleu. Les gobelins le collectionnent, les miliciens le regrettent. |
| **Épaulette du Colonel** | 2 | Rare | +1 Dommages | boutique 35 brumes<br>butin : Le Colonel Ossature 100 % | Les galons d'un homme qui n'a jamais accepté d'être démobilisé. |
| **Étain chantant** | 2 | Rare | +1 Dommages Tempête, minerai | Mineur : Étain niv. 8, récolte rare | Il crie quand on le plie. Les forgerons trouvent ça touchant ; les voisins, non. |
| **Aile de Raphaël** | 3 | Rare | +10 Soins Sacré | butin : Archange Raphaël 10 % | Elle guérit tout, sauf l'orgueil. |
| **Argent lunaire** | 3 | Rare | +2 Dommages Givre, minerai | Mineur : Argent niv. 15, récolte rare | Il brille même la nuit, surtout la nuit. Les loups le regardent bizarrement. |
| **Bec d'ampa cristal** | 3 | Rare | +1 Dégâts dévastateurs | butin : Grand ampa cristal 30 %, Ampa cristal 10 % | Crochu, jaune, et encore vexé. Les forgerons s'en servent ; les ampas s'en souviennent. |
| **Bec d'ampa onyx** | 3 | Rare | +1 Dégâts spectraux | butin : Grand ampa onyx 30 %, Ampa onyx 10 % | Crochu, jaune, et encore vexé. Les forgerons s'en servent ; les ampas s'en souviennent. |
| **Bois de hêtre** | 3 | Peu commun | +3 Force, bois | boutique 12 brumes<br>Bûcheron : Hêtre niv. 15 | Blond, dur, régulier. On en fait des manches, des tables et des excuses. |
| **Bourse vide** | 3 | Commun | +30 Initiative | boutique 4 brumes<br>butin : Chef de bande 88 %, Détrousseur des grands chemins 55 % | Vide. Comme toutes celles qu'il a volées, apparemment. Il ne comprend pas non plus. |
| **Braise de grouilleur** | 3 | Commun | +30 Initiative | boutique 4 brumes<br>butin : Grouilleur de braise 50 % | Il en crachait ; vous la ramassez. Chacun son métier. |
| **Brochet** | 3 | Commun | — | boutique 4 brumes<br>Pêcheur : Remous (brochet) niv. 15 | Des dents partout. Il mord l'hameçon, puis le pêcheur. |
| **Brochet centenaire** | 3 | Rare | — | Pêcheur : Remous (brochet) niv. 15, récolte rare | Il a mangé trois cannes à pêche et un pêcheur distrait. |
| **Calice toujours ruisselant** | 3 | Rare | — | **aucune** | Remis par l'Archange Raphaël au sommet de la tour. Gravé sous le pied : « Un disciple aux trente brumes garde une coupe vide pour les visiteurs. Il sait déjà ce qu'il y versera. » |
| **Carapace fumante** | 3 | Commun | +12 Vitalité | boutique 4 brumes<br>butin : Grouilleur de braise 50 % | Elle fume encore, comme son ancien propriétaire. |
| **Carte au trésor douteuse** | 3 | Peu commun | +12 Vitalité | boutique 12 brumes<br>butin : Chef de bande 48 %, Détrousseur des grands chemins 12 % | Une croix rouge, une flèche, et la mention « à peu près par là ». |
| **Cendre tiède** | 3 | Commun | +3 Force | boutique 4 brumes<br>butin : Marraine Cendrée 88 %, Cendrillon 55 %<br>« Les arbres qui brûlent » : sur Arbre calciné (50 %)<br>« Authentiques fausses reliques » : sur Cendrillon, Loup cendreux, Grouilleur de braise, Arbre calciné (50 %) | Elle tombe de l'est depuis quelques mois. Elle ne refroidit jamais tout à fait. |
| **Cortex féral** | 3 | Légendaire | +10 % Dégâts dévastateurs | butin : Lion de Juda 0 % | Une colère sainte, en conserve. |
| **Croc ardent** | 3 | Rare | +2 Dommages Flamme | boutique 35 brumes<br>butin : Loup cendreux 3 % | Le loup l'a perdu en mordant une braise. La braise a perdu aussi. |
| **Croc de lion féroce** | 3 | Rare | +9 Dommages Sacré | butin : Lion de Juda 5 % | Il ne mordait que les pécheurs. Enfin, surtout. |
| **Croc de loup des cendres** | 3 | Commun | +3 Intelligence | boutique 4 brumes<br>butin : Loup cendreux 50 % | Encore chaud. Il mord même arraché. |
| **Cœur d'ampa cristal** | 3 | Légendaire | +1 PA | butin : Grand ampa cristal 1 %, Ampa cristal 0 % | Il bat encore, au rythme d'une course. Ne le posez pas trop près de la porte. |
| **Cœur d'ampa onyx** | 3 | Légendaire | +1 PM | butin : Grand ampa onyx 1 %, Ampa onyx 0 % | Il bat encore, au rythme d'une course. Ne le posez pas trop près de la porte. |
| **Dent de troll** | 3 | Commun | +3 Intelligence | boutique 4 brumes<br>butin : Troll gastronome 88 %, Troll des ponts 55 %<br>« La recette du troll » : sur Troll des ponts, Troll gastronome (50 %) | Grosse comme un poing, jaune comme un vieux fromage. Le troll en a d'autres. |
| **Glande incandescente** | 3 | Rare | +2 Dommages Flamme | boutique 35 brumes<br>butin : Grouilleur de braise 3 % | À ne pas presser à mains nues. |
| **Hêtre centenaire** | 3 | Rare | +1 % Résistance Acier, bois | Bûcheron : Hêtre niv. 15, récolte rare | Cent ans de patience dans chaque cerne. Il se fend quand il l'a décidé. |
| **Message intercepté** | 3 | Peu commun | +3 Agilité | boutique 12 brumes<br>butin : Corbac chef espion 48 %, Corbac espion 12 %<br>« Messages interceptés » : sur Corbac espion, Corbac chef espion (40 %) | « Rapport n° 412 : RAS. Rapport n° 413 : toujours RAS. Rapport n° 414 : j'ai faim. » |
| **Minerai d'argent** | 3 | Peu commun | +3 Perception, minerai | boutique 12 brumes<br>Mineur : Argent niv. 15 | Brillant, précieux, et mortel pour les choses qui ne devraient pas exister. |
| **Nœud de braise** | 3 | Rare | +2 Dommages Flamme | boutique 35 brumes<br>butin : Arbre calciné 3 % | Le cœur de l'arbre n'a pas fini de brûler. |
| **Plume d'ampa cristal** | 3 | Rare | +1 % Dégâts dévastateurs | boutique 35 brumes<br>butin : Grand ampa cristal 60 %, Ampa cristal 25 % | Une plume cristal. Les éleveurs la reconnaissent à l'odeur, les autres à la couleur. |
| **Plume d'ampa onyx** | 3 | Rare | +1 % Dégâts spectraux | boutique 35 brumes<br>butin : Grand ampa onyx 60 %, Ampa onyx 25 % | Une plume onyx. Les éleveurs la reconnaissent à l'odeur, les autres à la couleur. |
| **Plume de corbac** | 3 | Commun | +3 Force | boutique 4 brumes<br>butin : Corbac chef espion 88 %, Corbac espion 55 % | Noire, luisante, et elle a l'air de vous écouter. |
| **Poil de crinière léonin** | 3 | Commun | +3 Dommages Sacré | butin : Lion de Juda 25 % | Doré, soyeux, et plein de puces bénites. |
| **Poil roussi** | 3 | Commun | +3 Force | boutique 4 brumes<br>butin : Loup cendreux 50 % | Sent le chien mouillé tombé dans un feu de camp. |
| **Recette de troll** | 3 | Peu commun | +3 Perception | boutique 12 brumes<br>butin : Troll gastronome 48 %, Troll des ponts 12 %<br>« Droit de passage » : sur Troll des ponts, Troll gastronome (40 %)<br>« La recette du troll » : sur Troll des ponts, Troll gastronome (35 %) | « Aventurier rôti, trois façons. » Il manque la troisième, heureusement. |
| **Sacré cœur de Raphaël** | 3 | Légendaire | +30 Soins | butin : Archange Raphaël 0 % | Un cœur qui soigne tout ce qu'il touche. |
| **Sauge** | 3 | Commun | — | boutique 4 brumes<br>Herboriste : Sauge niv. 15 | La plante des sages. Elle ne rend pas sage, mais elle sent bon. |
| **Sauge des Anciens** | 3 | Rare | — | Herboriste : Sauge niv. 15, récolte rare | Cueillie au pied d'une tour en ruine. Elle radote un peu. |
| **Seigle** | 3 | Commun | — | boutique 4 brumes<br>Agriculteur : Seigle niv. 15 | Un grain sombre qui tient au corps et à la mâchoire. |
| **Seigle ergoté** | 3 | Rare | — | Agriculteur : Seigle niv. 15, récolte rare | Taché de noir. À ne pas manger, à moins d'aimer les visions de troll dansant. |
| **Sève brûlante** | 3 | Commun | +3 Agilité | boutique 4 brumes<br>butin : Arbre calciné 50 % | Coule vite, colle fort, brûle un peu. |
| **Tunique déchirée de Raphaël** | 3 | Commun | +3 % Résistance Impie | butin : Archange Raphaël 55 % | L'Archange en a d'autres, il les fait laver au ciel. |
| **Éclat de cendre** | 3 | Rare | +1 Portée | boutique 35 brumes<br>butin : Grondin, Bélier de la Brèche 100 %<br>« Authentiques fausses reliques » : sur Loup cendreux, Grouilleur de braise, Arbre calciné (30 %) | Un fragment noir qui brûle sans flamme. Les Corrompus en ont plein le corps. |
| **Écorce calcinée** | 3 | Commun | +1 % Résistance Flamme | boutique 4 brumes<br>butin : Arbre calciné 50 % | Elle s'effrite en reproches. |
| **Anguille des galeries** | 4 | Commun | — | boutique 4 brumes<br>Pêcheur : Remous (anguille des galeries) niv. 22 | Elle glisse entre les doigts et entre les lois du Syndicat. |
| **Anguille électrique** | 4 | Rare | — | Pêcheur : Remous (anguille des galeries) niv. 22, récolte rare | Elle pique comme une ortie royale, mais en plus vexée. |
| **Bois de malorme** | 4 | Rare | +4 Intelligence, bois | boutique 35 brumes<br>Bûcheron : Malorme niv. 22 | Un orme aux feuilles d'or. Les elfes jurent qu'ils l'ont vu en premier. |
| **Chanvre** | 4 | Commun | +40 Initiative, tissu | boutique 4 brumes<br>Agriculteur : Chanvre niv. 22 | Fibre solide : cordes, licols, et sacs qui ne craquent pas. |
| **Chanvre d'acier** | 4 | Rare | +1 Portée, tissu | Agriculteur : Chanvre niv. 22, récolte rare | Une corde tressée avec ça a déjà retenu un olifant. Il s'en souvient. |
| **Cuir d'olifant** | 4 | Commun | +16 Vitalité, cuir | boutique 4 brumes<br>butin : Olifant-tour 88 %, Olifant de guerre 55 % | Épais comme un mur de Hautepierre, et presque aussi gris. |
| **Cœur de pierre** | 4 | Peu commun | +4 Intelligence | boutique 12 brumes<br>butin : Gargouille de la Grande Porte 48 %, Gargouille 12 % | Il bat une fois par heure. On ne sait pas pour qui. |
| **Invitation au bal** | 4 | Peu commun | +4 Agilité | boutique 12 brumes<br>butin : Marraine Cendrée 48 %, Cendrillon 12 %<br>« Le bal des Cendrillons » : sur Cendrillon, Marraine Cendrée (50 %) | « Bal du Souverain, minuit. Tenue cendrée exigée. Les citrouilles ne sont pas admises. » |
| **Ivoire d'olifant** | 4 | Peu commun | +40 Initiative | boutique 12 brumes<br>butin : Olifant-tour 48 %, Olifant de guerre 12 % | Un morceau de défense. On en fait des cors ; l'olifant n'a pas été consulté. |
| **Malorme ensorcelée** | 4 | Rare | +1 % Résistance Flamme, bois | Bûcheron : Malorme niv. 22, récolte rare | Ses feuilles dorées chuchotent. Ce qu'elles disent n'est pas très gentil. |
| **Obsidienne** | 4 | Rare | +4 Force, minerai | boutique 35 brumes<br>Mineur : Obsidienne niv. 22 | Verre de volcan. Elle coupe mieux que l'acier et se casse mieux que le verre. |
| **Obsidienne sanglante** | 4 | Rare | +2 Dommages Acier, minerai | Mineur : Obsidienne niv. 22, récolte rare | Un verre noir veiné de rouge. Il coupe, et il a l'air content de couper. |
| **Piment des forges** | 4 | Commun | — | boutique 4 brumes<br>Herboriste : Piment niv. 22 | Il pousse près des fours. Les forgerons s'en servent pour se réveiller. |
| **Piment du Dragon** | 4 | Rare | — | Herboriste : Piment niv. 22, récolte rare | Croqué une fois par un gobelin. On l'a retrouvé de l'autre côté de la rivière. |
| **Éclat de gargouille** | 4 | Commun | +4 Perception | boutique 4 brumes<br>butin : Gargouille de la Grande Porte 88 %, Gargouille 55 % | Un morceau de gargouille. Il grimace encore. |
| **Fragment de cendre** | 5 | Légendaire | +1 PA | boutique 250 brumes<br>butin : Le Souverain Cendré 100 % | Un éclat tiède de la couronne du Souverain Cendré. Il ne refroidit jamais. |

## Plans de forge

| Nom | Niv. | Rareté | Forge | Obtention | Description |
|---|---|---|---|---|---|
| **Plan : Anneau de cuivre** | 1 | Rare | anneau « Anneau de cuivre » : 1 Minerai de cuivre, 3 Chapeau de morille, 2 Croc de loup | boutique 35 brumes | Plan de forge : Anneau de cuivre. Il verdit le doigt, mais il porte chance. |
| **Plan : Arc de frêne** | 1 | Rare | arc « Arc de frêne » : 1 Minerai de cuivre, 1 Bois de frêne, 4 Dent de rat | boutique 35 brumes | Plan de forge : Arc de frêne. Taillé dans une branche de frêne par quelqu'un qui avait vu un arc une fois. |
| **Plan : Bâton de novice** | 1 | Rare | baton « Bâton de novice » : 1 Minerai de cuivre, 1 Bois de frêne, 4 Chapeau de morille | boutique 35 brumes | Plan de forge : Bâton de novice. Un bâton. Les apprentis jurent qu'il est magique. Il est surtout en bois. |
| **Plan : Ceinture de corde** | 1 | Rare | ceinture « Ceinture de corde » : 1 Peau de loup, 5 Glande acide | boutique 35 brumes | Plan de forge : Ceinture de corde. Tient le pantalon. Mission accomplie. |
| **Plan : Sceptre de novice** | 1 | Rare | sceptre « Sceptre de novice » : 1 Minerai de cuivre, 1 Bois de frêne, 2 Chapeau de morille, 2 Carapace de grouilleur | boutique 35 brumes | Plan de forge : Sceptre de novice. Un bâton avec un soleil en laiton au bout. Le laiton a la foi, le bâton un peu moins. |
| **Plan : Épée de fer** | 1 | Rare | epee « Épée de fer » : 1 Minerai de cuivre, 1 Bois de frêne, 4 Carapace de grouilleur | boutique 35 brumes | Plan de forge : Épée de fer. Une épée honnête. Ni légendaire, ni maudite, juste en fer. |
| **Plan : Amulette-croc** | 2 | Rare | amulette « Amulette-croc » : 1 Minerai de cuivre, 3 Carapace de grouilleur, 2 Croc de loup | boutique 35 brumes | Plan de forge : Amulette-croc. Un croc de loup au bout d'une ficelle. Très à la mode chez les bergers. |
| **Plan : Bottes de marche** | 2 | Peu commun | bottes « Bottes de marche » : 3 Peau de loup, 3 Dent de rat | récompense de « Aux armes, citoyens (surtout vous) » | Plan de forge : Bottes de marche. Usées par mille chemins, dont une bonne moitié de raccourcis ratés. |
| **Plan : Bottes de mousse** | 2 | Peu commun | bottes « Bottes de mousse » : 1 Peau de loup, 3 Croc de loup, 2 Glande acide | récompense de « Observer sans intervenir » | Plan de forge : Bottes de mousse. Douces, silencieuses, un peu humides. Les champignons poussent dessus si on ne marche pas assez. |
| **Plan : Bottes feutrées** | 2 | Peu commun | bottes « Bottes feutrées » : 1 Peau de loup, 3 Dent de rat, 2 Queue de rat | récompense de « Objectifs de productivité » | Plan de forge : Bottes feutrées. Doublées de fourrure de rat. On marche sans bruit, et sans trop se poser de questions. |
| **Plan : Clé de la grange** | 2 | Commun | objet « Clé de la grange » : 3 Paille ensorcelée, 3 Caillou de fronde, 2 Croc de loup | boutique 4 brumes | Plan de forge : la clé de la Grange du Père Fauchard. Une clé par personne, le Père Fauchard tient à ses courants d'air. |
| **Plan : Cape en peau de loup** | 3 | Rare | cape « Cape en peau de loup » : 1 Poil scintillant, 2 Dent de rat, 2 Glande acide, 1 Peau de loup, 1 Lin | boutique 35 brumes | Plan de forge : Cape en peau de loup. Le loup n'en a plus besoin. |
| **Plan : Ceinturon riveté** | 3 | Peu commun | ceinture « Ceinturon riveté » : 1 Peau de loup, 3 Glande acide, 2 Carapace de grouilleur | récompense de « Le verger de Mère Pomponne » | Plan de forge : Ceinturon riveté. Une ceinture de cuir clouté. Tient le pantalon et le moral. |
| **Plan : Casque cabossé** | 4 | Rare | coiffe « Casque cabossé » : 1 Poil scintillant, 3 Fiche de paie gobeline, 2 Aile de vampipistrelle, 1 Lin | boutique 35 brumes<br>récompense de « Inspection surprise » | Plan de forge : Casque cabossé. A appartenu à un garde de Hautepierre. Les bosses aussi. |
| **Plan : Couronne de ramure** | 4 | Peu commun | coiffe « Couronne de ramure » : 1 Poil scintillant, 3 Queue de rat, 2 Bois de cerf enchanté, 1 Lin | récompense de « Coupe rase » | Plan de forge : Couronne de ramure. Tressée dans les bois d'un cerf enchanté. Les elfes trouvent ça déplacé. |
| **Plan : Dague du Mauvais Œil** | 4 | Rare | dague « Dague du Mauvais Œil » : 1 Minerai de fer, 1 Bois de chêne, 2 Écorce vivante, 2 Caillou de fronde | boutique 35 brumes | Plan de forge : Dague du Mauvais Œil. L'œil sur la garde vous regarde. Il vous juge. Il a raison. |
| **Plan : Masse cerclée** | 4 | Rare | masse « Masse cerclée » : 1 Minerai de fer, 1 Bois de chêne, 2 Aile de vampipistrelle, 2 Fiche de paie gobeline | boutique 35 brumes | Plan de forge : Masse cerclée. Du chêne, du fer, et l'intention bien arrêtée de cabosser quelque chose. |
| **Plan : Cape d'écorce** | 5 | Peu commun | cape « Cape d'écorce » : 1 Poil scintillant, 3 Fiche de paie gobeline, 2 Caillou de fronde, 1 Lin | récompense de « Les arbres sont nerveux » | Plan de forge : Cape d'écorce. Elle pousse un peu chaque printemps. Prévoir une taille au-dessus. |
| **Plan : Cape de vampipistrelle** | 5 | Peu commun | cape « Cape de vampipistrelle » : 1 Poil scintillant, 2 Écorce vivante, 2 Caillou de fronde, 1 Peau de loup, 1 Lin | récompense de « Heures supplémentaires (non payées) » | Plan de forge : Cape de vampipistrelle. Cousue d'ailes. On ne vole pas avec, mais on a l'air de pouvoir. |
| **Plan : Chevalière du Cogneur** | 5 | Peu commun | anneau « Chevalière du Cogneur » : 1 Minerai de fer, 3 Spores grincheuses, 2 Aile de vampipistrelle | récompense de « Les ordres du raid » | Plan de forge : Chevalière du Cogneur. Un poing gravé, à l'envers pour qu'il s'imprime à l'endroit sur la joue d'en face. |
| **Plan : Chapeau d'épouvantail** | 7 | Peu commun | coiffe « Chapeau d'épouvantail » : 1 Paille ensorcelée, 2 Citrouille grimaçante, 2 Sac de rapine, 1 Queue de rat, 1 Lin | récompense de « La grève des épouvantails » | Plan de forge : Chapeau d'épouvantail. Il ne fait plus peur aux corbeaux. Aux aventuriers non plus, mais il tient chaud. |
| **Plan : Amulette-sifflet** | 11 | Peu commun | amulette « Amulette-sifflet » : 1 Minerai d'étain, 2 Copeaux de bois, 2 Sifflet de contremaître, 1 Crochet d'araignée | récompense de « Le péage de Zibeline » | Plan de forge : Amulette-sifflet. Un sifflet de contremaître porté en pendentif. Les gobelins sursautent quand vous respirez fort. |
| **Plan : Cape de soie grise** | 11 | Peu commun | cape « Cape de soie grise » : 1 Fil de brume, 2 Registre des heures, 2 Crochet d'araignée, 1 Sac de rapine, 1 Lin | récompense de « Du fil de brume » | Plan de forge : Cape de soie grise. Tissée par les tisseuses de brume. Elle colle un peu, mais elle protège du froid et des regards. |
| **Plan : Broche de la Lisière** | 12 | Peu commun | amulette « Broche de la Lisière » : 1 Minerai d'étain, 2 Médaille en chocolat, 2 Sifflet de contremaître, 1 Crochet d'araignée | récompense de « La Mère-Toile » | Plan de forge : Broche de la Lisière. Remise aux observateurs du conseil elfe. On ne l'a remise qu'une fois en trois siècles : à vous. |
| **Plan : Carte du syndicat** | 12 | Peu commun | amulette « Carte du syndicat » : 1 Minerai d'étain, 2 Sifflet de contremaître, 2 Registre des heures, 1 Crochet d'araignée | récompense de « Le Balourd des Abîmes » | Plan de forge : Carte du syndicat. Carte de délégué provisoire du Syndicat des Travailleurs de Crasse-Roc. Donne droit à une pause par décennie. |
| **Plan : Écharpe du Héros de Brumerive** | 12 | Peu commun | cape « Écharpe du Héros de Brumerive » : 1 Soie de la Mère-Toile, 2 Sac de rapine, 2 Gnôle de raid, 1 Médaille en chocolat, 1 Lin | récompense de « La palissade de Krasbouk » | Plan de forge : Écharpe du Héros de Brumerive. Brodée « Au héros de Brumerive » par le bourgmestre, qui en a commandé une pour lui aussi. Par précaution. |
| **Plan : Amulette chantante** | 14 | Peu commun | amulette « Amulette chantante » : 1 Minerai d'étain, 2 Médaille en chocolat, 2 Crochet d'araignée, 1 Carte au trésor douteuse | récompense de « Notes d'observatrice » | Plan de forge : Amulette chantante. Étain chantant et if funèbre : elle fredonne des airs d'enterrement, juste assez faux. |
| **Plan : Bottes de grand chemin** | 14 | Peu commun | bottes « Bottes de grand chemin » : 1 Aile de vampipistrelle, 2 Sifflet de contremaître, 2 Carte au trésor douteuse, 1 Bourse vide | récompense de « Le tampon officiel » | Plan de forge : Bottes de grand chemin. Elles connaissent toutes les routes, et surtout tous les fossés pour se cacher. |
| **Plan : Cape de loup cendreux** | 15 | Peu commun | cape « Cape de loup cendreux » : 1 Soie de la Mère-Toile, 2 Sifflet de contremaître, 2 Carte au trésor douteuse, 1 Bourse vide, 1 Lin | récompense de « Le convoi de Brokk » | Plan de forge : Cape de loup cendreux. Elle sent le brûlé et ne sèche jamais vraiment. Le loup non plus, d'ailleurs. |
| **Plan : Ceinture de troll** | 16 | Peu commun | ceinture « Ceinture de troll » : 1 Aile de vampipistrelle, 3 Carte au trésor douteuse, 2 Cendre tiède | récompense de « Droit de passage » | Plan de forge : Ceinture de troll. Une corde de pont, nouée deux fois. Elle fait trois fois votre tour de taille. |
| **Plan : Heaume d'argent** | 20 | Peu commun | coiffe « Heaume d'argent » : 3 Plume de corbac, 2 Carte au trésor douteuse, 1 Crochet d'araignée, 1 Lin | récompense de « Messages interceptés » | Plan de forge : Heaume d'argent. Le casque des officiers de Hautepierre. Les miliciens le saluent par réflexe. |
| **Plan : Ceinture d'écorce calcinée** | 21 | Peu commun | ceinture « Ceinture d'écorce calcinée » : 1 Aile de vampipistrelle, 2 Carte au trésor douteuse, 2 Plume de corbac, 1 Dent de troll | récompense de « Les arbres qui brûlent » | Plan de forge : Ceinture d'écorce calcinée. Elle craque à chaque pas et laisse un peu de cendre partout. Les aubergistes vous détestent. |
| **Plan : Brassard du délégué** | 23 | Peu commun | amulette « Brassard du délégué » : 1 Obsidienne, 2 Message intercepté, 2 Éclat de gargouille, 1 Crochet d'araignée | récompense de « Le registre des sacrifiés » | Plan de forge : Brassard du délégué. Brassard rouge du Syndicat des Travailleurs de Crasse-Roc, section « préavis contre le Souverain lui-même ». |
| **Plan : Insigne de la Vieille Garde** | 23 | Peu commun | amulette « Insigne de la Vieille Garde » : 1 Obsidienne, 2 Plume de corbac, 2 Carte au trésor douteuse, 1 Crochet d'araignée | récompense de « La vieille garde » | Plan de forge : Insigne de la Vieille Garde. Remis par un fantôme qui monte la garde depuis trois cents ans. Il ne l'a jamais quitté : il ne savait pas qu'on pouvait. |
| **Plan : Feuille d'argent de l'ambassade** | 25 | Peu commun | anneau « Feuille d'argent de l'ambassade » : 1 Obsidienne, 2 Cœur de pierre, 2 Invitation au bal, 1 Crochet d'araignée | récompense de « Le bal des Cendrillons » | Plan de forge : Feuille d'argent de l'ambassade. Le sceau de l'ambassade elfe. On ne la remet qu'aux observateurs qui ont fini par intervenir. |
| **Plan : Cape en cuir d'olifant** | 28 | Peu commun | cape « Cape en cuir d'olifant » : 3 Plume de corbac, 2 Cuir d'olifant, 1 Crochet d'araignée, 1 Chanvre | récompense de « Le Conseil des Peuples Libres » | Plan de forge : Cape en cuir d'olifant. Lourde, raide, increvable. On a l'air d'une tente, mais d'une tente blindée. |
| **Plan : Éclat de l'Aube** | 30 | Peu commun | anneau « Éclat de l'Aube » : 1 Obsidienne, 1 Cuir d'olifant, 1 Plume de corbac, 1 Cœur de pierre, 1 Éclat de gargouille, 1 Invitation au bal | récompense de « La Brèche » | Plan de forge : Éclat de l'Aube. Un éclat de lumière tombé de la Brèche quand Grondin s'est effondré. Il brille comme une Relique. Ce n'en est pas une. Pas encore. |

## Objets de quête

| Nom | Niv. | Rareté | Forge | Obtention | Description |
|---|---|---|---|---|---|
| **Clé céleste** | 1 | Rare | — | butin : Cupidon 100 % | Saint Pierrot la réclame pour ouvrir la Tour céleste. Cupidon en a toujours une sur lui. |
| **Ragot de limace** | 1 | Commun | — | « Premier ragot » : sur Limace gourmande (50 %) | Ce que disaient les limaces. C'est méchant, et un peu gluant. |
| **Votre os manquant** | 1 | Commun | — | « Appel du matin » : sur Os errant (50 %) | Un os à vous. Vous le reconnaissez à sa forme, et au fait qu'il vous manque. |
| **Panier de pommes** | 6 | Commun | — | « Le verger de Mère Pomponne » : sur Gobelin pillard, Pillard émérite (40 %) | Les pommes de Mère Pomponne, reprises une à une aux pillards. Il en manque une : la plus belle. |
| **Laissez-passer de Hautepierre** | 12 | Rare | — | récompense de « La palissade de Krasbouk » | Signé du bourgmestre Pansu, contresigné par personne. À présenter au bureau des laissez-passer, qui exige un laissez-passer pour y entrer. |
| **Caisse de minerai** | 14 | Commun | — | « Le convoi de Brokk » : sur Loup cendreux, Détrousseur des grands chemins, Chef de bande (40 %) | Du minerai pour les forges du Souverain. Sur le couvercle : « colliers, modèle gobelin, taille unique ». |
| **Malle de l'ambassadrice** | 14 | Peu commun | — | « Notes d'observatrice » : sur Détrousseur des grands chemins, Chef de bande (30 %) | Les bagages d'Ilyndra Tel'Hautaine : trois robes, deux siècles de correspondance et un herbier de feuilles qu'elle trouve vulgaires. |
| **Tampon officiel** | 14 | Peu commun | — | « Le tampon officiel » : sur Détrousseur des grands chemins, Chef de bande (30 %) | Le tampon de l'Intendance. Sans lui, aucun laissez-passer n'est valable. Avec lui, non plus, mais c'est plus joli. |
| **Liste du Héraut** | 23 | Rare | — | « Le registre des sacrifiés » : sur Gargouille, Gargouille de la Grande Porte (30 %) | La liste du Héraut Cendré. Première ligne : « Gobelins (rubrique consommables) ». |

## Panoplies

| Panoplie | Orientation | Pièces | Bonus par nombre de pièces |
|---|---|---|---|
| **Panoplie du Bedeau Zélé** | sacre | Coiffe du Bedeau Zélé, Cape du Bedeau Zélé, Amulette du Bedeau Zélé, Anneau du Bedeau Zélé, Ceinture du Bedeau Zélé, Bottes du Bedeau Zélé, Masse du Bedeau Zélé | 2 pièces : Force +8, Intelligence +8<br>3 pièces : Force +15, Intelligence +15, Dommages +3<br>4 pièces : Force +23, Intelligence +23, Dommages +6, Vitalité +30<br>5 pièces : Force +30, Intelligence +30, Dommages +9, Vitalité +45, Portée +1<br>6 pièces : Force +40, Intelligence +40, Dommages +12, Vitalité +60, PM +1, Portée +1<br>7 pièces : Force +50, Intelligence +50, Dommages +15, Vitalité +80, PA +1, PM +1, Portée +1 |
| **Panoplie du Bonhomme de Neige** | givre | Coiffe du Bonhomme de Neige, Cape du Bonhomme de Neige, Amulette du Bonhomme de Neige, Anneau du Bonhomme de Neige, Ceinture du Bonhomme de Neige, Bottes du Bonhomme de Neige | 2 pièces : Perception +10<br>3 pièces : Perception +20, Dommages +2<br>4 pièces : Perception +30, Dommages +4, Vitalité +20<br>5 pièces : Perception +40, Dommages +6, Vitalité +30<br>6 pièces : Perception +50, Dommages +8, Vitalité +40, PA +1 |
| **Panoplie du Chat Noir** | impie | Coiffe du Chat Noir, Cape du Chat Noir, Amulette du Chat Noir, Anneau du Chat Noir, Ceinture du Chat Noir, Bottes du Chat Noir, Dague du Chat Noir | 2 pièces : Agilité +8, Perception +8<br>3 pièces : Agilité +15, Perception +15, Dommages +3<br>4 pièces : Agilité +23, Perception +23, Dommages +6, Vitalité +30<br>5 pièces : Agilité +30, Perception +30, Dommages +9, Vitalité +45, Portée +1<br>6 pièces : Agilité +40, Perception +40, Dommages +12, Vitalité +60, PM +1, Portée +1<br>7 pièces : Agilité +50, Perception +50, Dommages +15, Vitalité +80, PA +1, PM +1, Portée +1 |
| **Panoplie du Coup de Vent** | tempete | Coiffe du Coup de Vent, Cape du Coup de Vent, Amulette du Coup de Vent, Anneau du Coup de Vent, Ceinture du Coup de Vent, Bottes du Coup de Vent, Arc du Coup de Vent | 2 pièces : Agilité +15<br>3 pièces : Agilité +30, Dommages +3<br>4 pièces : Agilité +45, Dommages +6, Vitalité +30<br>5 pièces : Agilité +60, Dommages +9, Vitalité +45, Portée +1<br>6 pièces : Agilité +80, Dommages +12, Vitalité +60, PM +1, Portée +1<br>7 pièces : Agilité +100, Dommages +15, Vitalité +80, PA +1, PM +1, Portée +1 |
| **Panoplie du Courant d'Air** | tempete | Coiffe du Courant d'Air, Cape du Courant d'Air, Amulette du Courant d'Air, Anneau du Courant d'Air, Ceinture du Courant d'Air, Bottes du Courant d'Air | 2 pièces : Agilité +10<br>3 pièces : Agilité +20, Dommages +2<br>4 pièces : Agilité +30, Dommages +4, Vitalité +20<br>5 pièces : Agilité +40, Dommages +6, Vitalité +30<br>6 pièces : Agilité +50, Dommages +8, Vitalité +40, PA +1 |
| **Panoplie du Dragon Retraité** | flamme | Coiffe du Dragon Retraité, Cape du Dragon Retraité, Amulette du Dragon Retraité, Anneau du Dragon Retraité, Ceinture du Dragon Retraité, Bottes du Dragon Retraité, Sceptre du Dragon Retraité | 2 pièces : Intelligence +30<br>3 pièces : Intelligence +60, Dommages +5<br>4 pièces : Intelligence +90, Dommages +10, Vitalité +60<br>5 pièces : Intelligence +120, Dommages +15, Vitalité +90, Portée +1<br>6 pièces : Intelligence +160, Dommages +20, Vitalité +120, PA +1, PM +1, Portée +1<br>7 pièces : Intelligence +200, Dommages +25, Vitalité +160, PA +2, PM +1, Portée +2 |
| **Panoplie de l'Enclume Rancunière** | acier | Coiffe de l'Enclume Rancunière, Cape de l'Enclume Rancunière, Amulette de l'Enclume Rancunière, Anneau de l'Enclume Rancunière, Ceinture de l'Enclume Rancunière, Bottes de l'Enclume Rancunière, Marteau de l'Enclume Rancunière | 2 pièces : Force +15<br>3 pièces : Force +30, Dommages +3<br>4 pièces : Force +45, Dommages +6, Vitalité +30<br>5 pièces : Force +60, Dommages +9, Vitalité +45, Portée +1<br>6 pièces : Force +80, Dommages +12, Vitalité +60, PM +1, Portée +1<br>7 pièces : Force +100, Dommages +15, Vitalité +80, PA +1, PM +1, Portée +1 |
| **Panoplie de l'Enfant de Chœur** | sacre | Coiffe de l'Enfant de Chœur, Cape de l'Enfant de Chœur, Amulette de l'Enfant de Chœur, Anneau de l'Enfant de Chœur, Ceinture de l'Enfant de Chœur, Bottes de l'Enfant de Chœur | 2 pièces : Force +5, Intelligence +5<br>3 pièces : Force +10, Intelligence +10, Dommages +2<br>4 pièces : Force +15, Intelligence +15, Dommages +4, Vitalité +20<br>5 pièces : Force +20, Intelligence +20, Dommages +6, Vitalité +30<br>6 pièces : Force +25, Intelligence +25, Dommages +8, Vitalité +40, PA +1 |
| **Panoplie du Forgeron Hargneux** | acier | Coiffe du Forgeron Hargneux, Cape du Forgeron Hargneux, Amulette du Forgeron Hargneux, Anneau du Forgeron Hargneux, Ceinture du Forgeron Hargneux, Bottes du Forgeron Hargneux | 2 pièces : Force +10<br>3 pièces : Force +20, Dommages +2<br>4 pièces : Force +30, Dommages +4, Vitalité +20<br>5 pièces : Force +40, Dommages +6, Vitalité +30<br>6 pièces : Force +50, Dommages +8, Vitalité +40, PA +1 |
| **Panoplie du Fouineur** | Prospection | Coiffe du Fouineur, Amulette du Fouineur, Cape du Fouineur | 2 pièces : Prospection +20<br>3 pièces : Prospection +50, Perception +10 |
| **Panoplie de l'Hiver Qui Vient** | givre | Coiffe de l'Hiver Qui Vient, Cape de l'Hiver Qui Vient, Amulette de l'Hiver Qui Vient, Anneau de l'Hiver Qui Vient, Ceinture de l'Hiver Qui Vient, Bottes de l'Hiver Qui Vient, Bâton de l'Hiver Qui Vient | 2 pièces : Perception +30<br>3 pièces : Perception +60, Dommages +5<br>4 pièces : Perception +90, Dommages +10, Vitalité +60<br>5 pièces : Perception +120, Dommages +15, Vitalité +90, Portée +1<br>6 pièces : Perception +160, Dommages +20, Vitalité +120, PA +1, PM +1, Portée +1<br>7 pièces : Perception +200, Dommages +25, Vitalité +160, PA +2, PM +1, Portée +2 |
| **Panoplie de l'Inquisiteur Bienveillant** | sacre | Coiffe de l'Inquisiteur Bienveillant, Cape de l'Inquisiteur Bienveillant, Amulette de l'Inquisiteur Bienveillant, Anneau de l'Inquisiteur Bienveillant, Ceinture de l'Inquisiteur Bienveillant, Bottes de l'Inquisiteur Bienveillant, Masse de l'Inquisiteur Bienveillant | 2 pièces : Force +15, Intelligence +15<br>3 pièces : Force +30, Intelligence +30, Dommages +5<br>4 pièces : Force +45, Intelligence +45, Dommages +10, Vitalité +60<br>5 pièces : Force +60, Intelligence +60, Dommages +15, Vitalité +90, Portée +1<br>6 pièces : Force +80, Intelligence +80, Dommages +20, Vitalité +120, PA +1, PM +1, Portée +1<br>7 pièces : Force +100, Intelligence +100, Dommages +25, Vitalité +160, PA +2, PM +1, Portée +2 |
| **Panoplie du Mauvais Œil** | impie | Coiffe du Mauvais Œil, Cape du Mauvais Œil, Amulette du Mauvais Œil, Anneau du Mauvais Œil, Ceinture du Mauvais Œil, Bottes du Mauvais Œil | 2 pièces : Agilité +5, Perception +5<br>3 pièces : Agilité +10, Perception +10, Dommages +2<br>4 pièces : Agilité +15, Perception +15, Dommages +4, Vitalité +20<br>5 pièces : Agilité +20, Perception +20, Dommages +6, Vitalité +30<br>6 pièces : Agilité +25, Perception +25, Dommages +8, Vitalité +40, PA +1 |
| **Panoplie du Porte-Malheur** | impie | Coiffe du Porte-Malheur, Cape du Porte-Malheur, Amulette du Porte-Malheur, Anneau du Porte-Malheur, Ceinture du Porte-Malheur, Bottes du Porte-Malheur, Dague du Porte-Malheur | 2 pièces : Agilité +15, Perception +15<br>3 pièces : Agilité +30, Perception +30, Dommages +5<br>4 pièces : Agilité +45, Perception +45, Dommages +10, Vitalité +60<br>5 pièces : Agilité +60, Perception +60, Dommages +15, Vitalité +90, Portée +1<br>6 pièces : Agilité +80, Perception +80, Dommages +20, Vitalité +120, PA +1, PM +1, Portée +1<br>7 pièces : Agilité +100, Perception +100, Dommages +25, Vitalité +160, PA +2, PM +1, Portée +2 |
| **Panoplie du Pressé** | Initiative et Dommages | Anneau du Pressé, Bottes du Pressé, Ceinture du Pressé | 2 pièces : Initiative +20, Dommages +2<br>3 pièces : Initiative +50, Dommages +5 |
| **Panoplie du Pyromane Récidiviste** | flamme | Coiffe du Pyromane Récidiviste, Cape du Pyromane Récidiviste, Amulette du Pyromane Récidiviste, Anneau du Pyromane Récidiviste, Ceinture du Pyromane Récidiviste, Bottes du Pyromane Récidiviste, Sceptre du Pyromane Récidiviste | 2 pièces : Intelligence +15<br>3 pièces : Intelligence +30, Dommages +3<br>4 pièces : Intelligence +45, Dommages +6, Vitalité +30<br>5 pièces : Intelligence +60, Dommages +9, Vitalité +45, Portée +1<br>6 pièces : Intelligence +80, Dommages +12, Vitalité +60, PM +1, Portée +1<br>7 pièces : Intelligence +100, Dommages +15, Vitalité +80, PA +1, PM +1, Portée +1 |
| **Panoplie du Pyromane Repenti** | flamme | Coiffe du Pyromane Repenti, Cape du Pyromane Repenti, Amulette du Pyromane Repenti, Anneau du Pyromane Repenti, Ceinture du Pyromane Repenti, Bottes du Pyromane Repenti | 2 pièces : Intelligence +10<br>3 pièces : Intelligence +20, Dommages +2<br>4 pièces : Intelligence +30, Dommages +4, Vitalité +20<br>5 pièces : Intelligence +40, Dommages +6, Vitalité +30<br>6 pièces : Intelligence +50, Dommages +8, Vitalité +40, PA +1 |
| **Panoplie du Seigneur des Enclumes** | acier | Coiffe du Seigneur des Enclumes, Cape du Seigneur des Enclumes, Amulette du Seigneur des Enclumes, Anneau du Seigneur des Enclumes, Ceinture du Seigneur des Enclumes, Bottes du Seigneur des Enclumes, Marteau du Seigneur des Enclumes | 2 pièces : Force +30<br>3 pièces : Force +60, Dommages +5<br>4 pièces : Force +90, Dommages +10, Vitalité +60<br>5 pièces : Force +120, Dommages +15, Vitalité +90, Portée +1<br>6 pièces : Force +160, Dommages +20, Vitalité +120, PA +1, PM +1, Portée +1<br>7 pièces : Force +200, Dommages +25, Vitalité +160, PA +2, PM +1, Portée +2 |
| **Panoplie de la Tornade Mal Lunée** | tempete | Coiffe de la Tornade Mal Lunée, Cape de la Tornade Mal Lunée, Amulette de la Tornade Mal Lunée, Anneau de la Tornade Mal Lunée, Ceinture de la Tornade Mal Lunée, Bottes de la Tornade Mal Lunée, Arc de la Tornade Mal Lunée | 2 pièces : Agilité +30<br>3 pièces : Agilité +60, Dommages +5<br>4 pièces : Agilité +90, Dommages +10, Vitalité +60<br>5 pièces : Agilité +120, Dommages +15, Vitalité +90, Portée +1<br>6 pièces : Agilité +160, Dommages +20, Vitalité +120, PA +1, PM +1, Portée +1<br>7 pièces : Agilité +200, Dommages +25, Vitalité +160, PA +2, PM +1, Portée +2 |
| **Panoplie du Yéti Frileux** | givre | Coiffe du Yéti Frileux, Cape du Yéti Frileux, Amulette du Yéti Frileux, Anneau du Yéti Frileux, Ceinture du Yéti Frileux, Bottes du Yéti Frileux, Bâton du Yéti Frileux | 2 pièces : Perception +15<br>3 pièces : Perception +30, Dommages +3<br>4 pièces : Perception +45, Dommages +6, Vitalité +30<br>5 pièces : Perception +60, Dommages +9, Vitalité +45, Portée +1<br>6 pièces : Perception +80, Dommages +12, Vitalité +60, PM +1, Portée +1<br>7 pièces : Perception +100, Dommages +15, Vitalité +80, PA +1, PM +1, Portée +1 |

## Éléments des dégâts

Part de chaque élément dans les dégâts moyens des monstres (chacun compte pour un, dans
chaque zone où il vit). Règle : un élément dominant par zone, sans dépasser 60 % d'une zone
ni 35 % du jeu entier, pour qu'aucune résistance unique ne suffise.

| Zone | Monstres | Répartition |
|---|---|---|
| Brumerive (humains) | 26 | Tempête 48 %, Acier 46 %, Flamme 6 % |
| Crasse-Roc (gobelins) | 26 | Flamme 38 %, Acier 28 %, Impie 20 %, Givre 7 %, Sacré 4 %, Tempête 3 % |
| Sylvebrume (elfes) | 26 | Givre 45 %, Acier 31 %, Tempête 13 %, Flamme 11 % |
| Hautepierre | 16 | Acier 30 %, Flamme 27 %, Givre 18 %, Tempête 15 %, Impie 9 % |
| La Cendre | 1 | Flamme 100 % |
| Ailleurs | 101 | Acier 33 %, Tempête 23 %, Givre 18 %, Flamme 17 %, Impie 6 %, Sacré 4 % |
| **Jeu entier** | 115 | Acier 33 %, Tempête 21 %, Flamme 19 %, Givre 17 %, Impie 6 %, Sacré 3 % |

## Monstres

Chaque monstre a un palier (1 à 5, sa menace) et des stats fixes (plus de niveau depuis le
11/11/2026). Les élites apparaissent seules toutes les 5 à 6 minutes
sur une carte de leur famille (une à la fois, butin augmenté avec l'ancienneté).

### Brumerive (humains)

#### Agneau géant *(famille)*

*Un « agneau » de la taille d'un cheval. Il veut jouer. Vous ne voulez pas.*

- **Palier** : 1 ; **5 PA, 4 PM** ; IA basique
- **Résistances** : Acier +15 %, Flamme -10 %
- **Sorts** : Coup de tête, Bêlement
- **Butin** : Laine d'agneau géant 60 % (×1–2), Sabot d'agneau 15 % ; **brumes** 1–4
- **Où le trouver** : Seuil des Géants (`brumerive_-1_0`, 3 groupes, dont 2 au hasard) · Bergerie trop basse (`brumerive_-1_1`, 2 groupes, dont 1 au hasard) · Corniche aux Moutons (`brumerive_-2_0`, 3 groupes, dont 1 au hasard) · Terrain 1 (`chasse_agneau_geant_1`, 3 groupes) · Terrain 2 (`chasse_agneau_geant_2`, 3 groupes) · Terrain 3 (`chasse_agneau_geant_3`, 3 groupes) · Terrain 4 (`chasse_agneau_geant_4`, 3 groupes) · Repaire de Agneau-Montagne (`chasse_agneau_geant_boss`, 1 groupe)

| PV | Init. | XP | Force |
|---|---|---|---|
| 20 | 65 | 14 | 4 |

#### Agneau-Montagne *(élite de la famille Agneau géant)*

*On l'a d'abord pris pour une colline. Puis la colline a bêlé.*

- **Palier** : 1 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Acier +20 %, Flamme -5 %
- **Sorts** : Coup de tête, Bêlement, Coup de corne
- **Butin** : Laine d'agneau géant 90 % (×2–4), Sabot d'agneau 60 % (×1–2) ; **brumes** 5–12
- **Où le trouver** : Seuil des Géants (`brumerive_-1_0`, apparition spontanée) · Bergerie trop basse (`brumerive_-1_1`, apparition spontanée) · Corniche aux Moutons (`brumerive_-2_0`, apparition spontanée) · Terrain 1 (`chasse_agneau_geant_1`, apparition spontanée) · Terrain 2 (`chasse_agneau_geant_2`, apparition spontanée) · Terrain 3 (`chasse_agneau_geant_3`, apparition spontanée) · Terrain 4 (`chasse_agneau_geant_4`, apparition spontanée) · Repaire de Agneau-Montagne (`chasse_agneau_geant_boss`, apparition spontanée)

| PV | Init. | XP | Force |
|---|---|---|---|
| 42 | 85 | 40 | 10 |

#### Apprenti mineur *(famille)*

*Nain en stage non payé. Il se rattrape en facturant les autres.*

- **Palier** : 1 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Tempête +15 %, Acier +5 %, Givre -15 %
- **Sorts** : Coup de pioche, Lancer de lampe, Facture
- **Butin** : Mèche de lampe 55 % (×1–2), Carnet de factures 15 % ; **brumes** 3–8
- **Où le trouver** : Galerie des Péages (`brumerive_1_-2`, 3 groupes, dont 2 au hasard) · Front de taille (`brumerive_1_-3`, 1 groupe) · Terril aux Taupes (`brumerive_2_-1`, 3 groupes, dont 1 au hasard) · Monte-charges (`brumerive_2_-2`, 2 groupes, dont 2 au hasard) · Terrain 1 (`chasse_apprenti_mineur_1`, 3 groupes) · Terrain 2 (`chasse_apprenti_mineur_2`, 3 groupes) · Terrain 3 (`chasse_apprenti_mineur_3`, 3 groupes) · Terrain 4 (`chasse_apprenti_mineur_4`, 3 groupes) · Repaire de Contrôleur des Poids et Mesures (`chasse_apprenti_mineur_boss`, 1 groupe)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 24 | 80 | 30 | 4 | 8 |

#### Contrôleur des Poids et Mesures *(élite de la famille Apprenti mineur)*

*Il vérifie tout. Il a trouvé que vous pesiez trop lourd. Amende.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA soutien
- **Résistances** : Tempête +20 %, Acier +10 %, Givre -10 %
- **Sorts** : Lancer de lampe, Facture groupée, Pesée, Coup de pioche
- **Butin** : Mèche de lampe 90 % (×2–4), Carnet de factures 60 % (×1–2) ; **brumes** 12–26
- **Où le trouver** : Galerie des Péages (`brumerive_1_-2`, apparition spontanée) · Front de taille (`brumerive_1_-3`, apparition spontanée) · Terril aux Taupes (`brumerive_2_-1`, apparition spontanée) · Monte-charges (`brumerive_2_-2`, apparition spontanée) · Terrain 1 (`chasse_apprenti_mineur_1`, apparition spontanée) · Terrain 2 (`chasse_apprenti_mineur_2`, apparition spontanée) · Terrain 3 (`chasse_apprenti_mineur_3`, apparition spontanée) · Terrain 4 (`chasse_apprenti_mineur_4`, apparition spontanée) · Repaire de Contrôleur des Poids et Mesures (`chasse_apprenti_mineur_boss`, apparition spontanée)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 80 | 110 | 150 | 10 | 22 |

#### Bélier des cimes *(famille)*

*Il se frotte aux nuages d'orage pour charger sa laine. Il charge, d'ailleurs.*

- **Palier** : 1 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Tempête +20 %, Givre -15 %
- **Sorts** : Charge laineuse, Coup de corne, Toison électrique
- **Butin** : Toison crépitante 55 % (×1–2), Corne spiralée 15 % ; **brumes** 3–8
- **Où le trouver** : Bergerie trop basse (`brumerive_-1_1`, 3 groupes, dont 2 au hasard) · Col des Bourrasques (`brumerive_-1_2`, 1 groupe) · Corniche aux Moutons (`brumerive_-2_0`, 3 groupes, dont 1 au hasard) · Falaise du Vent (`brumerive_-2_1`, 2 groupes, dont 2 au hasard) · Terrain 1 (`chasse_belier_des_cimes_1`, 3 groupes) · Terrain 2 (`chasse_belier_des_cimes_2`, 3 groupes) · Terrain 3 (`chasse_belier_des_cimes_3`, 3 groupes) · Terrain 4 (`chasse_belier_des_cimes_4`, 3 groupes) · Repaire de Grand Bélier Corne-de-Brume (`chasse_belier_des_cimes_boss`, 1 groupe)

| PV | Init. | XP | Agi. |
|---|---|---|---|
| 30 | 80 | 30 | 8 |

#### Grand Bélier Corne-de-Brume *(élite de la famille Bélier des cimes)*

*Ses cornes percent la brume. Et le reste.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Tempête +25 %, Acier +10 %, Givre -10 %
- **Sorts** : Charge laineuse, Coup de corne, Toison électrique, Bêlement
- **Butin** : Toison crépitante 90 % (×2–4), Corne spiralée 60 % (×1–2) ; **brumes** 12–26
- **Où le trouver** : Bergerie trop basse (`brumerive_-1_1`, apparition spontanée) · Col des Bourrasques (`brumerive_-1_2`, apparition spontanée) · Corniche aux Moutons (`brumerive_-2_0`, apparition spontanée) · Falaise du Vent (`brumerive_-2_1`, apparition spontanée) · Terrain 1 (`chasse_belier_des_cimes_1`, apparition spontanée) · Terrain 2 (`chasse_belier_des_cimes_2`, apparition spontanée) · Terrain 3 (`chasse_belier_des_cimes_3`, apparition spontanée) · Terrain 4 (`chasse_belier_des_cimes_4`, apparition spontanée) · Repaire de Grand Bélier Corne-de-Brume (`chasse_belier_des_cimes_boss`, apparition spontanée)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 85 | 105 | 150 | 8 | 22 |

#### Gobelin frondeur *(famille)*

*Éclaireur des raids gobelins. Ne s'approche jamais : ce n'est pas dans sa fiche de poste.*

- **Palier** : 1 ; **6 PA, 3 PM** ; IA distance
- **Résistances** : Acier -5 %, Tempête +5 %
- **Sorts** : Coup de fronde
- **Butin** : Caillou de fronde 60 % (×1–3), Fiche de paie gobeline 15 %, Anneau du Courant d'Air 2 %, Ceinture du Courant d'Air 2 %, Bottes du Courant d'Air 2 % ; **brumes** 5–12
- **Où le trouver** : Champs de l'est (`brumerive_1_0`, 3 groupes, dont 2 au hasard) · Moulin de Tournevent (`brumerive_1_1`, 4 groupes, dont 2 au hasard) · Verger des Pommeaux (`brumerive_2_0`, 2 groupes, dont 1 au hasard) · Camp du raid (`brumerive_2_2`, 1 groupe) · Palissade de Krasbouk (`brumerive_3_2`, 1 groupe, dont 1 réapparition 45–60 s) · Terrain 1 (`chasse_gobelin_frondeur_1`, 3 groupes) · Terrain 2 (`chasse_gobelin_frondeur_2`, 3 groupes) · Terrain 3 (`chasse_gobelin_frondeur_3`, 3 groupes) · Terrain 4 (`chasse_gobelin_frondeur_4`, 3 groupes) · Repaire de Frondeur vétéran (`chasse_gobelin_frondeur_boss`, 1 groupe)

| PV | Init. | XP |
|---|---|---|
| 22 | 90 | 35 |

#### Frondeur vétéran *(élite de la famille Gobelin frondeur)*

*Vingt ans de fronde au service du Souverain Cendré. Il attend toujours sa médaille.*

- **Palier** : 2 ; **8 PA, 3 PM** ; IA distance
- **Résistances** : Tempête +15 %
- **Sorts** : Coup de fronde, Pluie de cailloux, Chausse-trape
- **Butin** : Caillou de fronde 90 % (×2–5), Fiche de paie gobeline 50 %, Anneau du Courant d'Air 6 %, Ceinture du Courant d'Air 6 %, Bottes du Courant d'Air 6 % ; **brumes** 15–35
- **Où le trouver** : Champs de l'est (`brumerive_1_0`, apparition spontanée) · Moulin de Tournevent (`brumerive_1_1`, apparition spontanée) · Verger des Pommeaux (`brumerive_2_0`, apparition spontanée) · Camp du raid (`brumerive_2_2`, apparition spontanée) · Palissade de Krasbouk (`brumerive_3_2`, apparition spontanée) · Terrain 1 (`chasse_gobelin_frondeur_1`, apparition spontanée) · Terrain 2 (`chasse_gobelin_frondeur_2`, apparition spontanée) · Terrain 3 (`chasse_gobelin_frondeur_3`, apparition spontanée) · Terrain 4 (`chasse_gobelin_frondeur_4`, apparition spontanée) · Repaire de Frondeur vétéran (`chasse_gobelin_frondeur_boss`, apparition spontanée)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 60 | 120 | 140 | 25 | 25 |

#### Loup des collines *(famille)*

*Affamé en permanence. Considère les aventuriers comme un en-cas.*

- **Palier** : 1 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Flamme -10 %, Givre +10 %
- **Sorts** : Morsure
- **Butin** : Croc de loup 50 % (×1–2), Peau de loup 30 %, Anneau du Mauvais Œil 2 %, Ceinture du Mauvais Œil 2 %, Bottes du Mauvais Œil 2 % ; **brumes** 2–6
- **Où le trouver** : Place du village (`brumerive_0_0`, 3 groupes, dont 2 au hasard) · Rives de la Brume (`brumerive_0_1`, 3 groupes, dont 2 au hasard) · Champs de l'est (`brumerive_1_0`, 2 groupes, dont 1 au hasard) · Moulin de Tournevent (`brumerive_1_1`, 1 groupe) · Palissade de Krasbouk (`brumerive_3_2`, 1 groupe, dont 1 après Krasbouk, Chef de Raid (syndiqué)) · Terrain 1 (`chasse_loup_des_collines_1`, 3 groupes) · Terrain 2 (`chasse_loup_des_collines_2`, 3 groupes) · Terrain 3 (`chasse_loup_des_collines_3`, 3 groupes) · Terrain 4 (`chasse_loup_des_collines_4`, 3 groupes) · Repaire de Loup alpha (`chasse_loup_des_collines_boss`, 1 groupe) · Grenier (`grange_grenier`, 1 groupe)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 22 | 105 | 23 | 4 | 4 |

#### Loup alpha *(élite de la famille Loup des collines)*

*Le chef de meute. Il ne chasse plus lui-même : il supervise, et il goûte.*

- **Palier** : 2 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Acier +5 %, Flamme -5 %, Givre +15 %, Tempête +10 %
- **Sorts** : Morsure, Croc sanglant
- **Butin** : Croc de loup 90 % (×2–4), Peau de loup 70 % (×1–2), Anneau du Mauvais Œil 6 %, Ceinture du Mauvais Œil 6 %, Bottes du Mauvais Œil 6 % ; **brumes** 10–25
- **Où le trouver** : Place du village (`brumerive_0_0`, apparition spontanée) · Rives de la Brume (`brumerive_0_1`, apparition spontanée) · Champs de l'est (`brumerive_1_0`, apparition spontanée) · Moulin de Tournevent (`brumerive_1_1`, apparition spontanée) · Palissade de Krasbouk (`brumerive_3_2`, apparition spontanée) · Terrain 1 (`chasse_loup_des_collines_1`, apparition spontanée) · Terrain 2 (`chasse_loup_des_collines_2`, apparition spontanée) · Terrain 3 (`chasse_loup_des_collines_3`, apparition spontanée) · Terrain 4 (`chasse_loup_des_collines_4`, apparition spontanée) · Repaire de Loup alpha (`chasse_loup_des_collines_boss`, apparition spontanée) · Grenier (`grange_grenier`, apparition spontanée)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 70 | 150 | 110 | 20 | 20 |

#### Taupe-pioche *(famille)*

*Une taupe qui creuse plus vite que les nains. Ils lui facturent la différence.*

- **Palier** : 1 ; **5 PA, 4 PM** ; IA basique
- **Résistances** : Acier +15 %, Tempête -10 %
- **Sorts** : Griffe-pioche, Galerie
- **Butin** : Griffe de taupe 60 % (×1–2), Velours de taupe 15 % ; **brumes** 1–4
- **Où le trouver** : Carreau de la mine (`brumerive_1_-1`, 3 groupes, dont 2 au hasard) · Galerie des Péages (`brumerive_1_-2`, 2 groupes, dont 1 au hasard) · Terril aux Taupes (`brumerive_2_-1`, 3 groupes, dont 1 au hasard) · Terrain 1 (`chasse_taupe_pioche_1`, 3 groupes) · Terrain 2 (`chasse_taupe_pioche_2`, 3 groupes) · Terrain 3 (`chasse_taupe_pioche_3`, 3 groupes) · Terrain 4 (`chasse_taupe_pioche_4`, 3 groupes) · Repaire de Taupe contremaîtresse (`chasse_taupe_pioche_boss`, 1 groupe)

| PV | Init. | XP | Force |
|---|---|---|---|
| 18 | 70 | 14 | 4 |

#### Taupe contremaîtresse *(élite de la famille Taupe-pioche)*

*Elle a creusé la moitié de la mine. Elle réclame la moitié des parts.*

- **Palier** : 1 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Acier +20 %, Tempête -5 %
- **Sorts** : Griffe-pioche, Galerie, Coup de pioche
- **Butin** : Griffe de taupe 90 % (×2–4), Velours de taupe 60 % (×1–2) ; **brumes** 5–12
- **Où le trouver** : Carreau de la mine (`brumerive_1_-1`, apparition spontanée) · Galerie des Péages (`brumerive_1_-2`, apparition spontanée) · Terril aux Taupes (`brumerive_2_-1`, apparition spontanée) · Terrain 1 (`chasse_taupe_pioche_1`, apparition spontanée) · Terrain 2 (`chasse_taupe_pioche_2`, apparition spontanée) · Terrain 3 (`chasse_taupe_pioche_3`, apparition spontanée) · Terrain 4 (`chasse_taupe_pioche_4`, apparition spontanée) · Repaire de Taupe contremaîtresse (`chasse_taupe_pioche_boss`, apparition spontanée)

| PV | Init. | XP | Force |
|---|---|---|---|
| 38 | 90 | 40 | 10 |

#### Esprit des bourrasques *(famille)*

*Un vent qui a pris de mauvaises habitudes : il entre sans frapper.*

- **Palier** : 2 ; **6 PA, 4 PM** ; IA distance
- **Résistances** : Tempête +25 %, Acier +10 %, Flamme -15 %
- **Sorts** : Rafale, Tourbillon
- **Butin** : Souffle en bouteille 50 % (×1–2), Plume de bourrasque 12 % ; **brumes** 9–20
- **Où le trouver** : Bergerie trop basse (`brumerive_-1_1`, 1 groupe) · Col des Bourrasques (`brumerive_-1_2`, 3 groupes, dont 1 au hasard) · Falaise du Vent (`brumerive_-2_1`, 3 groupes, dont 2 au hasard) · Aire du Doyen (`brumerive_-2_2`, 3 groupes, dont 2 au hasard) · Terrain 1 (`chasse_esprit_des_bourrasques_1`, 3 groupes) · Terrain 2 (`chasse_esprit_des_bourrasques_2`, 3 groupes) · Terrain 3 (`chasse_esprit_des_bourrasques_3`, 3 groupes) · Terrain 4 (`chasse_esprit_des_bourrasques_4`, 3 groupes) · Repaire de Grand Esprit des cimes (`chasse_esprit_des_bourrasques_boss`, 1 groupe)

| PV | Init. | XP | Intel. | Agi. |
|---|---|---|---|---|
| 45 | 110 | 110 | 10 | 18 |

#### Grand Esprit des cimes *(élite de la famille Esprit des bourrasques)*

*Le vent dominant. Il le fait savoir, en soufflant les toits.*

- **Palier** : 2 ; **7 PA, 4 PM** ; IA distance
- **Résistances** : Tempête +30 %, Acier +15 %, Flamme -10 %
- **Sorts** : Rafale, Tourbillon, Bêlement
- **Butin** : Souffle en bouteille 90 % (×2–4), Plume de bourrasque 50 % (×1–2) ; **brumes** 20–40
- **Où le trouver** : Bergerie trop basse (`brumerive_-1_1`, apparition spontanée) · Col des Bourrasques (`brumerive_-1_2`, apparition spontanée) · Falaise du Vent (`brumerive_-2_1`, apparition spontanée) · Aire du Doyen (`brumerive_-2_2`, apparition spontanée) · Terrain 1 (`chasse_esprit_des_bourrasques_1`, apparition spontanée) · Terrain 2 (`chasse_esprit_des_bourrasques_2`, apparition spontanée) · Terrain 3 (`chasse_esprit_des_bourrasques_3`, apparition spontanée) · Terrain 4 (`chasse_esprit_des_bourrasques_4`, apparition spontanée) · Repaire de Grand Esprit des cimes (`chasse_esprit_des_bourrasques_boss`, apparition spontanée)

| PV | Init. | XP | Intel. | Agi. |
|---|---|---|---|---|
| 95 | 120 | 230 | 16 | 28 |

#### Gobelin briseur *(famille)*

*Spécialiste des portes, des palissades et des idées des autres.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +15 %, Flamme +5 %, Tempête -10 %
- **Sorts** : Coup de hache, Épaulée, Gnôle de raid
- **Butin** : Gnôle de raid 55 % (×1–2), Médaille en chocolat 12 %, Plan de casse 8 %, Coiffe de l'Enclume Rancunière 3 %, Cape de l'Enclume Rancunière 3 %, Amulette de l'Enclume Rancunière 3 %, Marteau de l'Enclume Rancunière 2 % ; **brumes** 11–25
- **Où le trouver** : Camp du raid (`brumerive_2_2`, 4 groupes, dont 2 au hasard) · Gué de Brume-Haute (`brumerive_3_1`, 3 groupes, dont 2 au hasard) · Palissade de Krasbouk (`brumerive_3_2`, 3 groupes, dont 2 au hasard) · Terrain 1 (`chasse_gobelin_briseur_1`, 3 groupes) · Terrain 2 (`chasse_gobelin_briseur_2`, 3 groupes) · Terrain 3 (`chasse_gobelin_briseur_3`, 3 groupes) · Terrain 4 (`chasse_gobelin_briseur_4`, 3 groupes) · Repaire de Défonceur de portes (`chasse_gobelin_briseur_boss`, 1 groupe)

| PV | Init. | XP | Force |
|---|---|---|---|
| 77 | 95 | 148 | 44 |

#### Défonceur de portes *(élite de la famille Gobelin briseur)*

*Il n'a jamais ouvert une porte de sa vie. Il les a toutes défoncées, y compris celle de chez lui.*

- **Palier** : 3 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +25 %, Flamme +15 %, Tempête -5 %, Givre +10 %
- **Sorts** : Coup de hache, Épaulée, Gnôle de raid, Bélier humain
- **Butin** : Gnôle de raid 88 % (×2–4), Médaille en chocolat 48 %, Plan de casse 32 %, Coiffe de l'Enclume Rancunière 13 %, Cape de l'Enclume Rancunière 13 %, Amulette de l'Enclume Rancunière 13 %, Marteau de l'Enclume Rancunière 10 % ; **brumes** 28–62
- **Où le trouver** : Camp du raid (`brumerive_2_2`, apparition spontanée) · Gué de Brume-Haute (`brumerive_3_1`, apparition spontanée) · Palissade de Krasbouk (`brumerive_3_2`, apparition spontanée) · Terrain 1 (`chasse_gobelin_briseur_1`, apparition spontanée) · Terrain 2 (`chasse_gobelin_briseur_2`, apparition spontanée) · Terrain 3 (`chasse_gobelin_briseur_3`, apparition spontanée) · Terrain 4 (`chasse_gobelin_briseur_4`, apparition spontanée) · Repaire de Défonceur de portes (`chasse_gobelin_briseur_boss`, apparition spontanée)

| PV | Init. | XP | Force |
|---|---|---|---|
| 187 | 115 | 359 | 66 |

#### Gobelin pillard *(famille)*

*Il prend tout ce qui n'est pas cloué. Ce qui est cloué, il revient le chercher avec une pince.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +10 %, Tempête +5 %, Flamme -10 %
- **Sorts** : Estocade de pillard, Vol à l'arraché
- **Butin** : Sac de rapine 55 % (×1–2), Ordre de raid 12 %, Coiffe de l'Enfant de Chœur 3 %, Cape de l'Enfant de Chœur 3 %, Amulette de l'Enfant de Chœur 3 %, Anneau du Bedeau Zélé 3 %, Ceinture du Bedeau Zélé 3 %, Bottes du Bedeau Zélé 3 % ; **brumes** 7–16
- **Où le trouver** : Les Grands Blés (`brumerive_1_2`, 1 groupe, dont 1 au hasard) · Verger des Pommeaux (`brumerive_2_0`, 4 groupes, dont 2 au hasard) · Lande aux épouvantails (`brumerive_2_1`, 1 groupe) · Camp du raid (`brumerive_2_2`, 1 groupe, dont 1 au hasard) · Terrain 1 (`chasse_gobelin_pillard_1`, 3 groupes) · Terrain 2 (`chasse_gobelin_pillard_2`, 3 groupes) · Terrain 3 (`chasse_gobelin_pillard_3`, 3 groupes) · Terrain 4 (`chasse_gobelin_pillard_4`, 3 groupes) · Repaire de Pillard émérite (`chasse_gobelin_pillard_boss`, 1 groupe)

| PV | Init. | XP | Force | Intel. | Agi. |
|---|---|---|---|---|---|
| 46 | 105 | 86 | 32 | 16 | 16 |

#### Pillard émérite *(élite de la famille Gobelin pillard)*

*Trente ans de carrière, pas un seul jour de congé, et une cave pleine de chandeliers.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +20 %, Tempête +15 %, Flamme -5 %, Givre +10 %
- **Sorts** : Estocade de pillard, Vol à l'arraché, Razzia
- **Butin** : Sac de rapine 88 % (×2–4), Ordre de raid 48 %, Coiffe de l'Enfant de Chœur 13 %, Cape de l'Enfant de Chœur 13 %, Amulette de l'Enfant de Chœur 13 %, Anneau du Bedeau Zélé 13 %, Ceinture du Bedeau Zélé 13 %, Bottes du Bedeau Zélé 13 % ; **brumes** 18–40
- **Où le trouver** : Les Grands Blés (`brumerive_1_2`, apparition spontanée) · Verger des Pommeaux (`brumerive_2_0`, apparition spontanée) · Lande aux épouvantails (`brumerive_2_1`, apparition spontanée) · Camp du raid (`brumerive_2_2`, apparition spontanée) · Terrain 1 (`chasse_gobelin_pillard_1`, apparition spontanée) · Terrain 2 (`chasse_gobelin_pillard_2`, apparition spontanée) · Terrain 3 (`chasse_gobelin_pillard_3`, apparition spontanée) · Terrain 4 (`chasse_gobelin_pillard_4`, apparition spontanée) · Repaire de Pillard émérite (`chasse_gobelin_pillard_boss`, apparition spontanée)

| PV | Init. | XP | Force | Intel. | Agi. |
|---|---|---|---|---|---|
| 118 | 125 | 221 | 54 | 54 | 32 |

#### Golem de minerai *(famille)*

*Un tas de minerai animé par contrat. Il a lu toutes les clauses.*

- **Palier** : 2 ; **6 PA, 2 PM** ; IA basique
- **Résistances** : Acier +30 %, Flamme +10 %, Givre -15 %
- **Sorts** : Poing de roche, Éboulis
- **Butin** : Pépite animée 50 % (×1–2), Contrat de golem 12 % ; **brumes** 9–20
- **Où le trouver** : Galerie des Péages (`brumerive_1_-2`, 1 groupe) · Front de taille (`brumerive_1_-3`, 3 groupes, dont 1 au hasard) · Monte-charges (`brumerive_2_-2`, 3 groupes, dont 2 au hasard) · Salle des Comptes (`brumerive_2_-3`, 3 groupes, dont 2 au hasard) · Terrain 1 (`chasse_golem_de_minerai_1`, 3 groupes) · Terrain 2 (`chasse_golem_de_minerai_2`, 3 groupes) · Terrain 3 (`chasse_golem_de_minerai_3`, 3 groupes) · Terrain 4 (`chasse_golem_de_minerai_4`, 3 groupes) · Repaire de Golem de filon d'or (`chasse_golem_de_minerai_boss`, 1 groupe)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 60 | 90 | 110 | 20 | 14 |

#### Golem de filon d'or *(élite de la famille Golem de minerai)*

*Le seul golem que la guilde n'a jamais réussi à faire travailler : il vaut trop cher.*

- **Palier** : 2 ; **7 PA, 2 PM** ; IA basique
- **Résistances** : Acier +35 %, Flamme +15 %, Givre -10 %
- **Sorts** : Poing de roche, Éboulis, Facture
- **Butin** : Pépite animée 90 % (×2–4), Contrat de golem 50 % (×1–2) ; **brumes** 20–40
- **Où le trouver** : Galerie des Péages (`brumerive_1_-2`, apparition spontanée) · Front de taille (`brumerive_1_-3`, apparition spontanée) · Monte-charges (`brumerive_2_-2`, apparition spontanée) · Salle des Comptes (`brumerive_2_-3`, apparition spontanée) · Terrain 1 (`chasse_golem_de_minerai_1`, apparition spontanée) · Terrain 2 (`chasse_golem_de_minerai_2`, apparition spontanée) · Terrain 3 (`chasse_golem_de_minerai_3`, apparition spontanée) · Terrain 4 (`chasse_golem_de_minerai_4`, apparition spontanée) · Repaire de Golem de filon d'or (`chasse_golem_de_minerai_boss`, apparition spontanée)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 120 | 100 | 230 | 30 | 22 |

#### Grand Trésorier Orbaril *(boss)*

*Il compte tout, surtout ce qu'on lui doit. Vous lui devez quelque chose, c'est certain.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +25 %, Tempête +15 %, Givre -20 %
- **Sorts** : Marteau-tampon, Facture
- **Phase 1** (à 70 % PV) : apprend Pluie de pièces ; +1 Portée (3 t.). Message : « Recouvrement ! Vous me devez des PV. » Orbaril recule derrière son comptoir.
- **Phase 2** (à 30 % PV) : apprend Tout doit disparaître ! ; +2 PM (3 t.) ; +20 % dégâts infligés (3 t.). Message : « Faillite ! Tout doit disparaître ! » Orbaril saute par-dessus le comptoir.
- **Butin** : Sceau du Trésorier 100 % ; **brumes** 90–150
- **Où le trouver** : Salle des Comptes (`brumerive_2_-3`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 300 | 95 | 760 | 20 | 20 |

#### Krasbouk, Chef de Raid (syndiqué) *(boss)*

*Il mène le raid sur Brumerive parce que son contrat le dit. Il a lu le contrat. Lui seul.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +20 %, Flamme +10 %, Givre -10 %
- **Sorts** : Hachoir réglementaire, Hachette de jet, Cri de raid
- **Phase 1** (à 60 % PV) : +2 PM (3 t.) ; +2 Portée (3 t.). Message : « Article 7 : piquet de grève mobile ! » Krasbouk court d'un bout à l'autre de la palissade.
- **Phase 2** (à 30 % PV) : apprend Tourbillon syndical ; +25 % Critique (3 t.) ; +4 Dommages (3 t.) ; −20 Résistance Acier (3 t.). Message : « Prime de risque ! PRIME DE RISQUE ! » Krasbouk jette son casque et entre en grève… contre vous.
- **Butin** : Louche de Krasbouk 90 % (×2–4) ; **brumes** 80–140
- **Où le trouver** : Palissade de Krasbouk (`brumerive_3_2`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Force |
|---|---|---|---|
| 300 | 120 | 700 | 30 |

#### Le Doyen Lentissime *(boss)*

*Ancien gardien géant, devenu fou d'impatience… envers lui-même. Il n'a jamais fini une phrase.*

- **Palier** : 2 ; **6 PA, 2 PM** ; IA basique
- **Résistances** : Acier +20 %, Tempête +20 %, Flamme -20 %
- **Sorts** : Coup de bâton, Piétinement
- **Phase 1** (à 70 % PV) : apprend Souffle des cimes, Grêle ; +1 Portée (3 t.). Message : « Jeune… voyageur… le vent… » Le Doyen appelle les bourrasques, faute de mots.
- **Phase 2** (à 30 % PV) : apprend …et donc… DÉGAGE ! ; +3 PM (3 t.) ; +25 % dégâts infligés (3 t.). Message : « …et donc… DÉGAGE ! » Le Doyen a enfin fini sa phrase.
- **Butin** : Mèche de barbe du Doyen 100 % ; **brumes** 90–150
- **Où le trouver** : Aire du Doyen (`brumerive_-2_2`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 300 | 60 | 760 | 20 | 20 |

#### Épouvantail démotivé *(famille)*

*Il ne fait plus peur à personne depuis des années. Alors il se venge, mollement mais souvent.*

- **Palier** : 2 ; **7 PA, 2 PM** ; IA basique
- **Résistances** : Acier +10 %, Tempête +15 %, Givre +5 %, Flamme -30 %
- **Sorts** : Coup de fourche, Nuée de corbeaux
- **Butin** : Paille ensorcelée 60 % (×1–3), Citrouille grimaçante 12 %, Coiffe du Pyromane Repenti 3 %, Cape du Pyromane Repenti 3 %, Amulette du Pyromane Repenti 3 %, Anneau du Chat Noir 3 %, Ceinture du Chat Noir 3 %, Bottes du Chat Noir 3 % ; **brumes** 7–16
- **Où le trouver** : Les Grands Blés (`brumerive_1_2`, 3 groupes, dont 2 au hasard) · Lande aux épouvantails (`brumerive_2_1`, 4 groupes, dont 2 au hasard) · Terrain 1 (`chasse_epouvantail_demotive_1`, 3 groupes) · Terrain 2 (`chasse_epouvantail_demotive_2`, 3 groupes) · Terrain 3 (`chasse_epouvantail_demotive_3`, 3 groupes) · Terrain 4 (`chasse_epouvantail_demotive_4`, 3 groupes) · Repaire de Grand Épouvantail (`chasse_epouvantail_demotive_boss`, 1 groupe) · Bureau du Père Fauchard (`grange_bureau`, 1 groupe) · Étable (`grange_etable`, 1 groupe) · Grenier (`grange_grenier`, 1 groupe)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 42 | 65 | 74 | 14 | 14 |

#### Grand Épouvantail *(élite de la famille Épouvantail démotivé)*

*Le doyen des champs. Il a fait fuir trois générations de corbeaux, puis s'est lassé.*

- **Palier** : 2 ; **8 PA, 2 PM** ; IA basique
- **Résistances** : Acier +20 %, Tempête +25 %, Givre +15 %, Flamme -25 %
- **Sorts** : Coup de fourche, Nuée de corbeaux, Champ maudit
- **Butin** : Paille ensorcelée 90 % (×2–5), Citrouille grimaçante 48 %, Coiffe du Pyromane Repenti 13 %, Cape du Pyromane Repenti 13 %, Amulette du Pyromane Repenti 13 %, Anneau du Chat Noir 13 %, Ceinture du Chat Noir 13 %, Bottes du Chat Noir 13 % ; **brumes** 18–40
- **Où le trouver** : Les Grands Blés (`brumerive_1_2`, apparition spontanée) · Lande aux épouvantails (`brumerive_2_1`, apparition spontanée) · Terrain 1 (`chasse_epouvantail_demotive_1`, apparition spontanée) · Terrain 2 (`chasse_epouvantail_demotive_2`, apparition spontanée) · Terrain 3 (`chasse_epouvantail_demotive_3`, apparition spontanée) · Terrain 4 (`chasse_epouvantail_demotive_4`, apparition spontanée) · Repaire de Grand Épouvantail (`chasse_epouvantail_demotive_boss`, apparition spontanée) · Bureau du Père Fauchard (`grange_bureau`, apparition spontanée) · Étable (`grange_etable`, apparition spontanée) · Grenier (`grange_grenier`, apparition spontanée)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 118 | 90 | 221 | 32 | 32 |

#### Loup cendreux *(variante corrompue de Loup des collines)*

*Un loup des collines qui a mangé quelque chose qu'il n'aurait pas dû, dans la cendre. Il a toujours faim, mais maintenant il fume.*

- **Palier** : 3 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Flamme +20 %, Givre +10 %, Impie +15 %, Sacré -10 %
- **Sorts** : Morsure, Morsure brûlante
- **Butin** : Croc de loup des cendres 50 % (×1–2), Poil roussi 50 % (×1–2), Croc ardent 3 %, Coiffe du Coup de Vent 4 %, Cape du Coup de Vent 4 %, Amulette du Coup de Vent 4 %, Arc du Coup de Vent 3 % ; **brumes** 12–29
- **Où le trouver** : Palissade de Krasbouk (`brumerive_3_2`, 1 groupe, dont 1 après Krasbouk, Chef de Raid (syndiqué)) · Route de l'Est (`hautepierre_4_2`, 2 groupes, dont 1 au hasard)

| PV | Init. | XP | Force | Intel. | Agi. |
|---|---|---|---|---|---|
| 74 | 135 | 167 | 26 | 26 | 24 |

### Crasse-Roc (gobelins)

#### Apprenti braillard *(famille)*

*Jeune orc en formation au cri. Il est déjà très bon, surtout la nuit.*

- **Palier** : 1 ; **6 PA, 3 PM** ; IA soutien
- **Résistances** : Flamme +15 %, Acier +5 %, Givre -15 %
- **Sorts** : Coup de tête, Caillou d'échauffement, Cri d'encouragement
- **Butin** : Bandeau de braillard 55 % (×1–2), Cloche de poche 15 % ; **brumes** 3–8
- **Où le trouver** : Terrain 1 (`chasse_apprenti_braillard_1`, 3 groupes) · Terrain 2 (`chasse_apprenti_braillard_2`, 3 groupes) · Terrain 3 (`chasse_apprenti_braillard_3`, 3 groupes) · Terrain 4 (`chasse_apprenti_braillard_4`, 3 groupes) · Repaire de Grand Gueulard (`chasse_apprenti_braillard_boss`, 1 groupe) · Arène des Gueulards (`crasse_roc_3_1`, 3 groupes, dont 2 au hasard) · Camp des Grognards (`crasse_roc_3_2`, 1 groupe) · Fours à ferraille (`crasse_roc_4_0`, 3 groupes, dont 1 au hasard) · Coulée de scories (`crasse_roc_4_1`, 2 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 26 | 80 | 30 | 4 | 8 |

#### Grand Gueulard *(élite de la famille Apprenti braillard)*

*Major de sa promotion de cri. On l'entend de Hautepierre. On l'entend de partout.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA soutien
- **Résistances** : Flamme +20 %, Acier +10 %, Givre -10 %
- **Sorts** : Coup de tête, Caillou d'échauffement, Cri d'encouragement, Hurlement
- **Butin** : Bandeau de braillard 90 % (×2–4), Cloche de poche 60 % (×1–2) ; **brumes** 12–26
- **Où le trouver** : Terrain 1 (`chasse_apprenti_braillard_1`, apparition spontanée) · Terrain 2 (`chasse_apprenti_braillard_2`, apparition spontanée) · Terrain 3 (`chasse_apprenti_braillard_3`, apparition spontanée) · Terrain 4 (`chasse_apprenti_braillard_4`, apparition spontanée) · Repaire de Grand Gueulard (`chasse_apprenti_braillard_boss`, apparition spontanée) · Arène des Gueulards (`crasse_roc_3_1`, apparition spontanée) · Camp des Grognards (`crasse_roc_3_2`, apparition spontanée) · Fours à ferraille (`crasse_roc_4_0`, apparition spontanée) · Coulée de scories (`crasse_roc_4_1`, apparition spontanée)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 80 | 110 | 150 | 10 | 22 |

#### Goret de braise *(famille)*

*Cochon de guerre qui se roule dans les braises pour sentir bon. Il n'y arrive pas.*

- **Palier** : 1 ; **5 PA, 4 PM** ; IA basique
- **Résistances** : Flamme +15 %, Givre -10 %
- **Sorts** : Ruade, Groin brûlant
- **Butin** : Soie de goret 60 % (×1–2), Défense de goret 15 % ; **brumes** 1–4
- **Où le trouver** : Terrain 1 (`chasse_goret_de_braise_1`, 3 groupes) · Terrain 2 (`chasse_goret_de_braise_2`, 3 groupes) · Terrain 3 (`chasse_goret_de_braise_3`, 3 groupes) · Terrain 4 (`chasse_goret_de_braise_4`, 3 groupes) · Repaire de Goret à trois défenses (`chasse_goret_de_braise_boss`, 1 groupe) · Porte des Hurleurs (`crasse_roc_3_0`, 3 groupes, dont 2 au hasard) · Arène des Gueulards (`crasse_roc_3_1`, 1 groupe) · Fours à ferraille (`crasse_roc_4_0`, 3 groupes, dont 1 au hasard)

| PV | Init. | XP | Intel. |
|---|---|---|---|
| 16 | 70 | 14 | 4 |

#### Goret à trois défenses *(élite de la famille Goret de braise)*

*La troisième défense lui pousse au milieu du front. Il en est très fier.*

- **Palier** : 1 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Flamme +20 %, Givre -5 %
- **Sorts** : Ruade, Groin brûlant, Coup de tête
- **Butin** : Soie de goret 90 % (×2–4), Défense de goret 60 % (×1–2) ; **brumes** 5–12
- **Où le trouver** : Terrain 1 (`chasse_goret_de_braise_1`, apparition spontanée) · Terrain 2 (`chasse_goret_de_braise_2`, apparition spontanée) · Terrain 3 (`chasse_goret_de_braise_3`, apparition spontanée) · Terrain 4 (`chasse_goret_de_braise_4`, apparition spontanée) · Repaire de Goret à trois défenses (`chasse_goret_de_braise_boss`, apparition spontanée) · Porte des Hurleurs (`crasse_roc_3_0`, apparition spontanée) · Arène des Gueulards (`crasse_roc_3_1`, apparition spontanée) · Fours à ferraille (`crasse_roc_4_0`, apparition spontanée)

| PV | Init. | XP | Intel. |
|---|---|---|---|
| 36 | 90 | 40 | 10 |

#### Grouilleur *(famille)*

*Un mille-pattes vert de la taille d'un chien, qui crache et qui ne compte pas ses pattes.*

- **Palier** : 1 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Givre +10 %, Flamme +10 %, Acier -5 %
- **Sorts** : Pinces, Crachat acide
- **Butin** : Carapace de grouilleur 50 % (×1–2), Glande acide 15 %, Anneau du Pressé 2 %, Bottes du Pressé 2 %, Ceinture du Pressé 2 % ; **brumes** 3–8
- **Où le trouver** : Terrain 1 (`chasse_grouilleur_1`, 3 groupes) · Terrain 2 (`chasse_grouilleur_2`, 3 groupes) · Terrain 3 (`chasse_grouilleur_3`, 3 groupes) · Terrain 4 (`chasse_grouilleur_4`, 3 groupes) · Repaire de Grouilleur ancestral (`chasse_grouilleur_boss`, 1 groupe) · Entrée des galeries (`crasse_roc_0_0`, 2 groupes, dont 2 au hasard) · La Rataillerie (`crasse_roc_0_1`, 2 groupes) · Le Crassier (`crasse_roc_1_0`, 3 groupes, dont 1 au hasard) · Galerie effondrée (`crasse_roc_1_1`, 1 groupe, dont 1 au hasard) · L'Abîme du Balourd (`crasse_roc_1_3`, 1 groupe, dont 1 après Le Balourd des Abîmes)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 26 | 70 | 30 | 6 | 6 |

#### Grouilleur ancestral *(élite de la famille Grouilleur)*

*Il a plus de pattes que d'années, et il a beaucoup d'années.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Givre +20 %, Flamme +20 %
- **Sorts** : Pinces, Crachat acide, Jet d'acide ancestral
- **Butin** : Carapace de grouilleur 90 % (×2–4), Glande acide 50 % (×1–2), Anneau du Pressé 6 %, Bottes du Pressé 6 %, Ceinture du Pressé 6 % ; **brumes** 8–20
- **Où le trouver** : Terrain 1 (`chasse_grouilleur_1`, apparition spontanée) · Terrain 2 (`chasse_grouilleur_2`, apparition spontanée) · Terrain 3 (`chasse_grouilleur_3`, apparition spontanée) · Terrain 4 (`chasse_grouilleur_4`, apparition spontanée) · Repaire de Grouilleur ancestral (`chasse_grouilleur_boss`, apparition spontanée) · Entrée des galeries (`crasse_roc_0_0`, apparition spontanée) · La Rataillerie (`crasse_roc_0_1`, apparition spontanée) · Le Crassier (`crasse_roc_1_0`, apparition spontanée) · Galerie effondrée (`crasse_roc_1_1`, apparition spontanée) · L'Abîme du Balourd (`crasse_roc_1_3`, apparition spontanée)

| PV | Init. | XP |
|---|---|---|
| 65 | 90 | 100 |

#### Os errant *(famille)*

*Un tibia, parfois un fémur, qui se promène seul à la recherche de son squelette.*

- **Palier** : 1 ; **5 PA, 4 PM** ; IA basique
- **Résistances** : Impie +10 %, Flamme -10 %
- **Sorts** : Coup d'os, Ricochet
- **Butin** : Esquille d'os 60 % (×1–2), Moelle fossile 15 % ; **brumes** 1–4
- **Où le trouver** : Terrain 1 (`chasse_os_errant_1`, 3 groupes) · Terrain 2 (`chasse_os_errant_2`, 3 groupes) · Terrain 3 (`chasse_os_errant_3`, 3 groupes) · Terrain 4 (`chasse_os_errant_4`, 3 groupes) · Repaire de Fémur du Général (`chasse_os_errant_boss`, 1 groupe) · Grille de l'Ossuaire (`crasse_roc_0_-1`, 3 groupes, dont 2 au hasard) · Champ des Croix (`crasse_roc_1_-1`, 3 groupes, dont 1 au hasard)

| PV | Init. | XP | Agi. |
|---|---|---|---|
| 14 | 65 | 14 | 4 |

#### Fémur du Général *(élite de la famille Os errant)*

*Il a appartenu à un général. Il en a gardé les manières.*

- **Palier** : 1 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Impie +15 %, Flamme -5 %
- **Sorts** : Coup d'os, Ricochet, Corvée
- **Butin** : Esquille d'os 90 % (×2–4), Moelle fossile 60 % (×1–2) ; **brumes** 5–12
- **Où le trouver** : Terrain 1 (`chasse_os_errant_1`, apparition spontanée) · Terrain 2 (`chasse_os_errant_2`, apparition spontanée) · Terrain 3 (`chasse_os_errant_3`, apparition spontanée) · Terrain 4 (`chasse_os_errant_4`, apparition spontanée) · Repaire de Fémur du Général (`chasse_os_errant_boss`, apparition spontanée) · Grille de l'Ossuaire (`crasse_roc_0_-1`, apparition spontanée) · Champ des Croix (`crasse_roc_1_-1`, apparition spontanée)

| PV | Init. | XP | Agi. |
|---|---|---|---|
| 32 | 85 | 40 | 10 |

#### Pleureuse de l'Ossuaire *(famille)*

*Une veuve fantôme qui pleure tout le monde, même les vivants. Surtout les vivants.*

- **Palier** : 1 ; **6 PA, 3 PM** ; IA distance
- **Résistances** : Givre +20 %, Impie +10 %, Flamme -15 %
- **Sorts** : Larmes glacées, Complainte
- **Butin** : Larme gelée 55 % (×1–2), Voile de deuil 15 % ; **brumes** 3–8
- **Où le trouver** : Terrain 1 (`chasse_pleureuse_de_l_ossuaire_1`, 3 groupes) · Terrain 2 (`chasse_pleureuse_de_l_ossuaire_2`, 3 groupes) · Terrain 3 (`chasse_pleureuse_de_l_ossuaire_3`, 3 groupes) · Terrain 4 (`chasse_pleureuse_de_l_ossuaire_4`, 3 groupes) · Repaire de Grande Pleureuse (`chasse_pleureuse_de_l_ossuaire_boss`, 1 groupe) · Catacombes de l'Appel (`crasse_roc_0_-2`, 3 groupes, dont 2 au hasard) · Charnier des Gradés (`crasse_roc_0_-3`, 1 groupe) · Champ des Croix (`crasse_roc_1_-1`, 3 groupes, dont 1 au hasard) · Caisse de retraite des Trépassés (`crasse_roc_1_-2`, 1 groupe, dont 1 au hasard)

| PV | Init. | XP | Percep. |
|---|---|---|---|
| 24 | 80 | 30 | 8 |

#### Grande Pleureuse *(élite de la famille Pleureuse de l'Ossuaire)*

*Elle pleure si fort que les autres pleureuses pleurent de la voir pleurer.*

- **Palier** : 1 ; **7 PA, 3 PM** ; IA distance
- **Résistances** : Givre +25 %, Impie +15 %, Flamme -10 %
- **Sorts** : Larmes glacées, Complainte, Pluie de phalanges
- **Butin** : Larme gelée 90 % (×2–4), Voile de deuil 60 % (×1–2) ; **brumes** 8–18
- **Où le trouver** : Terrain 1 (`chasse_pleureuse_de_l_ossuaire_1`, apparition spontanée) · Terrain 2 (`chasse_pleureuse_de_l_ossuaire_2`, apparition spontanée) · Terrain 3 (`chasse_pleureuse_de_l_ossuaire_3`, apparition spontanée) · Terrain 4 (`chasse_pleureuse_de_l_ossuaire_4`, apparition spontanée) · Repaire de Grande Pleureuse (`chasse_pleureuse_de_l_ossuaire_boss`, apparition spontanée) · Catacombes de l'Appel (`crasse_roc_0_-2`, apparition spontanée) · Charnier des Gradés (`crasse_roc_0_-3`, apparition spontanée) · Champ des Croix (`crasse_roc_1_-1`, apparition spontanée) · Caisse de retraite des Trépassés (`crasse_roc_1_-2`, apparition spontanée)

| PV | Init. | XP | Percep. |
|---|---|---|---|
| 50 | 100 | 70 | 16 |

#### Rat des galeries *(famille)*

*Il vivait là avant les gobelins. Il compte bien y vivre après.*

- **Palier** : 1 ; **5 PA, 4 PM** ; IA basique
- **Résistances** : Tempête -10 %
- **Sorts** : Morsure de rat, Grignotage
- **Butin** : Queue de rat 60 % (×1–2), Dent de rat 30 %, Coiffe du Fouineur 2 %, Amulette du Fouineur 2 %, Cape du Fouineur 2 % ; **brumes** 1–4
- **Où le trouver** : Terrain 1 (`chasse_rat_des_galeries_1`, 3 groupes) · Terrain 2 (`chasse_rat_des_galeries_2`, 3 groupes) · Terrain 3 (`chasse_rat_des_galeries_3`, 3 groupes) · Terrain 4 (`chasse_rat_des_galeries_4`, 3 groupes) · Repaire de Rat-roi (`chasse_rat_des_galeries_boss`, 1 groupe) · Entrée des galeries (`crasse_roc_0_0`, 3 groupes, dont 3 au hasard) · La Rataillerie (`crasse_roc_0_1`, 3 groupes, dont 2 au hasard) · Le Crassier (`crasse_roc_1_0`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP |
|---|---|---|
| 14 | 60 | 12 |

#### Rat-roi *(élite de la famille Rat des galeries)*

*Douze rats noués par la queue, un seul trône, beaucoup d'opinions.*

- **Palier** : 1 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Tempête -5 %, Acier +5 %
- **Sorts** : Morsure de rat, Grignotage, Morsure royale
- **Butin** : Queue de rat 90 % (×2–4), Dent de rat 70 % (×1–2), Coiffe du Fouineur 6 %, Amulette du Fouineur 6 %, Cape du Fouineur 6 % ; **brumes** 5–15
- **Où le trouver** : Terrain 1 (`chasse_rat_des_galeries_1`, apparition spontanée) · Terrain 2 (`chasse_rat_des_galeries_2`, apparition spontanée) · Terrain 3 (`chasse_rat_des_galeries_3`, apparition spontanée) · Terrain 4 (`chasse_rat_des_galeries_4`, apparition spontanée) · Repaire de Rat-roi (`chasse_rat_des_galeries_boss`, apparition spontanée) · Entrée des galeries (`crasse_roc_0_0`, apparition spontanée) · La Rataillerie (`crasse_roc_0_1`, apparition spontanée) · Le Crassier (`crasse_roc_1_0`, apparition spontanée)

| PV | Init. | XP |
|---|---|---|
| 40 | 90 | 60 |

#### Vampipistrelle *(famille)*

*Une pipistrelle qui s'est prise pour un vampire. Personne n'a osé la contredire.*

- **Palier** : 1 ; **6 PA, 5 PM** ; IA basique
- **Résistances** : Tempête +20 %, Givre +5 %, Acier -10 %, Flamme -5 %
- **Sorts** : Suçon, Ultrason
- **Butin** : Aile de vampipistrelle 55 % (×1–2), Guano luisant 12 %, Anneau du Bonhomme de Neige 3 %, Ceinture du Bonhomme de Neige 3 %, Bottes du Bonhomme de Neige 3 % ; **brumes** 4–9
- **Où le trouver** : Terrain 1 (`chasse_vampipistrelle_1`, 3 groupes) · Terrain 2 (`chasse_vampipistrelle_2`, 3 groupes) · Terrain 3 (`chasse_vampipistrelle_3`, 3 groupes) · Terrain 4 (`chasse_vampipistrelle_4`, 3 groupes) · Repaire de Vampipistrelle comtesse (`chasse_vampipistrelle_boss`, 1 groupe) · Galerie effondrée (`crasse_roc_1_1`, 3 groupes, dont 2 au hasard) · Forges noires (`crasse_roc_1_2`, 1 groupe) · Puits des Vampipistrelles (`crasse_roc_2_0`, 3 groupes, dont 2 au hasard) · Poste avancé de la Milice (`crasse_roc_2_1`, 1 groupe)

| PV | Init. | XP | Percep. | Agi. |
|---|---|---|---|---|
| 25 | 125 | 35 | 8 | 8 |

#### Vampipistrelle comtesse *(élite de la famille Vampipistrelle)*

*Elle exige qu'on l'appelle « Madame la Comtesse ». Elle mord ceux qui oublient.*

- **Palier** : 2 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Tempête +30 %, Givre +15 %, Acier -5 %
- **Sorts** : Suçon, Ultrason, Nuée de la comtesse
- **Butin** : Aile de vampipistrelle 88 % (×2–4), Guano luisant 48 %, Anneau du Bonhomme de Neige 13 %, Ceinture du Bonhomme de Neige 13 %, Bottes du Bonhomme de Neige 13 % ; **brumes** 10–22
- **Où le trouver** : Terrain 1 (`chasse_vampipistrelle_1`, apparition spontanée) · Terrain 2 (`chasse_vampipistrelle_2`, apparition spontanée) · Terrain 3 (`chasse_vampipistrelle_3`, apparition spontanée) · Terrain 4 (`chasse_vampipistrelle_4`, apparition spontanée) · Repaire de Vampipistrelle comtesse (`chasse_vampipistrelle_boss`, apparition spontanée) · Galerie effondrée (`crasse_roc_1_1`, apparition spontanée) · Forges noires (`crasse_roc_1_2`, apparition spontanée) · Puits des Vampipistrelles (`crasse_roc_2_0`, apparition spontanée) · Poste avancé de la Milice (`crasse_roc_2_1`, apparition spontanée)

| PV | Init. | XP | Percep. | Agi. |
|---|---|---|---|---|
| 74 | 150 | 130 | 26 | 26 |

#### Contremaître zélé *(famille)*

*Il fait travailler les autres avec une énergie qu'il n'a jamais mise à travailler lui-même.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA soutien
- **Résistances** : Acier +10 %, Tempête -10 %, Flamme +10 %, Givre -5 %
- **Sorts** : Coup de bâton, Heures sup', Retenue sur salaire
- **Butin** : Sifflet de contremaître 50 % (×1–2), Registre des heures 12 %, Anneau du Pyromane Repenti 3 %, Ceinture du Pyromane Repenti 3 %, Bottes du Pyromane Repenti 3 %, Coiffe du Pyromane Récidiviste 3 %, Cape du Pyromane Récidiviste 3 %, Amulette du Pyromane Récidiviste 3 %, Sceptre du Pyromane Récidiviste 2 % ; **brumes** 9–22
- **Où le trouver** : Terrain 1 (`chasse_contremaitre_zele_1`, 3 groupes) · Terrain 2 (`chasse_contremaitre_zele_2`, 3 groupes) · Terrain 3 (`chasse_contremaitre_zele_3`, 3 groupes) · Terrain 4 (`chasse_contremaitre_zele_4`, 3 groupes) · Repaire de Contremaître en chef (`chasse_contremaitre_zele_boss`, 1 groupe) · Route des Charrois (`crasse_roc_0_2`, 3 groupes, dont 2 au hasard) · Forges noires (`crasse_roc_1_2`, 4 groupes, dont 2 au hasard) · L'Abîme du Balourd (`crasse_roc_1_3`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Intel. | Agi. |
|---|---|---|---|---|---|
| 49 | 105 | 116 | 20 | 20 | 20 |

#### Contremaître en chef *(élite de la famille Contremaître zélé)*

*Il a un bureau, un tampon et un sifflet en or. Il ne descend jamais dans les galeries, sauf pour licencier.*

- **Palier** : 3 ; **7 PA, 3 PM** ; IA soutien
- **Résistances** : Acier +20 %, Tempête -5 %, Flamme +20 %
- **Sorts** : Coup de bâton, Heures sup', Retenue sur salaire, Licenciement
- **Butin** : Sifflet de contremaître 80 % (×2–4), Registre des heures 48 %, Anneau du Pyromane Repenti 13 %, Ceinture du Pyromane Repenti 13 %, Bottes du Pyromane Repenti 13 %, Coiffe du Pyromane Récidiviste 13 %, Cape du Pyromane Récidiviste 13 %, Amulette du Pyromane Récidiviste 13 %, Sceptre du Pyromane Récidiviste 10 % ; **brumes** 22–55
- **Où le trouver** : Terrain 1 (`chasse_contremaitre_zele_1`, apparition spontanée) · Terrain 2 (`chasse_contremaitre_zele_2`, apparition spontanée) · Terrain 3 (`chasse_contremaitre_zele_3`, apparition spontanée) · Terrain 4 (`chasse_contremaitre_zele_4`, apparition spontanée) · Repaire de Contremaître en chef (`chasse_contremaitre_zele_boss`, apparition spontanée) · Route des Charrois (`crasse_roc_0_2`, apparition spontanée) · Forges noires (`crasse_roc_1_2`, apparition spontanée) · L'Abîme du Balourd (`crasse_roc_1_3`, apparition spontanée)

| PV | Init. | XP | Force | Intel. | Agi. |
|---|---|---|---|---|---|
| 130 | 130 | 314 | 38 | 38 | 38 |

#### Ferrailleur orc *(famille)*

*Il porte une armure de récupération : un peu de tout, beaucoup de casseroles.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +20 %, Flamme +10 %, Givre -10 %, Tempête -10 %
- **Sorts** : Masse de ferraille, Boulon chauffé à blanc
- **Butin** : Boulon tordu 50 % (×1–2), Tôle noircie 12 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_ferrailleur_orc_1`, 3 groupes) · Terrain 2 (`chasse_ferrailleur_orc_2`, 3 groupes) · Terrain 3 (`chasse_ferrailleur_orc_3`, 3 groupes) · Terrain 4 (`chasse_ferrailleur_orc_4`, 3 groupes) · Repaire de Ferrailleur blindé (`chasse_ferrailleur_orc_boss`, 1 groupe) · Arène des Gueulards (`crasse_roc_3_1`, 1 groupe) · Camp des Grognards (`crasse_roc_3_2`, 3 groupes, dont 1 au hasard) · Coulée de scories (`crasse_roc_4_1`, 3 groupes, dont 2 au hasard) · Tribune du Chef (`crasse_roc_4_2`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 50 | 100 | 110 | 18 | 18 |

#### Ferrailleur blindé *(élite de la famille Ferrailleur orc)*

*Il a récupéré tant de ferraille qu'il ne voit plus où il va. Ça ne l'arrête pas.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +30 %, Flamme +15 %, Tempête -10 %
- **Sorts** : Masse de ferraille, Boulon chauffé à blanc, Cri d'encouragement
- **Butin** : Boulon tordu 90 % (×2–4), Tôle noircie 50 % (×1–2) ; **brumes** 20–40
- **Où le trouver** : Terrain 1 (`chasse_ferrailleur_orc_1`, apparition spontanée) · Terrain 2 (`chasse_ferrailleur_orc_2`, apparition spontanée) · Terrain 3 (`chasse_ferrailleur_orc_3`, apparition spontanée) · Terrain 4 (`chasse_ferrailleur_orc_4`, apparition spontanée) · Repaire de Ferrailleur blindé (`chasse_ferrailleur_orc_boss`, apparition spontanée) · Arène des Gueulards (`crasse_roc_3_1`, apparition spontanée) · Camp des Grognards (`crasse_roc_3_2`, apparition spontanée) · Coulée de scories (`crasse_roc_4_1`, apparition spontanée) · Tribune du Chef (`crasse_roc_4_2`, apparition spontanée)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 100 | 115 | 230 | 28 | 28 |

#### Gorgrak la Grande Gueule *(boss)*

*Chef de guerre qui tient des réunions… de hurlements. Il gagne tous les votes.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Flamme +25 %, Acier +15 %, Givre -20 %
- **Sorts** : Coup de poing de séance, Caillou d'échauffement
- **Phase 1** (à 70 % PV) : apprend Marmite de braise, Hurlement ; +1 Portée (3 t.). Message : « Motion de hurlement ! Qui est pour ? Je n'entends rien ! » Gorgrak recule pour mieux crier.
- **Phase 2** (à 30 % PV) : apprend Vote à main levée ; +2 PM (3 t.) ; +20 % dégâts infligés (3 t.). Message : « Adopté à l'unanimité de moi ! » Gorgrak entre en frénésie.
- **Butin** : Mâchoire de Gorgrak 100 % ; **brumes** 90–150
- **Où le trouver** : Tribune du Chef (`crasse_roc_4_2`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 300 | 100 | 760 | 18 | 22 |

#### Le Balourd des Abîmes *(boss)*

*Les gobelins ont creusé trop profond. Le contremaître dit que c'est la faute des ouvriers. Le Balourd dit que c'est la faute de tout le monde.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Flamme +40 %, Acier +15 %, Givre -25 %
- **Sorts** : Lame de braise, Fouet de flammes, Crachat de lave
- **Phase 1** (à 70 % PV) : +25 Résistance Givre (3 t.) ; +15 Résistance Acier (3 t.). Message : « Qui a creusé ici ? Je veux le nom du contremaître ! » Sa peau de roche se referme, fissure par fissure.
- **Phase 2** (à 40 % PV) : apprend Pluie de braises ; +30 Intelligence (3 t.). Message : Le Balourd s'embrase et le plafond de la galerie prend feu.
- **Phase 3** (à 15 % PV) : +3 PM (3 t.) ; +2 Portée (3 t.). Message : « Bon. On peut peut-être négocier ? » Il ne négocie pas : il déploie ses ailes de fumée.
- **Butin** : Corne du Balourd 100 % ; **brumes** 90–150
- **Où le trouver** : L'Abîme du Balourd (`crasse_roc_1_3`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Intel. |
|---|---|---|---|
| 300 | 90 | 760 | 20 |

#### Le Colonel Ossature *(boss)*

*Mort depuis trois siècles, il refuse toute démobilisation. Il a même refusé la sienne.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +20 %, Impie +20 %, Givre +10 %, Flamme -20 %
- **Sorts** : Sabre de parade, Appel, Corvée
- **Phase 1** (à 70 % PV) : apprend Pluie de phalanges, Rompez les rangs ! ; +2 Portée (3 t.). Message : « Rompez les rangs ! » Le Colonel s'effondre en tas d'os… et se remonte plus loin.
- **Phase 2** (à 30 % PV) : apprend Étreinte du permafrost ; +2 PM (3 t.) ; +20 Résistance Acier (3 t.) ; +20 Résistance Flamme (3 t.) ; +20 Résistance Givre (3 t.) ; +20 Résistance Tempête (3 t.). Message : « Personne ne quitte le front, même pas moi ! » Le givre prend ses os.
- **Butin** : Épaulette du Colonel 100 % ; **brumes** 90–150
- **Où le trouver** : Crypte du Colonel (`crasse_roc_1_-3`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 300 | 95 | 760 | 20 | 20 |

#### Milicien de Hautepierre *(famille)*

*Envoyé « sécuriser » les galeries. Il sécurise surtout les tonneaux de bière du poste.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +20 %, Flamme +5 %, Givre -10 %, Sacré +5 %
- **Sorts** : Coup d'épée réglementaire, Bouclier levé
- **Butin** : Maillon de cotte 50 % (×1–3), Écusson de milice 12 %, Cape du Forgeron Hargneux 3 %, Ceinture du Forgeron Hargneux 3 %, Bottes du Forgeron Hargneux 3 % ; **brumes** 7–16
- **Où le trouver** : Terrain 1 (`chasse_milicien_de_hautepierre_1`, 3 groupes) · Terrain 2 (`chasse_milicien_de_hautepierre_2`, 3 groupes) · Terrain 3 (`chasse_milicien_de_hautepierre_3`, 3 groupes) · Terrain 4 (`chasse_milicien_de_hautepierre_4`, 3 groupes) · Repaire de Sergent de la milice (`chasse_milicien_de_hautepierre_boss`, 1 groupe) · Forges noires (`crasse_roc_1_2`, 1 groupe, dont 1 au hasard) · Poste avancé de la Milice (`crasse_roc_2_1`, 4 groupes, dont 2 au hasard) · Carrière aux Échos (`crasse_roc_2_2`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force |
|---|---|---|---|
| 46 | 105 | 86 | 32 |

#### Sergent de la milice *(élite de la famille Milicien de Hautepierre)*

*Vingt ans de service, trois promotions, aucune bataille. Ça va changer, croit-il.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +30 %, Flamme +15 %, Tempête +10 %, Givre -5 %, Sacré +15 %
- **Sorts** : Coup d'épée réglementaire, Bouclier levé, Rappel à l'ordre
- **Butin** : Maillon de cotte 80 % (×2–5), Écusson de milice 48 %, Cape du Forgeron Hargneux 13 %, Ceinture du Forgeron Hargneux 13 %, Bottes du Forgeron Hargneux 13 % ; **brumes** 18–40
- **Où le trouver** : Terrain 1 (`chasse_milicien_de_hautepierre_1`, apparition spontanée) · Terrain 2 (`chasse_milicien_de_hautepierre_2`, apparition spontanée) · Terrain 3 (`chasse_milicien_de_hautepierre_3`, apparition spontanée) · Terrain 4 (`chasse_milicien_de_hautepierre_4`, apparition spontanée) · Repaire de Sergent de la milice (`chasse_milicien_de_hautepierre_boss`, apparition spontanée) · Forges noires (`crasse_roc_1_2`, apparition spontanée) · Poste avancé de la Milice (`crasse_roc_2_1`, apparition spontanée) · Carrière aux Échos (`crasse_roc_2_2`, apparition spontanée)

| PV | Init. | XP | Force |
|---|---|---|---|
| 118 | 125 | 221 | 54 |

#### Vétéran de la Première Ombre *(famille)*

*Soldat squelette qui demande sa retraite depuis trois siècles. Le dossier est en cours.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +15 %, Impie +10 %, Flamme -10 %, Tempête -5 %
- **Sorts** : Lance rouillée, Javelot de service, Garde-à-vous
- **Butin** : Plaque rouillée 50 % (×1–2), Médaille de service 12 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_veteran_de_la_premiere_ombre_1`, 3 groupes) · Terrain 2 (`chasse_veteran_de_la_premiere_ombre_2`, 3 groupes) · Terrain 3 (`chasse_veteran_de_la_premiere_ombre_3`, 3 groupes) · Terrain 4 (`chasse_veteran_de_la_premiere_ombre_4`, 3 groupes) · Repaire de Adjudant Rotule (`chasse_veteran_de_la_premiere_ombre_boss`, 1 groupe) · Catacombes de l'Appel (`crasse_roc_0_-2`, 1 groupe) · Charnier des Gradés (`crasse_roc_0_-3`, 3 groupes, dont 1 au hasard) · Caisse de retraite des Trépassés (`crasse_roc_1_-2`, 3 groupes, dont 2 au hasard) · Crypte du Colonel (`crasse_roc_1_-3`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 50 | 100 | 110 | 18 | 18 |

#### Adjudant Rotule *(élite de la famille Vétéran de la Première Ombre)*

*Il fait l'appel. Tous les matins. Depuis trois cents ans. Personne n'a jamais été absent.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA soutien
- **Résistances** : Acier +20 %, Impie +15 %, Flamme -5 %
- **Sorts** : Lance rouillée, Javelot de service, Appel, Corvée
- **Butin** : Plaque rouillée 90 % (×2–4), Médaille de service 50 % (×1–2) ; **brumes** 20–40
- **Où le trouver** : Terrain 1 (`chasse_veteran_de_la_premiere_ombre_1`, apparition spontanée) · Terrain 2 (`chasse_veteran_de_la_premiere_ombre_2`, apparition spontanée) · Terrain 3 (`chasse_veteran_de_la_premiere_ombre_3`, apparition spontanée) · Terrain 4 (`chasse_veteran_de_la_premiere_ombre_4`, apparition spontanée) · Repaire de Adjudant Rotule (`chasse_veteran_de_la_premiere_ombre_boss`, apparition spontanée) · Catacombes de l'Appel (`crasse_roc_0_-2`, apparition spontanée) · Charnier des Gradés (`crasse_roc_0_-3`, apparition spontanée) · Caisse de retraite des Trépassés (`crasse_roc_1_-2`, apparition spontanée) · Crypte du Colonel (`crasse_roc_1_-3`, apparition spontanée)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 100 | 120 | 230 | 28 | 28 |

#### Grouilleur de braise *(variante corrompue de Grouilleur)*

*Un grouilleur descendu des mines dans les gorges cendrées. Son acide a pris feu ; ses pattes aussi, un peu.*

- **Palier** : 3 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Flamme +35 %, Impie +10 %, Givre -10 %, Sacré -10 %
- **Sorts** : Pinces, Crachat de feu
- **Butin** : Carapace fumante 50 % (×1–2), Braise de grouilleur 50 % (×1–2), Glande incandescente 3 %, Anneau du Pyromane Récidiviste 4 %, Ceinture du Pyromane Récidiviste 4 %, Bottes du Pyromane Récidiviste 4 % ; **brumes** 14–34
- **Où le trouver** : L'Abîme du Balourd (`crasse_roc_1_3`, 1 groupe, dont 1 après Le Balourd des Abîmes) · Pont des Trolls (`hautepierre_2_3`, 1 groupe, dont 1 au hasard) · Gorges du Troll (`hautepierre_2_4`, 2 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 97 | 100 | 235 | 34 | 34 |

### Sylvebrume (elfes)

#### Arbre vivant *(famille)*

*Un vieux chêne qui en a assez qu'on lui coupe les branches.*

- **Palier** : 1 ; **7 PA, 1 PM** ; IA basique
- **Résistances** : Acier +25 %, Givre +15 %, Flamme -25 %
- **Sorts** : Coup de branche, Racines
- **Butin** : Écorce vivante 60 % (×1–3), Sève ancienne 10 % ; **brumes** 5–12
- **Où le trouver** : Terrain 1 (`chasse_arbre_vivant_1`, 3 groupes) · Terrain 2 (`chasse_arbre_vivant_2`, 3 groupes) · Terrain 3 (`chasse_arbre_vivant_3`, 3 groupes) · Terrain 4 (`chasse_arbre_vivant_4`, 3 groupes) · Repaire de Arbre millénaire (`chasse_arbre_vivant_boss`, 1 groupe) · Cœur de la Toile (`sylvebrume_0_2`, 1 groupe, dont 1 après La Mère-Toile) · Futaie ancienne (`sylvebrume_1_0`, 3 groupes, dont 2 au hasard) · Coupe rase (`sylvebrume_1_1`, 1 groupe, dont 1 au hasard) · Bosquet des Cerfs (`sylvebrume_2_0`, 2 groupes, dont 1 au hasard)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 68 | 45 | 68 | 6 | 6 |

#### Arbre millénaire *(élite de la famille Arbre vivant)*

*Il a vu naître Sylvebrume. Il compte bien la voir disparaître, sans se presser.*

- **Palier** : 2 ; **8 PA, 1 PM** ; IA basique
- **Résistances** : Acier +35 %, Givre +25 %, Flamme -20 %
- **Sorts** : Coup de branche, Racines, Ronces millénaires, Cercle de sève
- **Butin** : Écorce vivante 90 % (×2–5), Sève ancienne 40 % (×1–2) ; **brumes** 15–35
- **Où le trouver** : Terrain 1 (`chasse_arbre_vivant_1`, apparition spontanée) · Terrain 2 (`chasse_arbre_vivant_2`, apparition spontanée) · Terrain 3 (`chasse_arbre_vivant_3`, apparition spontanée) · Terrain 4 (`chasse_arbre_vivant_4`, apparition spontanée) · Repaire de Arbre millénaire (`chasse_arbre_vivant_boss`, apparition spontanée) · Cœur de la Toile (`sylvebrume_0_2`, apparition spontanée) · Futaie ancienne (`sylvebrume_1_0`, apparition spontanée) · Coupe rase (`sylvebrume_1_1`, apparition spontanée) · Bosquet des Cerfs (`sylvebrume_2_0`, apparition spontanée)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 150 | 50 | 180 | 25 | 25 |

#### Cerf enchanté *(famille)*

*Ses bois luisent au crépuscule. Il charge aussi, au crépuscule et le reste du temps.*

- **Palier** : 1 ; **7 PA, 4 PM** ; IA basique
- **Résistances** : Tempête +20 %, Flamme -10 %
- **Sorts** : Coup de ramure, Éclat sylvestre
- **Butin** : Poil scintillant 50 % (×1–2), Bois de cerf enchanté 20 %, Coiffe du Courant d'Air 3 %, Cape du Courant d'Air 3 %, Amulette du Courant d'Air 3 % ; **brumes** 4–10
- **Où le trouver** : Terrain 1 (`chasse_cerf_enchante_1`, 3 groupes) · Terrain 2 (`chasse_cerf_enchante_2`, 3 groupes) · Terrain 3 (`chasse_cerf_enchante_3`, 3 groupes) · Terrain 4 (`chasse_cerf_enchante_4`, 3 groupes) · Repaire de Grand cerf de la Lisière (`chasse_cerf_enchante_boss`, 1 groupe) · Futaie ancienne (`sylvebrume_1_0`, 3 groupes, dont 2 au hasard) · Bosquet des Cerfs (`sylvebrume_2_0`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 40 | 115 | 51 | 2 | 2 |

#### Grand cerf de la Lisière *(élite de la famille Cerf enchanté)*

*Les elfes le saluent, les humains le chassent, les poètes lui écrivent. Il n'aime aucun des trois.*

- **Palier** : 2 ; **8 PA, 5 PM** ; IA basique
- **Résistances** : Tempête +30 %, Flamme -5 %, Acier +10 %
- **Sorts** : Coup de ramure, Éclat sylvestre, Charge du grand cerf
- **Butin** : Poil scintillant 90 % (×2–4), Bois de cerf enchanté 60 % (×1–2), Coiffe du Courant d'Air 8 %, Cape du Courant d'Air 8 %, Amulette du Courant d'Air 8 % ; **brumes** 12–30
- **Où le trouver** : Terrain 1 (`chasse_cerf_enchante_1`, apparition spontanée) · Terrain 2 (`chasse_cerf_enchante_2`, apparition spontanée) · Terrain 3 (`chasse_cerf_enchante_3`, apparition spontanée) · Terrain 4 (`chasse_cerf_enchante_4`, apparition spontanée) · Repaire de Grand cerf de la Lisière (`chasse_cerf_enchante_boss`, apparition spontanée) · Futaie ancienne (`sylvebrume_1_0`, apparition spontanée) · Bosquet des Cerfs (`sylvebrume_2_0`, apparition spontanée)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 90 | 150 | 150 | 20 | 20 |

#### Limace gourmande *(famille)*

*Elle mange les Mycéliens, qui en font tout un drame. Et le racontent à tout le monde.*

- **Palier** : 1 ; **5 PA, 3 PM** ; IA basique
- **Résistances** : Givre +15 %, Flamme -10 %
- **Sorts** : Bave froide, Suçon
- **Butin** : Bave de limace 60 % (×1–2), Mucus épais 15 % ; **brumes** 1–4
- **Où le trouver** : Terrain 1 (`chasse_limace_gourmande_1`, 3 groupes) · Terrain 2 (`chasse_limace_gourmande_2`, 3 groupes) · Terrain 3 (`chasse_limace_gourmande_3`, 3 groupes) · Terrain 4 (`chasse_limace_gourmande_4`, 3 groupes) · Repaire de Limace reine (`chasse_limace_gourmande_boss`, 1 groupe) · Rond des Rumeurs (`sylvebrume_3_0`, 3 groupes, dont 2 au hasard) · Souche-Relais (`sylvebrume_3_1`, 2 groupes, dont 1 au hasard) · Sous-bois des Spores (`sylvebrume_4_0`, 3 groupes, dont 1 au hasard)

| PV | Init. | XP | Percep. |
|---|---|---|---|
| 16 | 60 | 14 | 4 |

#### Limace reine *(élite de la famille Limace gourmande)*

*Elle a mangé un cèpe entier. Le cèpe ne s'en est jamais remis, elle si.*

- **Palier** : 1 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Givre +20 %, Flamme -5 %
- **Sorts** : Bave froide, Suçon, Bavardage
- **Butin** : Bave de limace 90 % (×2–4), Mucus épais 60 % (×1–2) ; **brumes** 5–12
- **Où le trouver** : Terrain 1 (`chasse_limace_gourmande_1`, apparition spontanée) · Terrain 2 (`chasse_limace_gourmande_2`, apparition spontanée) · Terrain 3 (`chasse_limace_gourmande_3`, apparition spontanée) · Terrain 4 (`chasse_limace_gourmande_4`, apparition spontanée) · Repaire de Limace reine (`chasse_limace_gourmande_boss`, apparition spontanée) · Rond des Rumeurs (`sylvebrume_3_0`, apparition spontanée) · Souche-Relais (`sylvebrume_3_1`, apparition spontanée) · Sous-bois des Spores (`sylvebrume_4_0`, apparition spontanée)

| PV | Init. | XP | Percep. |
|---|---|---|---|
| 34 | 80 | 40 | 10 |

#### Morille grincheuse *(famille)*

*Elle pousse à l'ombre, elle râle à l'ombre, elle mord à l'ombre.*

- **Palier** : 1 ; **5 PA, 2 PM** ; IA basique
- **Résistances** : Givre +15 %, Tempête +10 %, Flamme -20 %
- **Sorts** : Spores, Bouderie
- **Butin** : Chapeau de morille 60 % (×1–2), Spores grincheuses 12 %, Coiffe du Mauvais Œil 2 %, Cape du Mauvais Œil 2 %, Amulette du Mauvais Œil 2 % ; **brumes** 3–5
- **Où le trouver** : Terrain 1 (`chasse_morille_grincheuse_1`, 3 groupes) · Terrain 2 (`chasse_morille_grincheuse_2`, 3 groupes) · Terrain 3 (`chasse_morille_grincheuse_3`, 3 groupes) · Terrain 4 (`chasse_morille_grincheuse_4`, 3 groupes) · Repaire de Vieille Morille rancunière (`chasse_morille_grincheuse_boss`, 1 groupe) · Clairière de la Lisière (`sylvebrume_0_0`, 3 groupes, dont 2 au hasard) · Sous-bois moussu (`sylvebrume_0_1`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP |
|---|---|---|
| 14 | 40 | 8 |

#### Vieille Morille rancunière *(élite de la famille Morille grincheuse)*

*Elle se souvient de chaque pied qui l'a écrasée depuis trois siècles. Elle a une liste.*

- **Palier** : 1 ; **6 PA, 2 PM** ; IA basique
- **Résistances** : Givre +25 %, Tempête +20 %, Acier +10 %, Flamme -15 %
- **Sorts** : Spores, Bouderie, Nuage de rancune
- **Butin** : Chapeau de morille 90 % (×2–4), Spores grincheuses 48 %, Coiffe du Mauvais Œil 12 %, Cape du Mauvais Œil 12 %, Amulette du Mauvais Œil 12 % ; **brumes** 8–12
- **Où le trouver** : Terrain 1 (`chasse_morille_grincheuse_1`, apparition spontanée) · Terrain 2 (`chasse_morille_grincheuse_2`, apparition spontanée) · Terrain 3 (`chasse_morille_grincheuse_3`, apparition spontanée) · Terrain 4 (`chasse_morille_grincheuse_4`, apparition spontanée) · Repaire de Vieille Morille rancunière (`chasse_morille_grincheuse_boss`, apparition spontanée) · Clairière de la Lisière (`sylvebrume_0_0`, apparition spontanée) · Sous-bois moussu (`sylvebrume_0_1`, apparition spontanée)

| PV | Init. | XP | Percep. |
|---|---|---|---|
| 54 | 70 | 80 | 30 |

#### Vesse-de-loup bavarde *(famille)*

*Champignon sauvage qui crache des spores en racontant sa vie. Elle n'a rien vécu.*

- **Palier** : 1 ; **6 PA, 2 PM** ; IA distance
- **Résistances** : Givre +15 %, Acier +5 %, Flamme -15 %
- **Sorts** : Nuage de spores, Bavardage
- **Butin** : Spores bavardes 55 % (×1–2), Chapeau de vesse 15 % ; **brumes** 3–8
- **Où le trouver** : Terrain 1 (`chasse_vesse_de_loup_bavarde_1`, 3 groupes) · Terrain 2 (`chasse_vesse_de_loup_bavarde_2`, 3 groupes) · Terrain 3 (`chasse_vesse_de_loup_bavarde_3`, 3 groupes) · Terrain 4 (`chasse_vesse_de_loup_bavarde_4`, 3 groupes) · Repaire de Pied-de-Mouton ancestral (`chasse_vesse_de_loup_bavarde_boss`, 1 groupe) · Souche-Relais (`sylvebrume_3_1`, 3 groupes, dont 2 au hasard) · Cave à champignons (`sylvebrume_3_2`, 1 groupe) · Sous-bois des Spores (`sylvebrume_4_0`, 3 groupes, dont 1 au hasard) · Humus profond (`sylvebrume_4_1`, 2 groupes, dont 2 au hasard)

| PV | Init. | XP | Intel. | Percep. |
|---|---|---|---|---|
| 24 | 75 | 30 | 4 | 6 |

#### Pied-de-Mouton ancestral *(élite de la famille Vesse-de-loup bavarde)*

*Le plus vieux champignon du bois. Il connaît tous les ragots depuis le premier.*

- **Palier** : 2 ; **7 PA, 2 PM** ; IA soutien
- **Résistances** : Givre +20 %, Acier +10 %, Flamme -10 %
- **Sorts** : Nuage de spores, Bavardage, Ragot
- **Butin** : Spores bavardes 90 % (×2–4), Chapeau de vesse 60 % (×1–2) ; **brumes** 12–26
- **Où le trouver** : Terrain 1 (`chasse_vesse_de_loup_bavarde_1`, apparition spontanée) · Terrain 2 (`chasse_vesse_de_loup_bavarde_2`, apparition spontanée) · Terrain 3 (`chasse_vesse_de_loup_bavarde_3`, apparition spontanée) · Terrain 4 (`chasse_vesse_de_loup_bavarde_4`, apparition spontanée) · Repaire de Pied-de-Mouton ancestral (`chasse_vesse_de_loup_bavarde_boss`, apparition spontanée) · Souche-Relais (`sylvebrume_3_1`, apparition spontanée) · Cave à champignons (`sylvebrume_3_2`, apparition spontanée) · Sous-bois des Spores (`sylvebrume_4_0`, apparition spontanée) · Humus profond (`sylvebrume_4_1`, apparition spontanée)

| PV | Init. | XP | Intel. | Percep. |
|---|---|---|---|---|
| 80 | 100 | 150 | 10 | 20 |

#### Élémentaire mal éclos *(famille)*

*Un Arkhé raté qui hésite encore. Il hésite en vous frappant.*

- **Palier** : 1 ; **6 PA, 3 PM** ; IA distance
- **Résistances** : Flamme +10 %, Givre +10 %, Acier -10 %, Tempête -10 %
- **Sorts** : Jet de flamme, Jet de givre
- **Butin** : Fragment indécis 55 % (×1–2), Larme de source 15 % ; **brumes** 3–8
- **Où le trouver** : Terrain 1 (`chasse_elementaire_mal_eclos_1`, 3 groupes) · Terrain 2 (`chasse_elementaire_mal_eclos_2`, 3 groupes) · Terrain 3 (`chasse_elementaire_mal_eclos_3`, 3 groupes) · Terrain 4 (`chasse_elementaire_mal_eclos_4`, 3 groupes) · Repaire de Grand Mal-Éclos (`chasse_elementaire_mal_eclos_boss`, 1 groupe) · Brasier source (`sylvebrume_0_-2`, 3 groupes, dont 2 au hasard) · Glacier source (`sylvebrume_0_-3`, 1 groupe) · Forge source (`sylvebrume_1_-1`, 3 groupes, dont 1 au hasard) · Orage source (`sylvebrume_1_-2`, 2 groupes, dont 2 au hasard)

| PV | Init. | XP | Intel. | Percep. |
|---|---|---|---|---|
| 26 | 80 | 30 | 6 | 6 |

#### Grand Mal-Éclos *(élite de la famille Élémentaire mal éclos)*

*Il a essayé les quatre éléments. Il les a tous ratés, mais en grand.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA distance
- **Résistances** : Flamme +15 %, Givre +15 %, Acier +5 %, Tempête +5 %
- **Sorts** : Jet de flamme, Jet de givre, Crise d'identité
- **Butin** : Fragment indécis 90 % (×2–4), Larme de source 60 % (×1–2) ; **brumes** 12–26
- **Où le trouver** : Terrain 1 (`chasse_elementaire_mal_eclos_1`, apparition spontanée) · Terrain 2 (`chasse_elementaire_mal_eclos_2`, apparition spontanée) · Terrain 3 (`chasse_elementaire_mal_eclos_3`, apparition spontanée) · Terrain 4 (`chasse_elementaire_mal_eclos_4`, apparition spontanée) · Repaire de Grand Mal-Éclos (`chasse_elementaire_mal_eclos_boss`, apparition spontanée) · Brasier source (`sylvebrume_0_-2`, apparition spontanée) · Glacier source (`sylvebrume_0_-3`, apparition spontanée) · Forge source (`sylvebrume_1_-1`, apparition spontanée) · Orage source (`sylvebrume_1_-2`, apparition spontanée)

| PV | Init. | XP | Intel. | Percep. |
|---|---|---|---|---|
| 85 | 105 | 150 | 18 | 18 |

#### Étincelle folle *(famille)*

*Un élémentaire si petit qu'il n'a pas eu le temps de choisir entre le feu et l'orage. Alors il fait les deux.*

- **Palier** : 1 ; **5 PA, 4 PM** ; IA basique
- **Résistances** : Flamme +15 %, Tempête +15 %, Givre -15 %
- **Sorts** : Crépitement, Saut
- **Butin** : Étincelle captive 60 % (×1–2), Braise vive 15 % ; **brumes** 1–4
- **Où le trouver** : Terrain 1 (`chasse_etincelle_folle_1`, 3 groupes) · Terrain 2 (`chasse_etincelle_folle_2`, 3 groupes) · Terrain 3 (`chasse_etincelle_folle_3`, 3 groupes) · Terrain 4 (`chasse_etincelle_folle_4`, 3 groupes) · Repaire de Grande Étincelle (`chasse_etincelle_folle_boss`, 1 groupe) · Bassin des Éclosions (`sylvebrume_0_-1`, 3 groupes, dont 2 au hasard) · Brasier source (`sylvebrume_0_-2`, 2 groupes, dont 1 au hasard) · Forge source (`sylvebrume_1_-1`, 3 groupes, dont 1 au hasard)

| PV | Init. | XP | Intel. | Agi. |
|---|---|---|---|---|
| 14 | 90 | 14 | 3 | 3 |

#### Grande Étincelle *(élite de la famille Étincelle folle)*

*Elle a réuni trois étincelles. Elles ne sont toujours pas d'accord.*

- **Palier** : 1 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Flamme +20 %, Tempête +20 %, Givre -10 %
- **Sorts** : Crépitement, Saut, Jet de flamme
- **Butin** : Étincelle captive 90 % (×2–4), Braise vive 60 % (×1–2) ; **brumes** 5–12
- **Où le trouver** : Terrain 1 (`chasse_etincelle_folle_1`, apparition spontanée) · Terrain 2 (`chasse_etincelle_folle_2`, apparition spontanée) · Terrain 3 (`chasse_etincelle_folle_3`, apparition spontanée) · Terrain 4 (`chasse_etincelle_folle_4`, apparition spontanée) · Repaire de Grande Étincelle (`chasse_etincelle_folle_boss`, apparition spontanée) · Bassin des Éclosions (`sylvebrume_0_-1`, apparition spontanée) · Brasier source (`sylvebrume_0_-2`, apparition spontanée) · Forge source (`sylvebrume_1_-1`, apparition spontanée)

| PV | Init. | XP | Intel. | Agi. |
|---|---|---|---|---|
| 30 | 110 | 40 | 8 | 8 |

#### Bûcheron de Brumerive *(famille)*

*Il a un bon de coupe signé à Hautepierre et une hache aiguisée. Les elfes ont des flèches. Le débat est ouvert.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +10 %, Givre +5 %, Tempête -10 %
- **Sorts** : Coup de cognée, Attention, ça tombe !
- **Butin** : Copeaux de bois 55 % (×1–3), Bon de coupe 12 %, Anneau de l'Enfant de Chœur 3 %, Ceinture de l'Enfant de Chœur 3 %, Bottes de l'Enfant de Chœur 3 %, Coiffe du Bedeau Zélé 3 %, Cape du Bedeau Zélé 3 %, Amulette du Bedeau Zélé 3 %, Masse du Bedeau Zélé 2 % ; **brumes** 8–19
- **Où le trouver** : Terrain 1 (`chasse_bucheron_de_brumerive_1`, 3 groupes) · Terrain 2 (`chasse_bucheron_de_brumerive_2`, 3 groupes) · Terrain 3 (`chasse_bucheron_de_brumerive_3`, 3 groupes) · Terrain 4 (`chasse_bucheron_de_brumerive_4`, 3 groupes) · Repaire de Abatteur en chef (`chasse_bucheron_de_brumerive_boss`, 1 groupe) · Coupe rase (`sylvebrume_1_1`, 3 groupes, dont 2 au hasard) · Toiles grises (`sylvebrume_1_2`, 1 groupe) · Scierie de Brumerive (`sylvebrume_2_1`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force |
|---|---|---|---|
| 59 | 95 | 102 | 32 |

#### Abatteur en chef *(élite de la famille Bûcheron de Brumerive)*

*Il a abattu Vieux-Branchu, mille ans d'âge, en une matinée. Il en a fait un banc. Personne ne s'assoit dessus.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +20 %, Givre +15 %, Flamme +10 %, Tempête -5 %
- **Sorts** : Coup de cognée, Attention, ça tombe !, Souche piégée
- **Butin** : Copeaux de bois 88 % (×2–5), Bon de coupe 48 %, Anneau de l'Enfant de Chœur 13 %, Ceinture de l'Enfant de Chœur 13 %, Bottes de l'Enfant de Chœur 13 %, Coiffe du Bedeau Zélé 13 %, Cape du Bedeau Zélé 13 %, Amulette du Bedeau Zélé 13 %, Masse du Bedeau Zélé 10 % ; **brumes** 20–48
- **Où le trouver** : Terrain 1 (`chasse_bucheron_de_brumerive_1`, apparition spontanée) · Terrain 2 (`chasse_bucheron_de_brumerive_2`, apparition spontanée) · Terrain 3 (`chasse_bucheron_de_brumerive_3`, apparition spontanée) · Terrain 4 (`chasse_bucheron_de_brumerive_4`, apparition spontanée) · Repaire de Abatteur en chef (`chasse_bucheron_de_brumerive_boss`, apparition spontanée) · Coupe rase (`sylvebrume_1_1`, apparition spontanée) · Toiles grises (`sylvebrume_1_2`, apparition spontanée) · Scierie de Brumerive (`sylvebrume_2_1`, apparition spontanée)

| PV | Init. | XP | Force |
|---|---|---|---|
| 153 | 115 | 266 | 54 |

#### Gardien de source *(famille)*

*Il garde la source depuis toujours. Il ne sait plus contre qui.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +25 %, Givre +15 %, Flamme -15 %
- **Sorts** : Coup de source, Jaillissement
- **Butin** : Galet de source 50 % (×1–2), Noyau de gardien 12 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_gardien_de_source_1`, 3 groupes) · Terrain 2 (`chasse_gardien_de_source_2`, 3 groupes) · Terrain 3 (`chasse_gardien_de_source_3`, 3 groupes) · Terrain 4 (`chasse_gardien_de_source_4`, 3 groupes) · Repaire de Gardien du Puits (`chasse_gardien_de_source_boss`, 1 groupe) · Brasier source (`sylvebrume_0_-2`, 1 groupe) · Glacier source (`sylvebrume_0_-3`, 3 groupes, dont 1 au hasard) · Orage source (`sylvebrume_1_-2`, 3 groupes, dont 2 au hasard) · Puits des Origines (`sylvebrume_1_-3`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 55 | 95 | 110 | 18 | 14 |

#### Gardien du Puits *(élite de la famille Gardien de source)*

*Le plus ancien des gardiens. Il a vu naître le premier Arkhé, et s'en souvient mal.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +30 %, Givre +20 %, Flamme -10 %
- **Sorts** : Coup de source, Jaillissement, Crise d'identité
- **Butin** : Galet de source 90 % (×2–4), Noyau de gardien 50 % (×1–2) ; **brumes** 20–40
- **Où le trouver** : Terrain 1 (`chasse_gardien_de_source_1`, apparition spontanée) · Terrain 2 (`chasse_gardien_de_source_2`, apparition spontanée) · Terrain 3 (`chasse_gardien_de_source_3`, apparition spontanée) · Terrain 4 (`chasse_gardien_de_source_4`, apparition spontanée) · Repaire de Gardien du Puits (`chasse_gardien_de_source_boss`, apparition spontanée) · Brasier source (`sylvebrume_0_-2`, apparition spontanée) · Glacier source (`sylvebrume_0_-3`, apparition spontanée) · Orage source (`sylvebrume_1_-2`, apparition spontanée) · Puits des Origines (`sylvebrume_1_-3`, apparition spontanée)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 115 | 110 | 230 | 28 | 22 |

#### L'Indécis *(boss)*

*Le premier Arkhé, qui n'a jamais choisi son élément. Il y réfléchit encore. Depuis l'aube des temps.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +30 %, Flamme +15 %, Givre +15 %, Tempête +15 %
- **Sorts** : Coup d'acier, Jaillissement
- **Phase 1** (à 70 % PV) : apprend Bourrasque, Jet de givre ; +1 Portée (3 t.). Message : « Non… la Tempête ! Ou le Givre ? » L'Indécis recule pour réfléchir.
- **Phase 2** (à 30 % PV) : apprend Finalement, le feu ! ; +2 PM (3 t.) ; +20 % dégâts infligés (3 t.). Message : « Finalement, le feu ! » L'Indécis a choisi. Enfin.
- **Butin** : Cœur de l'Indécis 100 % ; **brumes** 90–150
- **Où le trouver** : Puits des Origines (`sylvebrume_1_-3`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 300 | 100 | 760 | 20 | 20 |

#### La Mère-Toile *(boss)*

*Elle tisse depuis l'Âge de l'Aube et n'a jamais fini un seul napperon. Depuis que la Cendre tombe, elle tisse plus vite, et plus noir.*

- **Palier** : 2 ; **7 PA, 4 PM** ; IA basique
- **Résistances** : Givre +30 %, Impie +15 %, Tempête +10 %, Acier +5 %, Flamme -20 %
- **Sorts** : Venin ancestral, Morsure glacée, Toile collante
- **Phase 1** (à 65 % PV) : apprend Toile géante ; +2 PM (3 t.). Message : La Mère-Toile court sur ses fils et tisse la clairière entière.
- **Phase 2** (à 35 % PV) : +30 Résistance Flamme (3 t.) ; +20 Résistance Acier (3 t.). Message : « Mes petites ! … Ah, non : elles sont toutes à la Lisière, à embêter les elfes. » Elle s'emmaillote dans sa soie.
- **Phase 3** (à 10 % PV) : +40 Perception (3 t.) ; +20 % Critique (3 t.). Message : Elle file un dernier fil… et décide qu'elle a assez tissé pour aujourd'hui.
- **Butin** : Soie de la Mère-Toile 100 % ; **brumes** 80–140
- **Où le trouver** : Cœur de la Toile (`sylvebrume_0_2`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Percep. | Agi. |
|---|---|---|---|---|
| 300 | 130 | 720 | 25 | 25 |

#### La Rumeur *(boss)*

*Un ragot devenu si gros qu'il a pris corps dans le réseau. Personne ne sait d'où il vient. Tout le monde le répète.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA distance
- **Résistances** : Givre +25 %, Acier +15 %, Flamme -20 %
- **Sorts** : On dit que…, Bavardage, Nuage de spores
- **Phase 1** (à 70 % PV) : apprend Il paraît que…, Ragot ; +1 Portée (3 t.). Message : « Il paraît que… » La Rumeur se faufile de champignon en champignon.
- **Phase 2** (à 30 % PV) : apprend Tout le monde le sait !, Étreinte racinaire ; +1 PM (3 t.) ; +20 Résistance Acier (3 t.) ; +20 Résistance Flamme (3 t.) ; +20 Résistance Givre (3 t.) ; +20 Résistance Tempête (3 t.). Message : « Tout le monde le sait ! » La Rumeur vous serre de près.
- **Butin** : Écho de la Rumeur 100 % ; **brumes** 90–150
- **Où le trouver** : Cœur du Réseau (`sylvebrume_4_2`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 300 | 105 | 760 | 18 | 22 |

#### Mycélium errant *(famille)*

*Un réseau de filaments qui s'est perdu. Il cherche à se reconnecter. À vous, de préférence.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +20 %, Givre +10 %, Flamme -15 %
- **Sorts** : Filaments, Étreinte racinaire
- **Butin** : Filament blanc 50 % (×1–2), Motte d'humus 12 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_mycelium_errant_1`, 3 groupes) · Terrain 2 (`chasse_mycelium_errant_2`, 3 groupes) · Terrain 3 (`chasse_mycelium_errant_3`, 3 groupes) · Terrain 4 (`chasse_mycelium_errant_4`, 3 groupes) · Repaire de Grand Réseau errant (`chasse_mycelium_errant_boss`, 1 groupe) · Souche-Relais (`sylvebrume_3_1`, 1 groupe) · Cave à champignons (`sylvebrume_3_2`, 3 groupes, dont 1 au hasard) · Humus profond (`sylvebrume_4_1`, 3 groupes, dont 2 au hasard) · Cœur du Réseau (`sylvebrume_4_2`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 55 | 95 | 110 | 18 | 14 |

#### Grand Réseau errant *(élite de la famille Mycélium errant)*

*Tout un pan du réseau qui s'est mis à marcher. Il entend tout ce que vous pensez. Ou presque.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +25 %, Givre +15 %, Flamme -10 %
- **Sorts** : Filaments, Étreinte racinaire, Bavardage
- **Butin** : Filament blanc 90 % (×2–4), Motte d'humus 50 % (×1–2) ; **brumes** 20–40
- **Où le trouver** : Terrain 1 (`chasse_mycelium_errant_1`, apparition spontanée) · Terrain 2 (`chasse_mycelium_errant_2`, apparition spontanée) · Terrain 3 (`chasse_mycelium_errant_3`, apparition spontanée) · Terrain 4 (`chasse_mycelium_errant_4`, apparition spontanée) · Repaire de Grand Réseau errant (`chasse_mycelium_errant_boss`, apparition spontanée) · Souche-Relais (`sylvebrume_3_1`, apparition spontanée) · Cave à champignons (`sylvebrume_3_2`, apparition spontanée) · Humus profond (`sylvebrume_4_1`, apparition spontanée) · Cœur du Réseau (`sylvebrume_4_2`, apparition spontanée)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 110 | 110 | 230 | 28 | 22 |

#### Tisseuse de brume *(famille)*

*Une araignée grosse comme un poney, qui tisse le brouillard de Sylvebrume. Les elfes disent que c'est poétique. De loin.*

- **Palier** : 2 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Givre +20 %, Impie +10 %, Flamme -15 %
- **Sorts** : Morsure glacée, Toile collante
- **Butin** : Fil de brume 55 % (×1–3), Crochet d'araignée 12 %, Coiffe du Bonhomme de Neige 3 %, Cape du Bonhomme de Neige 3 %, Amulette du Bonhomme de Neige 3 %, Coiffe du Yéti Frileux 3 %, Cape du Yéti Frileux 3 %, Amulette du Yéti Frileux 3 %, Bâton du Yéti Frileux 2 % ; **brumes** 9–21
- **Où le trouver** : Terrain 1 (`chasse_tisseuse_de_brume_1`, 3 groupes) · Terrain 2 (`chasse_tisseuse_de_brume_2`, 3 groupes) · Terrain 3 (`chasse_tisseuse_de_brume_3`, 3 groupes) · Terrain 4 (`chasse_tisseuse_de_brume_4`, 3 groupes) · Repaire de Grande Tisseuse (`chasse_tisseuse_de_brume_boss`, 1 groupe) · Cœur de la Toile (`sylvebrume_0_2`, 3 groupes, dont 2 au hasard) · Toiles grises (`sylvebrume_1_2`, 4 groupes, dont 2 au hasard) · Orée du Sud (`sylvebrume_2_2`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Percep. | Agi. |
|---|---|---|---|---|
| 54 | 115 | 110 | 40 | 40 |

#### Grande Tisseuse *(élite de la famille Tisseuse de brume)*

*Sa toile couvre trois clairières. Elle a oublié où elle a rangé la dernière proie.*

- **Palier** : 3 ; **7 PA, 4 PM** ; IA basique
- **Résistances** : Givre +30 %, Impie +20 %, Acier +10 %, Flamme -10 %
- **Sorts** : Morsure glacée, Toile collante, Cocon
- **Butin** : Fil de brume 88 % (×2–5), Crochet d'araignée 48 %, Coiffe du Bonhomme de Neige 13 %, Cape du Bonhomme de Neige 13 %, Amulette du Bonhomme de Neige 13 %, Coiffe du Yéti Frileux 13 %, Cape du Yéti Frileux 13 %, Amulette du Yéti Frileux 13 %, Bâton du Yéti Frileux 10 % ; **brumes** 22–52
- **Où le trouver** : Terrain 1 (`chasse_tisseuse_de_brume_1`, apparition spontanée) · Terrain 2 (`chasse_tisseuse_de_brume_2`, apparition spontanée) · Terrain 3 (`chasse_tisseuse_de_brume_3`, apparition spontanée) · Terrain 4 (`chasse_tisseuse_de_brume_4`, apparition spontanée) · Repaire de Grande Tisseuse (`chasse_tisseuse_de_brume_boss`, apparition spontanée) · Cœur de la Toile (`sylvebrume_0_2`, apparition spontanée) · Toiles grises (`sylvebrume_1_2`, apparition spontanée) · Orée du Sud (`sylvebrume_2_2`, apparition spontanée)

| PV | Init. | XP | Percep. | Agi. |
|---|---|---|---|---|
| 144 | 140 | 299 | 66 | 66 |

#### Arbre calciné *(variante corrompue de Arbre vivant)*

*Un arbre vivant que la première pluie de cendre a brûlé debout. Il marche encore, il fume, et il est de très mauvaise humeur.*

- **Palier** : 3 ; **7 PA, 1 PM** ; IA basique
- **Résistances** : Acier +25 %, Flamme +30 %, Givre -20 %, Sacré -10 %
- **Sorts** : Coup de branche, Racines, Pluie de cendres
- **Butin** : Écorce calcinée 50 % (×1–2), Sève brûlante 50 % (×1–2), Nœud de braise 3 %, Anneau du Yéti Frileux 4 %, Ceinture du Yéti Frileux 4 %, Bottes du Yéti Frileux 4 % ; **brumes** 21–47
- **Où le trouver** : Bois-Corbeau (`hautepierre_1_0`, 1 groupe) · Colline Pelée (`hautepierre_3_0`, 2 groupes, dont 2 au hasard) · Cœur de la Toile (`sylvebrume_0_2`, 1 groupe, dont 1 après La Mère-Toile)

| PV | Init. | XP | Force | Intel. | Percep. |
|---|---|---|---|---|---|
| 148 | 45 | 322 | 38 | 38 | 38 |

### Hautepierre

#### Corbac espion *(famille)*

*Un corbeau au service de la Cendre, avec une longue-vue en bandoulière. Il note tout ce que vous faites, surtout les bêtises.*

- **Palier** : 3 ; **6 PA, 5 PM** ; IA distance
- **Résistances** : Tempête +25 %, Flamme +5 %, Acier -10 %
- **Sorts** : Coup de bec, Piqué
- **Butin** : Plume de corbac 55 % (×1–3), Message intercepté 12 %, Anneau du Coup de Vent 3 %, Ceinture du Coup de Vent 3 %, Bottes du Coup de Vent 3 % ; **brumes** 15–34
- **Où le trouver** : Terrain 1 (`chasse_corbac_espion_1`, 3 groupes) · Terrain 2 (`chasse_corbac_espion_2`, 3 groupes) · Terrain 3 (`chasse_corbac_espion_3`, 3 groupes) · Terrain 4 (`chasse_corbac_espion_4`, 3 groupes) · Repaire de Corbac chef espion (`chasse_corbac_espion_boss`, 1 groupe) · Bois-Corbeau (`hautepierre_1_0`, 4 groupes, dont 2 au hasard) · Vigie aux Corbacs (`hautepierre_1_1`, 3 groupes, dont 2 au hasard) · Colline Pelée (`hautepierre_3_0`, 2 groupes, dont 1 au hasard) · Ruines de la Vieille Garde (`hautepierre_3_1`, 1 groupe, dont 1 au hasard)

| PV | Init. | XP | Agi. |
|---|---|---|---|
| 79 | 150 | 218 | 72 |

#### Corbac chef espion *(élite de la famille Corbac espion)*

*Il dirige un réseau de quatre cents corbeaux. Il connaît votre adresse, votre taille de chapeau et votre plat préféré.*

- **Palier** : 4 ; **7 PA, 5 PM** ; IA distance
- **Résistances** : Tempête +35 %, Flamme +15 %, Givre +10 %, Acier -5 %
- **Sorts** : Coup de bec, Piqué, Rapport détaillé
- **Butin** : Plume de corbac 88 % (×2–5), Message intercepté 48 %, Anneau du Coup de Vent 13 %, Ceinture du Coup de Vent 13 %, Bottes du Coup de Vent 13 %, Anneau de la Tornade Mal Lunée 8 %, Ceinture de la Tornade Mal Lunée 8 %, Bottes de la Tornade Mal Lunée 8 % ; **brumes** 38–85
- **Où le trouver** : Terrain 1 (`chasse_corbac_espion_1`, apparition spontanée) · Terrain 2 (`chasse_corbac_espion_2`, apparition spontanée) · Terrain 3 (`chasse_corbac_espion_3`, apparition spontanée) · Terrain 4 (`chasse_corbac_espion_4`, apparition spontanée) · Repaire de Corbac chef espion (`chasse_corbac_espion_boss`, apparition spontanée) · Bois-Corbeau (`hautepierre_1_0`, apparition spontanée) · Vigie aux Corbacs (`hautepierre_1_1`, apparition spontanée) · Colline Pelée (`hautepierre_3_0`, apparition spontanée) · Ruines de la Vieille Garde (`hautepierre_3_1`, apparition spontanée)

| PV | Init. | XP | Agi. |
|---|---|---|---|
| 206 | 180 | 554 | 102 |

#### Détrousseur des grands chemins *(famille)*

*Il vole les riches pour donner aux pauvres. Il est pauvre. La boucle est bouclée.*

- **Palier** : 3 ; **6 PA, 4 PM** ; IA basique
- **Résistances** : Tempête +10 %, Givre +5 %, Sacré -10 %
- **Sorts** : Coup de surin, La bourse ou la vie
- **Butin** : Bourse vide 55 % (×1–2), Carte au trésor douteuse 12 %, Coiffe du Chat Noir 3 %, Cape du Chat Noir 3 %, Amulette du Chat Noir 3 %, Dague du Chat Noir 2 % ; **brumes** 11–26
- **Où le trouver** : Terrain 1 (`chasse_detrousseur_1`, 3 groupes) · Terrain 2 (`chasse_detrousseur_2`, 3 groupes) · Terrain 3 (`chasse_detrousseur_3`, 3 groupes) · Terrain 4 (`chasse_detrousseur_4`, 3 groupes) · Repaire de Chef de bande (`chasse_detrousseur_boss`, 1 groupe) · Route de l'Ouest (`hautepierre_0_2`, 3 groupes, dont 2 au hasard) · Rives du Fleuve Gris (`hautepierre_1_3`, 1 groupe, dont 1 au hasard) · Route du Nord (`hautepierre_2_0`, 3 groupes, dont 2 au hasard) · Route de l'Est (`hautepierre_4_2`, 3 groupes, dont 1 au hasard)

| PV | Init. | XP | Percep. | Agi. |
|---|---|---|---|---|
| 67 | 135 | 151 | 26 | 26 |

#### Chef de bande *(élite de la famille Détrousseur des grands chemins)*

*Il se fait appeler « le Prince des voleurs ». Ses hommes l'appellent « le patron » ; sa mère, « Gérard ».*

- **Palier** : 3 ; **7 PA, 4 PM** ; IA basique
- **Résistances** : Tempête +20 %, Givre +15 %, Acier +10 %, Flamme +10 %, Sacré -5 %
- **Sorts** : Coup de surin, La bourse ou la vie, Embuscade
- **Butin** : Bourse vide 88 % (×2–4), Carte au trésor douteuse 48 %, Coiffe du Chat Noir 13 %, Cape du Chat Noir 13 %, Amulette du Chat Noir 13 %, Dague du Chat Noir 10 %, Coiffe du Porte-Malheur 8 %, Cape du Porte-Malheur 8 %, Amulette du Porte-Malheur 8 %, Dague du Porte-Malheur 6 % ; **brumes** 28–65
- **Où le trouver** : Terrain 1 (`chasse_detrousseur_1`, apparition spontanée) · Terrain 2 (`chasse_detrousseur_2`, apparition spontanée) · Terrain 3 (`chasse_detrousseur_3`, apparition spontanée) · Terrain 4 (`chasse_detrousseur_4`, apparition spontanée) · Repaire de Chef de bande (`chasse_detrousseur_boss`, apparition spontanée) · Route de l'Ouest (`hautepierre_0_2`, apparition spontanée) · Rives du Fleuve Gris (`hautepierre_1_3`, apparition spontanée) · Route du Nord (`hautepierre_2_0`, apparition spontanée) · Route de l'Est (`hautepierre_4_2`, apparition spontanée)

| PV | Init. | XP | Percep. | Agi. |
|---|---|---|---|---|
| 174 | 160 | 383 | 44 | 44 |

#### Troll des ponts *(famille)*

*Il garde un pont qui ne mène nulle part et réclame un péage que personne ne paie. Il a donc beaucoup de temps libre, et faim.*

- **Palier** : 3 ; **6 PA, 2 PM** ; IA basique
- **Résistances** : Acier +25 %, Givre +15 %, Flamme -20 %, Sacré -10 %
- **Sorts** : Coup de massue, Lancer de rocher
- **Butin** : Dent de troll 55 % (×1–2), Recette de troll 12 %, Anneau de l'Enclume Rancunière 3 %, Ceinture de l'Enclume Rancunière 3 %, Bottes de l'Enclume Rancunière 3 % ; **brumes** 17–40
- **Où le trouver** : Terrain 1 (`chasse_troll_des_ponts_1`, 3 groupes) · Terrain 2 (`chasse_troll_des_ponts_2`, 3 groupes) · Terrain 3 (`chasse_troll_des_ponts_3`, 3 groupes) · Terrain 4 (`chasse_troll_des_ponts_4`, 3 groupes) · Repaire de Troll gastronome (`chasse_troll_des_ponts_boss`, 1 groupe) · Vigie aux Corbacs (`hautepierre_1_1`, 1 groupe, dont 1 au hasard) · Rives du Fleuve Gris (`hautepierre_1_3`, 3 groupes, dont 2 au hasard) · Pont des Trolls (`hautepierre_2_3`, 4 groupes, dont 2 au hasard) · Gorges du Troll (`hautepierre_2_4`, 2 groupes, dont 1 au hasard)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 147 | 60 | 277 | 68 | 68 |

#### Troll gastronome *(élite de la famille Troll des ponts)*

*Il a lu un livre de cuisine. Un seul. Il l'applique à tout le monde.*

- **Palier** : 4 ; **7 PA, 2 PM** ; IA basique
- **Résistances** : Acier +35 %, Givre +25 %, Tempête +10 %, Flamme -15 %, Sacré -5 %
- **Sorts** : Coup de massue, Lancer de rocher, Marinade
- **Butin** : Dent de troll 88 % (×2–4), Recette de troll 48 %, Anneau de l'Enclume Rancunière 13 %, Ceinture de l'Enclume Rancunière 13 %, Bottes de l'Enclume Rancunière 13 %, Anneau de l'Hiver Qui Vient 8 %, Ceinture de l'Hiver Qui Vient 8 %, Bottes de l'Hiver Qui Vient 8 % ; **brumes** 42–100
- **Où le trouver** : Terrain 1 (`chasse_troll_des_ponts_1`, apparition spontanée) · Terrain 2 (`chasse_troll_des_ponts_2`, apparition spontanée) · Terrain 3 (`chasse_troll_des_ponts_3`, apparition spontanée) · Terrain 4 (`chasse_troll_des_ponts_4`, apparition spontanée) · Repaire de Troll gastronome (`chasse_troll_des_ponts_boss`, apparition spontanée) · Vigie aux Corbacs (`hautepierre_1_1`, apparition spontanée) · Rives du Fleuve Gris (`hautepierre_1_3`, apparition spontanée) · Pont des Trolls (`hautepierre_2_3`, apparition spontanée) · Gorges du Troll (`hautepierre_2_4`, apparition spontanée)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 350 | 80 | 622 | 90 | 90 |

#### Cendrillon *(famille)*

*Adepte du Souverain Cendré. Ils dansent dans la cendre et doivent rentrer avant minuit, sinon ils redeviennent des gens normaux.*

- **Palier** : 4 ; **6 PA, 3 PM** ; IA soutien
- **Résistances** : Flamme +30 %, Impie +15 %, Givre -20 %, Sacré -15 %
- **Sorts** : Cendres ardentes, Bal de minuit
- **Butin** : Cendre tiède 55 % (×1–3), Invitation au bal 12 %, Coiffe du Dragon Retraité 2 %, Cape du Dragon Retraité 2 %, Amulette du Dragon Retraité 2 %, Sceptre du Dragon Retraité 2 % ; **brumes** 21–48
- **Où le trouver** : Terrain 1 (`chasse_cendrillon_1`, 3 groupes) · Terrain 2 (`chasse_cendrillon_2`, 3 groupes) · Terrain 3 (`chasse_cendrillon_3`, 3 groupes) · Terrain 4 (`chasse_cendrillon_4`, 3 groupes) · Repaire de Marraine Cendrée (`chasse_cendrillon_boss`, 1 groupe) · Camp des Cendrillons (`hautepierre_3_3`, 4 groupes, dont 2 au hasard) · Champs du Pèle-Ennemi (`hautepierre_3_4`, 2 groupes, dont 2 au hasard) · Plaine Cendrée (`hautepierre_4_3`, 3 groupes, dont 2 au hasard) · La Brèche (`hautepierre_4_4`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Intel. |
|---|---|---|---|
| 119 | 115 | 383 | 100 |

#### Marraine Cendrée *(élite de la famille Cendrillon)*

*Elle exauce les vœux. Le vôtre était de rentrer chez vous ; elle l'a mal compris.*

- **Palier** : 4 ; **7 PA, 3 PM** ; IA soutien
- **Résistances** : Flamme +40 %, Impie +25 %, Acier +10 %, Givre -15 %, Sacré -10 %
- **Sorts** : Cendres ardentes, Bal de minuit, Coup de baguette
- **Butin** : Cendre tiède 88 % (×2–5), Invitation au bal 48 %, Coiffe du Dragon Retraité 10 %, Cape du Dragon Retraité 10 %, Amulette du Dragon Retraité 10 %, Sceptre du Dragon Retraité 8 % ; **brumes** 52–120
- **Où le trouver** : Terrain 1 (`chasse_cendrillon_1`, apparition spontanée) · Terrain 2 (`chasse_cendrillon_2`, apparition spontanée) · Terrain 3 (`chasse_cendrillon_3`, apparition spontanée) · Terrain 4 (`chasse_cendrillon_4`, apparition spontanée) · Repaire de Marraine Cendrée (`chasse_cendrillon_boss`, apparition spontanée) · Camp des Cendrillons (`hautepierre_3_3`, apparition spontanée) · Champs du Pèle-Ennemi (`hautepierre_3_4`, apparition spontanée) · Plaine Cendrée (`hautepierre_4_3`, apparition spontanée) · La Brèche (`hautepierre_4_4`, apparition spontanée)

| PV | Init. | XP | Intel. |
|---|---|---|---|
| 284 | 140 | 856 | 126 |

#### Gargouille *(famille)*

*Elle a gardé une gouttière de Hautepierre pendant trois siècles. Depuis que la Cendre tombe, elle garde rancune.*

- **Palier** : 4 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +10 %, Flamme +20 %, Givre +30 %, Tempête -15 %
- **Sorts** : Griffes de pierre, Gargouillis
- **Butin** : Éclat de gargouille 55 % (×1–3), Cœur de pierre 12 %, Coiffe de l'Hiver Qui Vient 2 %, Cape de l'Hiver Qui Vient 2 %, Amulette de l'Hiver Qui Vient 2 %, Bâton de l'Hiver Qui Vient 2 %, Anneau du Porte-Malheur 2 %, Ceinture du Porte-Malheur 2 %, Bottes du Porte-Malheur 2 % ; **brumes** 22–49
- **Où le trouver** : Terrain 1 (`chasse_gargouille_1`, 3 groupes) · Terrain 2 (`chasse_gargouille_2`, 3 groupes) · Terrain 3 (`chasse_gargouille_3`, 3 groupes) · Terrain 4 (`chasse_gargouille_4`, 3 groupes) · Repaire de Gargouille de la Grande Porte (`chasse_gargouille_boss`, 1 groupe) · Ruines de la Vieille Garde (`hautepierre_3_1`, 3 groupes, dont 2 au hasard) · Camp des Cendrillons (`hautepierre_3_3`, 1 groupe, dont 1 au hasard) · Cimetière des Gargouilles (`hautepierre_4_1`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 150 | 75 | 365 | 44 | 44 |

#### Gargouille de la Grande Porte *(élite de la famille Gargouille)*

*La plus vieille de la ville. Elle a vu passer trois rois, deux sièges et un nombre incalculable de pigeons.*

- **Palier** : 4 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +20 %, Flamme +30 %, Givre +40 %, Tempête -10 %
- **Sorts** : Griffes de pierre, Gargouillis, Regard de pierre
- **Butin** : Éclat de gargouille 88 % (×2–5), Cœur de pierre 48 %, Coiffe de l'Hiver Qui Vient 10 %, Cape de l'Hiver Qui Vient 10 %, Amulette de l'Hiver Qui Vient 10 %, Bâton de l'Hiver Qui Vient 8 %, Anneau du Porte-Malheur 10 %, Ceinture du Porte-Malheur 10 %, Bottes du Porte-Malheur 10 % ; **brumes** 55–122
- **Où le trouver** : Terrain 1 (`chasse_gargouille_1`, apparition spontanée) · Terrain 2 (`chasse_gargouille_2`, apparition spontanée) · Terrain 3 (`chasse_gargouille_3`, apparition spontanée) · Terrain 4 (`chasse_gargouille_4`, apparition spontanée) · Repaire de Gargouille de la Grande Porte (`chasse_gargouille_boss`, apparition spontanée) · Ruines de la Vieille Garde (`hautepierre_3_1`, apparition spontanée) · Camp des Cendrillons (`hautepierre_3_3`, apparition spontanée) · Cimetière des Gargouilles (`hautepierre_4_1`, apparition spontanée)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 361 | 100 | 834 | 62 | 62 |

#### Grondin, Bélier de la Brèche *(boss)*

*Un bélier de siège à tête de loup, forgé dans les Marches Cendrées. Il avance tout seul. Personne ne veut savoir comment.*

- **Palier** : 4 ; **8 PA, 2 PM** ; IA basique
- **Résistances** : Acier +35 %, Flamme +25 %, Tempête +10 %, Givre -20 %, Sacré -10 %
- **Sorts** : Coup de bélier, Éclats de porte, Élan
- **Phase 1** (à 75 % PV) : bouclier 80 (Acier) ; +20 Résistance Givre (3 t.). Message : Des mains invisibles clouent des planches neuves sur le toit du bélier. Personne ne veut savoir à qui elles sont.
- **Phase 2** (à 50 % PV) : apprend Charge de la Brèche ; +2 PM (3 t.). Message : « Grondin ! Grondin ! » scandent des voix dans la cendre. Les chaînes lâchent.
- **Phase 3** (à 20 % PV) : apprend Souffle de forge ; +40 Force (3 t.) ; −2 PM (3 t.). Message : « Trois coups ! On frappe toujours trois coups ! » Ses roues cassent ; sa tête de loup s'embrase.
- **Butin** : Éclat de cendre 100 % (×1–2), Coiffe du Seigneur des Enclumes 8 %, Cape du Seigneur des Enclumes 8 %, Amulette du Seigneur des Enclumes 8 %, Marteau du Seigneur des Enclumes 6 %, Anneau de l'Inquisiteur Bienveillant 8 %, Ceinture de l'Inquisiteur Bienveillant 8 %, Bottes de l'Inquisiteur Bienveillant 8 % ; **brumes** 300–500
- **Où le trouver** : La Brèche (`hautepierre_4_4`, 1 groupe, dont 1 réapparition 45–60 s)

| PV | Init. | XP | Force |
|---|---|---|---|
| 600 | 80 | 3600 | 40 |

#### Olifant de guerre *(famille)*

*Trois tonnes, quatre défenses, et un caparaçon rouge brodé « Armée du Souverain ». Il ne sait pas lire, heureusement pour lui.*

- **Palier** : 4 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +30 %, Tempête +20 %, Flamme +10 %, Givre -15 %
- **Sorts** : Charge d'olifant, Barrissement
- **Butin** : Cuir d'olifant 55 % (×1–2), Ivoire d'olifant 12 %, Anneau du Seigneur des Enclumes 2 %, Ceinture du Seigneur des Enclumes 2 %, Bottes du Seigneur des Enclumes 2 %, Coiffe de la Tornade Mal Lunée 2 %, Cape de la Tornade Mal Lunée 2 %, Amulette de la Tornade Mal Lunée 2 %, Arc de la Tornade Mal Lunée 2 % ; **brumes** 29–68
- **Où le trouver** : Terrain 1 (`chasse_olifant_de_guerre_1`, 3 groupes) · Terrain 2 (`chasse_olifant_de_guerre_2`, 3 groupes) · Terrain 3 (`chasse_olifant_de_guerre_3`, 3 groupes) · Terrain 4 (`chasse_olifant_de_guerre_4`, 3 groupes) · Repaire de Olifant-tour (`chasse_olifant_de_guerre_boss`, 1 groupe) · Camp des Cendrillons (`hautepierre_3_3`, 1 groupe) · Champs du Pèle-Ennemi (`hautepierre_3_4`, 4 groupes, dont 2 au hasard) · La Brèche (`hautepierre_4_4`, 3 groupes, dont 2 au hasard)

| PV | Init. | XP | Force |
|---|---|---|---|
| 268 | 70 | 588 | 116 |

#### Olifant-tour *(élite de la famille Olifant de guerre)*

*Un olifant qui porte une tour sur le dos. Dans la tour, personne. Il l'a gardée par habitude.*

- **Palier** : 5 ; **8 PA, 3 PM** ; IA basique
- **Résistances** : Acier +40 %, Tempête +30 %, Flamme +20 %, Givre -10 %
- **Sorts** : Charge d'olifant, Barrissement, Piétinement
- **Butin** : Cuir d'olifant 88 % (×2–4), Ivoire d'olifant 48 %, Anneau du Seigneur des Enclumes 10 %, Ceinture du Seigneur des Enclumes 10 %, Bottes du Seigneur des Enclumes 10 %, Coiffe de la Tornade Mal Lunée 10 %, Cape de la Tornade Mal Lunée 10 %, Amulette de la Tornade Mal Lunée 10 %, Arc de la Tornade Mal Lunée 8 % ; **brumes** 72–170
- **Où le trouver** : Terrain 1 (`chasse_olifant_de_guerre_1`, apparition spontanée) · Terrain 2 (`chasse_olifant_de_guerre_2`, apparition spontanée) · Terrain 3 (`chasse_olifant_de_guerre_3`, apparition spontanée) · Terrain 4 (`chasse_olifant_de_guerre_4`, apparition spontanée) · Repaire de Olifant-tour (`chasse_olifant_de_guerre_boss`, apparition spontanée) · Camp des Cendrillons (`hautepierre_3_3`, apparition spontanée) · Champs du Pèle-Ennemi (`hautepierre_3_4`, apparition spontanée) · La Brèche (`hautepierre_4_4`, apparition spontanée)

| PV | Init. | XP | Force |
|---|---|---|---|
| 605 | 90 | 1228 | 138 |

### La Cendre

#### Le Souverain Cendré *(boss)*

*Celui qui veut asservir le monde. Pour l'instant, il garde son trône et attend les imprudents.*

- **Palier** : 5 ; **12 PA, 3 PM** ; IA basique
- **Résistances** : Flamme +50 %, Acier +25 %, Tempête +25 %, Givre -10 %
- **Sorts** : Lame de cendre, Souffle cendré, Brasier
- **Butin** : Fragment de cendre 100 %, Anneau du Dragon Retraité 8 %, Ceinture du Dragon Retraité 8 %, Bottes du Dragon Retraité 8 %, Coiffe de l'Inquisiteur Bienveillant 8 %, Cape de l'Inquisiteur Bienveillant 8 %, Amulette de l'Inquisiteur Bienveillant 8 %, Masse de l'Inquisiteur Bienveillant 6 % ; **brumes** 500–800
- **Où le trouver** : Trône de Cendre (élite) (`cendre_0_0`, 1 groupe, dont 1 réapparition 300 s)

| PV | Init. | XP |
|---|---|---|
| 900 | 300 | 3000 |

### Ailleurs

#### Colombe baptiste *(famille)*

*Elle bénit d'un coup de bec, puis s'enfuit à tire-d'aile.*

- **Palier** : 1 ; **4 PA, 10 PM** ; IA distance
- **Résistances** : aucune
- **Sorts** : Baptême express
- **Butin** : Plume de colombe 50 %, Bec de colombe 10 %, Squelette de colombe 0 % ; **brumes** 5–12
- **Où le trouver** : Premier étage (`tour_celeste_1`, 1 groupe, dont 1 réapparition 5–10 s) · Deuxième étage (`tour_celeste_2`, 1 groupe, dont 1 réapparition 5–10 s) · Troisième étage (`tour_celeste_3`, 1 groupe, dont 1 réapparition 5–10 s) · Sommet, salle de l'Archange (`tour_celeste_5`, 1 groupe, dont 1 réapparition 5–10 s)

| PV | Init. | XP |
|---|---|---|
| 30 | 140 | 70 |

#### Cupidon *(famille)*

*Un angelot à l'arc rouge. Il garde la clé de la tour et ne vise jamais le cœur.*

- **Palier** : 1 ; **4 PA, 3 PM** ; IA tireur
- **Résistances** : aucune
- **Sorts** : Flèche cupide
- **Butin** : Clé céleste 100 % ; **brumes** 2–6
- **Où le trouver** : Parvis des nuées (`celeste_0_0`, 1 groupe, dont 1 réapparition 20–30 s)

| PV | Init. | XP |
|---|---|---|
| 25 | 90 | 30 |

#### Ampa brun *(famille)*

*Le plus commun des ampas. Il le sait, et compense par le caractère.*

- **Palier** : 2 ; **6 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +20 %, Tempête +20 %, Acier -10 %, Givre -10 %
- **Sorts** : Plumes ardentes, Battement d'ailes
- **Butin** : Plume d'ampa brun 55 % (×1–2), Bec d'ampa brun 10 %, Cœur d'ampa brun 0 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_ampa_brun_1`, 3 groupes) · Terrain 2 (`chasse_ampa_brun_2`, 3 groupes) · Terrain 3 (`chasse_ampa_brun_3`, 3 groupes) · Terrain 4 (`chasse_ampa_brun_4`, 3 groupes) · Repaire de Grand ampa brun (`chasse_ampa_brun_boss`, 1 groupe) · Gué des Ampas (`grandesplaines_-1_1`, 2 groupes, dont 2 au hasard) · Pâturages du Vent (`grandesplaines_-2_0`, 3 groupes, dont 2 au hasard) · Hautes Herbes (`grandesplaines_-2_1`, 2 groupes, dont 1 au hasard) · Nid des Ampas (`grandesplaines_-2_2`, 2 groupes, dont 2 au hasard) · Champ des Plumes (`grandesplaines_-3_1`, 2 groupes, dont 2 au hasard) · Relais des Coursiers (`grandesplaines_0_1`, 3 groupes, dont 2 au hasard) · Piste des Caravanes (`grandesplaines_0_2`, 2 groupes, dont 2 au hasard)

| PV | Init. | XP | Intel. | Agi. |
|---|---|---|---|---|
| 45 | 110 | 110 | 14 | 14 |

#### Grand ampa brun *(élite de la famille Ampa brun)*

*Le meneur de la harde. Il court devant, il frappe devant, il mange devant.*

- **Palier** : 2 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +20 %, Tempête +20 %, Acier -10 %, Givre -10 %
- **Sorts** : Plumes ardentes, Battement d'ailes
- **Butin** : Plume d'ampa brun 90 % (×2–4), Bec d'ampa brun 30 %, Cœur d'ampa brun 1 % ; **brumes** 18–40
- **Où le trouver** : Terrain 1 (`chasse_ampa_brun_1`, apparition spontanée) · Terrain 2 (`chasse_ampa_brun_2`, apparition spontanée) · Terrain 3 (`chasse_ampa_brun_3`, apparition spontanée) · Terrain 4 (`chasse_ampa_brun_4`, apparition spontanée) · Repaire de Grand ampa brun (`chasse_ampa_brun_boss`, apparition spontanée) · Gué des Ampas (`grandesplaines_-1_1`, apparition spontanée) · Pâturages du Vent (`grandesplaines_-2_0`, apparition spontanée) · Hautes Herbes (`grandesplaines_-2_1`, apparition spontanée) · Nid des Ampas (`grandesplaines_-2_2`, apparition spontanée) · Champ des Plumes (`grandesplaines_-3_1`, apparition spontanée) · Relais des Coursiers (`grandesplaines_0_1`, apparition spontanée) · Piste des Caravanes (`grandesplaines_0_2`, apparition spontanée)

| PV | Init. | XP | Intel. | Agi. |
|---|---|---|---|---|
| 99 | 125 | 242 | 21 | 21 |

#### Ampa cramoisi *(famille)*

*Rouge sang, bec d'acier : il ne pique pas, il transperce.*

- **Palier** : 2 ; **6 PA, 5 PM** ; IA basique
- **Résistances** : Flamme -10 %, Tempête -10 %, Acier +20 %, Givre +20 %
- **Sorts** : Coup de bec, Cri glacé
- **Butin** : Plume d'ampa cramoisi 55 % (×1–2), Bec d'ampa cramoisi 10 %, Cœur d'ampa cramoisi 0 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_ampa_cramoisi_1`, 3 groupes) · Terrain 2 (`chasse_ampa_cramoisi_2`, 3 groupes) · Terrain 3 (`chasse_ampa_cramoisi_3`, 3 groupes) · Terrain 4 (`chasse_ampa_cramoisi_4`, 3 groupes) · Repaire de Grand ampa cramoisi (`chasse_ampa_cramoisi_boss`, 1 groupe) · Bout des Plaines (`grandesplaines_-1_3`, 3 groupes, dont 2 au hasard) · Nid des Ampas (`grandesplaines_-2_2`, 2 groupes, dont 2 au hasard) · Falaise Cristalline (`grandesplaines_-2_3`, 3 groupes, dont 2 au hasard) · Pierres Dressées (`grandesplaines_-3_2`, 3 groupes, dont 2 au hasard) · Plateau des Aigles-Chevaux (`grandesplaines_-4_1`, 3 groupes, dont 2 au hasard) · Collines Rousses (`grandesplaines_-4_2`, 2 groupes, dont 1 au hasard)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 45 | 110 | 110 | 14 | 14 |

#### Grand ampa cramoisi *(élite de la famille Ampa cramoisi)*

*Le meneur de la harde. Il court devant, il frappe devant, il mange devant.*

- **Palier** : 2 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Flamme -10 %, Tempête -10 %, Acier +20 %, Givre +20 %
- **Sorts** : Coup de bec, Cri glacé
- **Butin** : Plume d'ampa cramoisi 90 % (×2–4), Bec d'ampa cramoisi 30 %, Cœur d'ampa cramoisi 1 % ; **brumes** 18–40
- **Où le trouver** : Terrain 1 (`chasse_ampa_cramoisi_1`, apparition spontanée) · Terrain 2 (`chasse_ampa_cramoisi_2`, apparition spontanée) · Terrain 3 (`chasse_ampa_cramoisi_3`, apparition spontanée) · Terrain 4 (`chasse_ampa_cramoisi_4`, apparition spontanée) · Repaire de Grand ampa cramoisi (`chasse_ampa_cramoisi_boss`, apparition spontanée) · Bout des Plaines (`grandesplaines_-1_3`, apparition spontanée) · Nid des Ampas (`grandesplaines_-2_2`, apparition spontanée) · Falaise Cristalline (`grandesplaines_-2_3`, apparition spontanée) · Pierres Dressées (`grandesplaines_-3_2`, apparition spontanée) · Plateau des Aigles-Chevaux (`grandesplaines_-4_1`, apparition spontanée) · Collines Rousses (`grandesplaines_-4_2`, apparition spontanée)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 99 | 125 | 242 | 21 | 21 |

#### Ampa empire *(famille)*

*Vert impérial, port altier. Il attend qu'on s'incline.*

- **Palier** : 2 ; **6 PA, 5 PM** ; IA basique
- **Résistances** : Flamme -10 %, Tempête +20 %, Acier -10 %, Givre +20 %
- **Sorts** : Battement d'ailes, Cri glacé
- **Butin** : Plume d'ampa empire 55 % (×1–2), Bec d'ampa empire 10 %, Cœur d'ampa empire 0 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_ampa_empire_1`, 3 groupes) · Terrain 2 (`chasse_ampa_empire_2`, 3 groupes) · Terrain 3 (`chasse_ampa_empire_3`, 3 groupes) · Terrain 4 (`chasse_ampa_empire_4`, 3 groupes) · Repaire de Grand ampa empire (`chasse_ampa_empire_boss`, 1 groupe) · Lac Miroir (`grandesplaines_-1_2`, 2 groupes, dont 1 au hasard) · Bout des Plaines (`grandesplaines_-1_3`, 3 groupes, dont 2 au hasard) · Hautes Herbes (`grandesplaines_-2_1`, 2 groupes, dont 2 au hasard) · Nid des Ampas (`grandesplaines_-2_2`, 3 groupes, dont 2 au hasard) · Pierres Dressées (`grandesplaines_-3_2`, 3 groupes, dont 2 au hasard) · Mare aux Hérons (`grandesplaines_-4_0`, 2 groupes, dont 2 au hasard)

| PV | Init. | XP | Percep. | Agi. |
|---|---|---|---|---|
| 45 | 110 | 110 | 14 | 14 |

#### Grand ampa empire *(élite de la famille Ampa empire)*

*Le meneur de la harde. Il court devant, il frappe devant, il mange devant.*

- **Palier** : 2 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Flamme -10 %, Tempête +20 %, Acier -10 %, Givre +20 %
- **Sorts** : Battement d'ailes, Cri glacé
- **Butin** : Plume d'ampa empire 90 % (×2–4), Bec d'ampa empire 30 %, Cœur d'ampa empire 1 % ; **brumes** 18–40
- **Où le trouver** : Terrain 1 (`chasse_ampa_empire_1`, apparition spontanée) · Terrain 2 (`chasse_ampa_empire_2`, apparition spontanée) · Terrain 3 (`chasse_ampa_empire_3`, apparition spontanée) · Terrain 4 (`chasse_ampa_empire_4`, apparition spontanée) · Repaire de Grand ampa empire (`chasse_ampa_empire_boss`, apparition spontanée) · Lac Miroir (`grandesplaines_-1_2`, apparition spontanée) · Bout des Plaines (`grandesplaines_-1_3`, apparition spontanée) · Hautes Herbes (`grandesplaines_-2_1`, apparition spontanée) · Nid des Ampas (`grandesplaines_-2_2`, apparition spontanée) · Pierres Dressées (`grandesplaines_-3_2`, apparition spontanée) · Mare aux Hérons (`grandesplaines_-4_0`, apparition spontanée)

| PV | Init. | XP | Percep. | Agi. |
|---|---|---|---|---|
| 99 | 125 | 242 | 21 | 21 |

#### Ampa ocre *(famille)*

*Couleur de terre cuite, tempérament de forge.*

- **Palier** : 2 ; **6 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +20 %, Tempête -10 %, Acier +20 %, Givre -10 %
- **Sorts** : Plumes ardentes, Coup de bec
- **Butin** : Plume d'ampa ocre 55 % (×1–2), Bec d'ampa ocre 10 %, Cœur d'ampa ocre 0 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_ampa_ocre_1`, 3 groupes) · Terrain 2 (`chasse_ampa_ocre_2`, 3 groupes) · Terrain 3 (`chasse_ampa_ocre_3`, 3 groupes) · Terrain 4 (`chasse_ampa_ocre_4`, 3 groupes) · Repaire de Grand ampa ocre (`chasse_ampa_ocre_boss`, 1 groupe) · Gué des Ampas (`grandesplaines_-1_1`, 2 groupes, dont 1 au hasard) · Lac Miroir (`grandesplaines_-1_2`, 2 groupes, dont 2 au hasard) · Pâturages du Vent (`grandesplaines_-2_0`, 2 groupes, dont 2 au hasard) · Nid des Ampas (`grandesplaines_-2_2`, 2 groupes, dont 2 au hasard) · Haras abandonné (`grandesplaines_-3_0`, 2 groupes, dont 2 au hasard) · Champ des Plumes (`grandesplaines_-3_1`, 2 groupes, dont 1 au hasard) · Piste des Caravanes (`grandesplaines_0_2`, 2 groupes, dont 2 au hasard)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 45 | 110 | 110 | 14 | 14 |

#### Grand ampa ocre *(élite de la famille Ampa ocre)*

*Le meneur de la harde. Il court devant, il frappe devant, il mange devant.*

- **Palier** : 2 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +20 %, Tempête -10 %, Acier +20 %, Givre -10 %
- **Sorts** : Plumes ardentes, Coup de bec
- **Butin** : Plume d'ampa ocre 90 % (×2–4), Bec d'ampa ocre 30 %, Cœur d'ampa ocre 1 % ; **brumes** 18–40
- **Où le trouver** : Terrain 1 (`chasse_ampa_ocre_1`, apparition spontanée) · Terrain 2 (`chasse_ampa_ocre_2`, apparition spontanée) · Terrain 3 (`chasse_ampa_ocre_3`, apparition spontanée) · Terrain 4 (`chasse_ampa_ocre_4`, apparition spontanée) · Repaire de Grand ampa ocre (`chasse_ampa_ocre_boss`, apparition spontanée) · Gué des Ampas (`grandesplaines_-1_1`, apparition spontanée) · Lac Miroir (`grandesplaines_-1_2`, apparition spontanée) · Pâturages du Vent (`grandesplaines_-2_0`, apparition spontanée) · Nid des Ampas (`grandesplaines_-2_2`, apparition spontanée) · Haras abandonné (`grandesplaines_-3_0`, apparition spontanée) · Champ des Plumes (`grandesplaines_-3_1`, apparition spontanée) · Piste des Caravanes (`grandesplaines_0_2`, apparition spontanée)

| PV | Init. | XP | Force | Intel. |
|---|---|---|---|---|
| 99 | 125 | 242 | 21 | 21 |

#### Ampa roux *(famille)*

*Chaud dehors, froid dedans. Comme son regard.*

- **Palier** : 2 ; **6 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +20 %, Tempête -10 %, Acier -10 %, Givre +20 %
- **Sorts** : Plumes ardentes, Cri glacé
- **Butin** : Plume d'ampa roux 55 % (×1–2), Bec d'ampa roux 10 %, Cœur d'ampa roux 0 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_ampa_roux_1`, 3 groupes) · Terrain 2 (`chasse_ampa_roux_2`, 3 groupes) · Terrain 3 (`chasse_ampa_roux_3`, 3 groupes) · Terrain 4 (`chasse_ampa_roux_4`, 3 groupes) · Repaire de Grand ampa roux (`chasse_ampa_roux_boss`, 1 groupe) · Nid des Ampas (`grandesplaines_-2_2`, 2 groupes, dont 2 au hasard) · Champ des Plumes (`grandesplaines_-3_1`, 2 groupes, dont 2 au hasard) · Pierres Dressées (`grandesplaines_-3_2`, 2 groupes, dont 2 au hasard) · Mare aux Hérons (`grandesplaines_-4_0`, 3 groupes, dont 2 au hasard) · Plateau des Aigles-Chevaux (`grandesplaines_-4_1`, 3 groupes, dont 2 au hasard) · Collines Rousses (`grandesplaines_-4_2`, 2 groupes, dont 2 au hasard)

| PV | Init. | XP | Intel. | Percep. |
|---|---|---|---|---|
| 45 | 110 | 110 | 14 | 14 |

#### Grand ampa roux *(élite de la famille Ampa roux)*

*Le meneur de la harde. Il court devant, il frappe devant, il mange devant.*

- **Palier** : 2 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +20 %, Tempête -10 %, Acier -10 %, Givre +20 %
- **Sorts** : Plumes ardentes, Cri glacé
- **Butin** : Plume d'ampa roux 90 % (×2–4), Bec d'ampa roux 30 %, Cœur d'ampa roux 1 % ; **brumes** 18–40
- **Où le trouver** : Terrain 1 (`chasse_ampa_roux_1`, apparition spontanée) · Terrain 2 (`chasse_ampa_roux_2`, apparition spontanée) · Terrain 3 (`chasse_ampa_roux_3`, apparition spontanée) · Terrain 4 (`chasse_ampa_roux_4`, apparition spontanée) · Repaire de Grand ampa roux (`chasse_ampa_roux_boss`, apparition spontanée) · Nid des Ampas (`grandesplaines_-2_2`, apparition spontanée) · Champ des Plumes (`grandesplaines_-3_1`, apparition spontanée) · Pierres Dressées (`grandesplaines_-3_2`, apparition spontanée) · Mare aux Hérons (`grandesplaines_-4_0`, apparition spontanée) · Plateau des Aigles-Chevaux (`grandesplaines_-4_1`, apparition spontanée) · Collines Rousses (`grandesplaines_-4_2`, apparition spontanée)

| PV | Init. | XP | Intel. | Percep. |
|---|---|---|---|---|
| 99 | 125 | 242 | 21 | 21 |

#### Ampa stratos *(famille)*

*Bleu comme le ciel qu'il ne touchera jamais. Ça le rend nerveux.*

- **Palier** : 2 ; **6 PA, 5 PM** ; IA basique
- **Résistances** : Flamme -10 %, Tempête +20 %, Acier +20 %, Givre -10 %
- **Sorts** : Coup de bec, Battement d'ailes
- **Butin** : Plume d'ampa stratos 55 % (×1–2), Bec d'ampa stratos 10 %, Cœur d'ampa stratos 0 % ; **brumes** 9–20
- **Où le trouver** : Terrain 1 (`chasse_ampa_stratos_1`, 3 groupes) · Terrain 2 (`chasse_ampa_stratos_2`, 3 groupes) · Terrain 3 (`chasse_ampa_stratos_3`, 3 groupes) · Terrain 4 (`chasse_ampa_stratos_4`, 3 groupes) · Repaire de Grand ampa stratos (`chasse_ampa_stratos_boss`, 1 groupe) · Lac Miroir (`grandesplaines_-1_2`, 2 groupes, dont 2 au hasard) · Hautes Herbes (`grandesplaines_-2_1`, 2 groupes, dont 2 au hasard) · Nid des Ampas (`grandesplaines_-2_2`, 2 groupes, dont 2 au hasard) · Falaise Cristalline (`grandesplaines_-2_3`, 3 groupes, dont 2 au hasard) · Haras abandonné (`grandesplaines_-3_0`, 3 groupes, dont 2 au hasard) · Relais des Coursiers (`grandesplaines_0_1`, 2 groupes, dont 2 au hasard) · Piste des Caravanes (`grandesplaines_0_2`, 2 groupes, dont 1 au hasard)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 45 | 110 | 110 | 14 | 14 |

#### Grand ampa stratos *(élite de la famille Ampa stratos)*

*Le meneur de la harde. Il court devant, il frappe devant, il mange devant.*

- **Palier** : 2 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Flamme -10 %, Tempête +20 %, Acier +20 %, Givre -10 %
- **Sorts** : Coup de bec, Battement d'ailes
- **Butin** : Plume d'ampa stratos 90 % (×2–4), Bec d'ampa stratos 30 %, Cœur d'ampa stratos 1 % ; **brumes** 18–40
- **Où le trouver** : Terrain 1 (`chasse_ampa_stratos_1`, apparition spontanée) · Terrain 2 (`chasse_ampa_stratos_2`, apparition spontanée) · Terrain 3 (`chasse_ampa_stratos_3`, apparition spontanée) · Terrain 4 (`chasse_ampa_stratos_4`, apparition spontanée) · Repaire de Grand ampa stratos (`chasse_ampa_stratos_boss`, apparition spontanée) · Lac Miroir (`grandesplaines_-1_2`, apparition spontanée) · Hautes Herbes (`grandesplaines_-2_1`, apparition spontanée) · Nid des Ampas (`grandesplaines_-2_2`, apparition spontanée) · Falaise Cristalline (`grandesplaines_-2_3`, apparition spontanée) · Haras abandonné (`grandesplaines_-3_0`, apparition spontanée) · Relais des Coursiers (`grandesplaines_0_1`, apparition spontanée) · Piste des Caravanes (`grandesplaines_0_2`, apparition spontanée)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 99 | 125 | 242 | 21 | 21 |

#### Ange *(famille)*

*Il a fait vœu de paix. Il a aussi un glaive.*

- **Palier** : 2 ; **6 PA, 4 PM** ; IA corps_a_corps
- **Résistances** : aucune
- **Sorts** : Trait de lumière, Glaive
- **Butin** : Plume d'ange 35 %, Glaive brisé d'ange 12 %, Sacré cœur 0 % ; **brumes** 8–18
- **Où le trouver** : Premier étage (`tour_celeste_1`, 1 groupe, dont 1 réapparition 5–10 s) · Deuxième étage (`tour_celeste_2`, 1 groupe, dont 1 réapparition 5–10 s) · Quatrième étage (`tour_celeste_4`, 1 groupe, dont 1 réapparition 5–10 s) · Sommet, salle de l'Archange (`tour_celeste_5`, 1 groupe, dont 1 réapparition 5–10 s)

| PV | Init. | XP |
|---|---|---|
| 50 | 100 | 110 |

#### Père Fauchard, Épouvantail en chef *(boss)*

*Il garde la grange depuis quarante ans. Personne ne lui a dit que la ferme avait changé de propriétaire.*

- **Palier** : 2 ; **7 PA, 3 PM** ; IA basique
- **Résistances** : Acier +10 %, Tempête +15 %, Givre +5 %, Flamme -30 %
- **Sorts** : Coup de faux, Bourrasque de grange
- **Phase 1** (à 60 % PV) : +1 PM (3 t.) ; +3 Dommages (3 t.). Message : « On ne touche pas à ma récolte ! » Le Père Fauchard redresse sa faux.
- **Phase 2** (à 30 % PV) : apprend Grande moisson ; +20 % Critique (3 t.). Message : « Grande moisson ! » Il fait tourner sa faux comme aux plus beaux jours.
- **Butin** : Chapeau du Père Fauchard 60 %, Lame de la faux du Père Fauchard 15 %, Cœur de paille 1 % ; **brumes** 60–110
- **Où le trouver** : Bureau du Père Fauchard (`grange_bureau`, 1 groupe)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 360 | 110 | 900 | 30 | 20 |

#### Épouvantail en arrêt maladie *(famille)*

*Il ne fait plus peur à personne depuis trois saisons. Il a un certificat. Il éternue sur ceux qui le contestent.*

- **Palier** : 2 ; **6 PA, 3 PM** ; IA basique
- **Résistances** : Acier +10 %, Tempête +15 %, Givre +5 %, Flamme -30 %
- **Sorts** : Éternuement, Coup de fourche
- **Butin** : Paille d'arrêt maladie 50 %, Certificat médical de paille 10 % ; **brumes** 8–18
- **Où le trouver** : Bureau du Père Fauchard (`grange_bureau`, 1 groupe) · Étable (`grange_etable`, 2 groupes) · Grenier (`grange_grenier`, 2 groupes)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 48 | 70 | 90 | 12 | 16 |

#### Ampa cristal *(famille)*

*Ses plumes de verre tintent quand il court. Il court rarement : il pose.*

- **Palier** : 3 ; **6 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +15 %, Tempête +15 %, Acier +15 %, Givre +15 %
- **Sorts** : Coup de bec, Cri glacé, Plumage scintillant
- **Butin** : Plume d'ampa cristal 25 % (×1–2), Bec d'ampa cristal 10 %, Cœur d'ampa cristal 0 % ; **brumes** 15–30
- **Où le trouver** : Terrain 1 (`chasse_ampa_cristal_1`, 3 groupes) · Terrain 2 (`chasse_ampa_cristal_2`, 3 groupes) · Terrain 3 (`chasse_ampa_cristal_3`, 3 groupes) · Terrain 4 (`chasse_ampa_cristal_4`, 3 groupes) · Repaire de Grand ampa cristal (`chasse_ampa_cristal_boss`, 1 groupe) · Bout des Plaines (`grandesplaines_-1_3`, 1 groupe, dont 1 réapparition 300–480 s) · Falaise Cristalline (`grandesplaines_-2_3`, 1 groupe, dont 1 réapparition 300–480 s)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 70 | 110 | 200 | 22 | 22 |

#### Grand ampa cristal *(élite de la famille Ampa cristal)*

*Le meneur de la harde. Il court devant, il frappe devant, il mange devant.*

- **Palier** : 3 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +15 %, Tempête +15 %, Acier +15 %, Givre +15 %
- **Sorts** : Coup de bec, Cri glacé, Plumage scintillant
- **Butin** : Plume d'ampa cristal 60 % (×2–4), Bec d'ampa cristal 30 %, Cœur d'ampa cristal 1 % ; **brumes** 30–60
- **Où le trouver** : Terrain 1 (`chasse_ampa_cristal_1`, apparition spontanée) · Terrain 2 (`chasse_ampa_cristal_2`, apparition spontanée) · Terrain 3 (`chasse_ampa_cristal_3`, apparition spontanée) · Terrain 4 (`chasse_ampa_cristal_4`, apparition spontanée) · Repaire de Grand ampa cristal (`chasse_ampa_cristal_boss`, apparition spontanée) · Bout des Plaines (`grandesplaines_-1_3`, apparition spontanée) · Falaise Cristalline (`grandesplaines_-2_3`, apparition spontanée)

| PV | Init. | XP | Force | Percep. |
|---|---|---|---|---|
| 154 | 125 | 440 | 33 | 33 |

#### Ampa onyx *(famille)*

*Noir comme une nuit sans lune. On l'entend courir, on ne le voit jamais arriver.*

- **Palier** : 3 ; **6 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +15 %, Tempête +15 %, Acier +15 %, Givre +15 %
- **Sorts** : Coup de bec, Battement d'ailes, Course folle
- **Butin** : Plume d'ampa onyx 25 % (×1–2), Bec d'ampa onyx 10 %, Cœur d'ampa onyx 0 % ; **brumes** 15–30
- **Où le trouver** : Terrain 1 (`chasse_ampa_onyx_1`, 3 groupes) · Terrain 2 (`chasse_ampa_onyx_2`, 3 groupes) · Terrain 3 (`chasse_ampa_onyx_3`, 3 groupes) · Terrain 4 (`chasse_ampa_onyx_4`, 3 groupes) · Repaire de Grand ampa onyx (`chasse_ampa_onyx_boss`, 1 groupe) · Nid des Ampas (`grandesplaines_-2_2`, 1 groupe, dont 1 réapparition 300–480 s) · Plateau des Aigles-Chevaux (`grandesplaines_-4_1`, 1 groupe, dont 1 réapparition 300–480 s)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 70 | 110 | 200 | 22 | 22 |

#### Grand ampa onyx *(élite de la famille Ampa onyx)*

*Le meneur de la harde. Il court devant, il frappe devant, il mange devant.*

- **Palier** : 3 ; **7 PA, 5 PM** ; IA basique
- **Résistances** : Flamme +15 %, Tempête +15 %, Acier +15 %, Givre +15 %
- **Sorts** : Coup de bec, Battement d'ailes, Course folle
- **Butin** : Plume d'ampa onyx 60 % (×2–4), Bec d'ampa onyx 30 %, Cœur d'ampa onyx 1 % ; **brumes** 30–60
- **Où le trouver** : Terrain 1 (`chasse_ampa_onyx_1`, apparition spontanée) · Terrain 2 (`chasse_ampa_onyx_2`, apparition spontanée) · Terrain 3 (`chasse_ampa_onyx_3`, apparition spontanée) · Terrain 4 (`chasse_ampa_onyx_4`, apparition spontanée) · Repaire de Grand ampa onyx (`chasse_ampa_onyx_boss`, apparition spontanée) · Nid des Ampas (`grandesplaines_-2_2`, apparition spontanée) · Plateau des Aigles-Chevaux (`grandesplaines_-4_1`, apparition spontanée)

| PV | Init. | XP | Force | Agi. |
|---|---|---|---|---|
| 154 | 125 | 440 | 33 | 33 |

#### Archange Raphaël *(boss)*

*Le chef de chœur de la tour : il soigne les siens et exorcise les autres.*

- **Palier** : 3 ; **6 PA, 5 PM** ; IA corps_a_corps
- **Résistances** : aucune
- **Sorts** : Bénédiction de Raphaël, Exorcisme
- **Butin** : Tunique déchirée de Raphaël 55 %, Aile de Raphaël 10 %, Sacré cœur de Raphaël 0 % ; **brumes** 40–80
- **Où le trouver** : Sommet, salle de l'Archange (`tour_celeste_5`, 1 groupe, dont 1 réapparition 5–10 s)

| PV | Init. | XP |
|---|---|---|
| 120 | 110 | 400 |

#### Lion de Juda *(famille)*

*Il ne mange que les pécheurs. Les plus faibles d'abord.*

- **Palier** : 3 ; **5 PA, 3 PM** ; IA chasseur
- **Résistances** : aucune
- **Sorts** : Griffe de Juda, Bond
- **Butin** : Poil de crinière léonin 25 %, Croc de lion féroce 5 %, Cortex féral 0 % ; **brumes** 15–35
- **Où le trouver** : Deuxième étage (`tour_celeste_2`, 1 groupe, dont 1 réapparition 5–10 s) · Troisième étage (`tour_celeste_3`, 1 groupe, dont 1 réapparition 5–10 s) · Quatrième étage (`tour_celeste_4`, 1 groupe, dont 1 réapparition 5–10 s) · Sommet, salle de l'Archange (`tour_celeste_5`, 1 groupe, dont 1 réapparition 5–10 s)

| PV | Init. | XP |
|---|---|---|
| 150 | 70 | 200 |

## Sorts des Voies

### Arcaniste

Maître du feu, du givre et de la foudre. Lit beaucoup, court peu, explose parfois des choses par accident. PV 50, PA 6, PM 3, initiative 100. Départ : .

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Composition** | 1 PA, portée soi, sans ligne de vue, critique 0 % | choisit d'un coup ses 3 états élémentaires parmi Flamme et Givre et Tempête (permanents) ; +1 PA tout de suite | L'Arcaniste jongle avec ses braises, ses frimas et ses éclairs jusqu'à trouver le bon mélange, puis le garde au creux de la main. Coûte 1 PA, rendu aussitôt. |
| **Fusion arcanique** | 2 PA, portée soi, sans ligne de vue, 1/tour, critique 0 % | crée le sort de la combinaison des 3 états : Flamme + Flamme + Flamme → Fournaise ; Flamme + Flamme + Givre → Choc thermique ; Flamme + Givre + Givre → Armure de givre ; Givre + Givre + Givre → Blizzard ; Tempête + Tempête + Tempête → Foudre en chaîne ; Flamme + Tempête + Tempête → Fulgurance ; Givre + Tempête + Tempête → Vent arrière ; Flamme + Flamme + Tempête → Feu de brousse ; Givre + Givre + Tempête → Bourrasque glacée ; Flamme + Givre + Tempête → Cataclysme | Trois états, une formule, un sort. Les savants de la Tour ont longtemps hésité à ajouter la Tempête à la formule ; l'Arcaniste, lui, n'a pas hésité. |
| **Clignement** | 2 PA, portée 1–3, 1/tour, relance 2 t. | téléportation sur la case | Un clignement d'yeux et il est ailleurs. Affinité Tempête : +1 portée. |
| **Rétropropulsion** | 2 PA, portée 1, 1/tour, relance 2 t. | 3–5 Flamme aux ennemis ; recul aux ennemis | Une petite explosion sous le nez de l'ennemi, et l'Arcaniste recule de 3 cases. Affinité Flamme : recule de 4. |
| **Pieds gelés** | 2 PA, portée 1–5, 2/tour | −2 PM au prochain tour aux ennemis | Les pieds pris dans la glace : −2 PM. Affinité Givre : −3 PM. |
| **Appel d'air** | 3 PA, portée 2–6, en ligne, 1/tour, relance 1 t. | attire de 3 case(s) aux ennemis | Un courant d'air qui ramène l'ennemi de 3 cases vers lui. Affinité Tempête : 4 cases. |
| **Mur de glace** | 3 PA, portée 1–4, 1/tour, relance 3 t. | mur_de_glace | Trois blocs de glace en travers : on ne passe pas, on ne voit pas à travers (2 tours). Affinité Givre : +1 tour. |
| **Manteau de braises** | 2 PA, portée soi, 1/tour, relance 3 t. | +4 reduction_degats (2 t.) ; +3–5 epines_flamme_fixes (2 t.) | Un manteau de braises : −4 dégâts subis et 3 à 5 Flamme renvoyés à qui le frappe, 2 tours. Affinité Flamme : −6 dégâts subis. |
| **Conduction** | 2 PA, portée 0–4, 1/tour, relance 3 t. | conduction aux alliés | Il prête ses éléments : +15 dans la caractéristique de chacun de ses états (Flamme : Intelligence, Givre : Perception, Tempête : Agilité), 2 tours. |
| **Écho arcanique** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 3 t. | crée le sort de la combinaison des 3 états : Flamme + Flamme + Flamme → Fournaise ; Flamme + Flamme + Givre → Choc thermique ; Flamme + Givre + Givre → Armure de givre ; Givre + Givre + Givre → Blizzard ; Tempête + Tempête + Tempête → Foudre en chaîne ; Flamme + Tempête + Tempête → Fulgurance ; Givre + Tempête + Tempête → Vent arrière ; Flamme + Flamme + Tempête → Feu de brousse ; Givre + Givre + Tempête → Bourrasque glacée ; Flamme + Givre + Tempête → Cataclysme | La formule résonne encore : crée le sort de ses états actuels, comme Fusion arcanique, même si elle a déjà servi ce tour. |

Sorts créés (*Fusion arcanique*, selon la combinaison des 3 états élémentaires) :

| Sort | Caractéristiques | Effets | Combinaison | Description |
|---|---|---|---|---|
| **Fournaise** | 4 PA, portée 2–6, cercle de rayon 1, 1/tour | 9–13 Flamme aux ennemis ; glyphe (2 t.) : [3–5 Flamme aux ennemis] | Flamme + Flamme + Flamme | Flamme, Flamme, Flamme. Le sol s'embrase et continue de brûler après. L'Arcaniste appelle ça « réchauffer l'ambiance ». |
| **Choc thermique** | 4 PA, portée 1–5, 1/tour | 7–10 Flamme ; 4–6 Givre ; −10 Résistance Flamme (2 t.) | Flamme + Flamme + Givre | Flamme, Flamme, Givre. Chaud puis froid : la cible se fendille, et le prochain feu la trouvera moins solide. |
| **Armure de givre** | 4 PA, portée 0–3, 1/tour, relance 1 t. | bouclier 14–20 (Givre) aux alliés ; +20 Intelligence (2 t.) aux alliés | Flamme + Givre + Givre | Givre, Givre, Flamme. Une carapace de glace pour encaisser, et une petite flamme dedans pour garder les idées claires. |
| **Blizzard** | 4 PA, portée 1–5, cercle de rayon 1, 1/tour | 6–9 Givre aux ennemis ; −2 PM au prochain tour aux ennemis | Givre + Givre + Givre | Givre, Givre, Givre. Une tempête de neige en miniature : les ennemis pris dedans avancent comme dans de la mélasse. |
| **Foudre en chaîne** | 4 PA, portée 1–6, 1/tour | 9–12 Tempête ; rebond 6–8 Tempête sur l'ennemi le plus proche (2 case(s) au plus) ; rebond 3–5 Tempête sur l'ennemi le plus proche (2 case(s) au plus) | Tempête + Tempête + Tempête | Tempête, Tempête, Tempête. L'Arcaniste ne vise pas, il laisse l'éclair choisir : il saute d'ennemi en ennemi, jamais deux fois sur le même. |
| **Fulgurance** | 4 PA, portée 2–4, cercle de rayon 1, 1/tour, relance 1 t. | téléportation sur la case ; 7–10 Tempête aux ennemis ; 3–5 Flamme aux ennemis | Flamme + Tempête + Tempête | Tempête, Tempête, Flamme. Un éclair, et l'Arcaniste est déjà ailleurs : à l'arrivée, tout ce qui l'entoure grésille. |
| **Vent arrière** | 4 PA, portée 0–4, 1/tour, relance 1 t. | +2 PM (1 t.) aux alliés ; +20 Agilité (2 t.) aux alliés ; inblocable (1 t.) aux alliés | Givre + Tempête + Tempête | Tempête, Tempête, Givre. Un souffle frais dans le dos : l'allié file entre les ennemis sans que personne ne le retienne. |
| **Feu de brousse** | 4 PA, portée 2–6, cercle de rayon 1, 1/tour | 7–10 Flamme aux ennemis ; 3–4 Tempête aux ennemis ; poison 3–4 Flamme par tour (2 t.) aux ennemis | Flamme + Flamme + Tempête | Flamme, Flamme, Tempête. Le vent attise le feu et le colle aux ennemis : ça brûle encore longtemps après. |
| **Bourrasque glacée** | 4 PA, portée 1–5, en ligne, 1/tour | 6–9 Givre ; 2–3 Tempête ; poussée de 3 case(s) ; −1 PM au prochain tour | Givre + Givre + Tempête | Givre, Givre, Tempête. Un coup de vent glacial qui renvoie la cible d'où elle vient, les jambes engourdies. |
| **Cataclysme** | 4 PA, portée 2–5, cercle de rayon 1, 1/tour, relance 2 t. | 5–7 Flamme aux ennemis ; 5–7 Givre aux ennemis ; 5–7 Tempête aux ennemis ; −1 PM au prochain tour aux ennemis ; poussée de 1 case(s) aux ennemis | Flamme + Givre + Tempête | Flamme, Givre, Tempête. La formule complète, celle que personne n'osait écrire : les trois éléments à la fois, et la Tour qui tremble. |

### Chronomancien

Dérègle le temps avec des pouvoirs impies. Toujours en avance, ou en retard, mais jamais à l'heure. PV 50, PA 6, PM 3, initiative 100. Départ : .

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Horloge** | 3 PA, portée 3, en ligne, portée non modifiable, 1/tour | 3–5 Impie aux ennemis ; horloge (3 t.) : [1 h : 10 Givre ; 2 h : poison 5 Givre par tour (2 t.) ; 3 h : −10 Retrait PA (2 t.) ; 4 h : inblocable (1 t.) ; 5 h : −10 Résistance Impie (1 t.) ; 6 h : −1 PM (1 t.) ; 7 h : 10 Tempête ; 8 h : poison 5 Tempête par tour (2 t.) ; 9 h : −10 Retrait PM (2 t.) ; 10 h : insoignable (1 t.) ; 11 h : −10 % dégâts infligés (1 t.) ; 12 h : −1 PA (1 t.)] aux ennemis | Dessine un cadran géant autour d'un ennemi à exactement 3 cases en ligne, midi droit devant soi, et l'envoie aussitôt sur midi, qui lui fait déjà son effet. La cible passe dans l'état Manipulation du temps (pas de nouvelle horloge tant qu'il dure) ; les autres sorts la font tourner sur le cadran, et chaque heure a son petit désagrément. |
| **Tic** | 2 PA, portée 1–6, 2/tour | 4–6 Impie ; +1 h sur l'horloge | Une petite piqûre de temps. Sur une horloge, la cible avance d'une heure. |
| **Tac** | 2 PA, portée 1–6, 2/tour | 4–6 Impie ; -1 h sur l'horloge | Le même, à rebours. Sur une horloge, la cible recule d'une heure. |
| **Avance rapide** | 4 PA, portée 1–6, 1/tour | 9–12 Impie ; +3 h sur l'horloge | Trois heures de vie en un claquement de doigts. Sur une horloge, la cible avance de trois heures. |
| **Retour en arrière** | 4 PA, portée 1–6, 1/tour | 9–12 Impie ; -3 h sur l'horloge | « Recommençons depuis le début. » Sur une horloge, la cible recule de trois heures. |
| **Contretemps** | 3 PA, portée 1–6, 1/tour, relance 2 t. | 6–8 Impie ; +6 h sur l'horloge | Un rendez-vous manqué de six heures pile. Sur une horloge, la cible passe de l'autre côté du cadran. |
| **Arrêt sur image** | 2 PA, portée 1–6, 1/tour, relance 1 t. | l'heure atteinte rejoue son effet aux ennemis | « On la refait au ralenti ? » La cible subit de nouveau l'effet de la dernière heure atteinte sur son horloge, sans bouger. |
| **Rendez-vous** | 2 PA, portée 1–5, sans ligne de vue, 1/tour, relance 2 t. | échange de place | Il arrive toujours à l'heure du rendez-vous des autres : échange de place avec un combattant, allié ou ennemi. |
| **Sursis** | 3 PA, portée soi, 1/tour, relance 3 t. | rend 50 % des PV perdus depuis son tour précédent | Il rembobine un peu ses blessures : rend 50 % des PV perdus depuis le début de son tour précédent. |
| **Accélération** | 2 PA, portée 0–3, 1/tour, relance 3 t. | +1 PM (2 t.) aux alliés ; +20 Agilité (2 t.) aux alliés ; +20 Perception (2 t.) aux alliés | Tout va plus vite, sauf les files d'attente : +1 PM, +20 Agilité et +20 Perception pendant 2 tours. |
| **Pulsion temporelle** | 3 PA, portée 1–6, 2/tour | pulsion 12–16 Givre au début du 2e tour de la cible aux ennemis | Une pulsion de temps gelé qui attend son heure : elle explose au début du 2e tour de la cible (3 au plus, ne peut pas être retirée). |
| **Seconde glacée** | 2 PA, portée 1–6, 3/tour | 4–6 Givre | Une seconde de froid absolu, pas une de plus (le reste est facturé). |
| **Hiver éternel** | 4 PA, portée 2–6, cercle de rayon 1, 1/tour | 6–8 Givre aux ennemis | Un hiver qui ne finit jamais, sur la cible et ses voisins. |
| **Fin des temps** | 5 PA, portée 1–4, 1/tour | 18–24 Givre | La fin des temps, en avant-première, pour un seul spectateur. |
| **Écho du passé** | 3 PA, portée 1–6, 1/tour | 3–4 Givre par manipulation subie (6 au plus) | Le passé revient toujours : 3 à 4 Givre par manipulation temporelle déjà subie par la cible (6 au plus). |
| **Déjà-vu** | 3 PA, portée 1–6, 1/tour, relance 2 t. | retour à sa case d'il y a 1 tour(s) aux ennemis ; −1 PM (1 t.) aux ennemis | « J'ai l'impression d'être déjà passé par là. » Ramène la cible à sa case d'il y a 1 tour et lui retire 1 PM. |
| **Saut dans le futur** | 3 PA, portée 1–5, 1/tour, relance 3 t. | envoi 2 tour(s) dans le futur aux ennemis | Envoie un ennemi 2 tours dans le futur : ses effets en cours s'écoulent d'un coup (bonus et malus finis, poisons et pulsions infligés), mais ses sorts reviennent plus tôt. Un boss n'écoule que ses poisons et ses pulsions. |
| **Point de départ** | 1 PA, portée soi, 1/tour, relance 2 t. | retour à sa case d'il y a 1 tour(s) | Il revient à sa case du début de ce tour, comme s'il n'était jamais parti (il l'était). |
| **Cristal du temps** | 2 PA, portée soi, 1/tour, relance 2 t. | bouclier 12–16 (Givre) ; inamovible (1 t.) | Figé dans un cristal de temps : bouclier de Givre, et inamovible jusqu'à son prochain tour (ni poussé, ni attiré, ni échangé). |
| **Heure d'avance** | 2 PA, portée 0–4, 1/tour, relance 3 t. | envoi 1 tour(s) dans le futur aux alliés | Une heure d'avance sur tout le monde : lui ou un allié avance de 1 tour (relances −1, malus et poisons écoulés de 1 tour). |

### Démoniste

Démoniste agréé, ancien sous-traitant du Mordor. Ses démons pointent à l'heure (pas une minute de plus, la convention collective des Enfers est formelle) ; lui brûle tout ce qui refuse de signer. PV 50, PA 6, PM 3, initiative 100. Départ : .

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Appel du Diablotin** | 3 PA, portée 1–2, relance 1 t. | invocation | Invoque un Diablotin stagiaire, payé en expérience : il pique à la fourche et crache du soufre. Rang 3 : il arrive avec 1 PM de plus. Rang 5 : il connaît un sort de plus. |
| **Trait impie** | 3 PA, portée 1–6, 2/tour | 7–9 Impie aux ennemis | Un trait de malédiction, signé en bas à droite. |
| **Nuée de chauves-souris** | 4 PA, portée 2–6, cercle de rayon 1, 1/tour | 6–8 Impie aux ennemis | Une nuée qui mord tout ce qui passe, sauf les alliés (elles ont signé une charte). |
| **Main du Malin** | 5 PA, portée 1–3, 1/tour | 14–18 Impie aux ennemis | Une main griffue sort du sol : +20 % de dégâts par serviteur vivant du Démoniste. |
| **Sacrifice** | 2 PA, portée 1–6, sans ligne de vue, 1/tour | sacrifice | Fait exploser un de ses serviteurs : dégâts autour de lui, plus la moitié de ses PV restants. Rupture de contrat sans préavis. |
| **Chaînes infernales** | 3 PA, portée 1–5 | −2 PM au prochain tour aux ennemis | Des chaînes brûlantes aux chevilles : l'ennemi ira moins loin. |
| **Effroi** | 3 PA, portée 1–4, 1/tour | poussée de 2 case(s) aux ennemis ; −1 PA (1 t.) aux ennemis | Une vision des Enfers (avec la musique d'ascenseur) : l'ennemi recule et perd ses moyens. |
| **Permutation** | 1 PA, portée 1–8, sans ligne de vue, 1/tour | échange de place avec un serviteur | Échange sa place avec un de ses serviteurs : c'est dans le contrat, page 66. |
| **Appel du Molosse** | 4 PA, portée 1–2, relance 2 t. | invocation | Invoque un Molosse de garde, en CDI : beaucoup de PV, ne lâche rien (surtout pas ses congés). Rang 3 : il arrive avec 1 PM de plus. Rang 5 : il connaît un sort de plus. |
| **Appel de la Succube** | 3 PA, portée 1–2, relance 2 t. | invocation | Invoque la Succube des ressources humaines : elle soigne et motive. Vos plaintes seront traitées sous 666 jours. Rang 3 : il arrive avec 1 PM de plus. Rang 5 : il connaît un sort de plus. |
| **Mise à feu** | 2 PA, portée 1–6, cercle de rayon 1, 1/tour | 3–4 Flamme aux ennemis | Allume tout autour : embrase les cases de 2 niveaux d'un coup. Sur une case calcinée, les cendres s'envolent : −1 PM aux ennemis. |
| **Escarbille** | 2 PA, portée 1–7, 3/tour | 5–6 Flamme aux ennemis | Une petite boule de feu qui saute partout. Sur une case calcinée, elle rend 1 PA. |
| **Pluie de soufre** | 4 PA, portée 3–8, cercle de rayon 1, 1/tour | 7–9 Flamme aux ennemis | Il pleut du soufre, et pas qu'un peu. Sur une case calcinée, ça brûle encore 2 tours. |
| **Fournaise** | 5 PA, portée 1–4, cercle de rayon 1, 1/tour | 13–16 Flamme aux ennemis | La porte du four s'ouvre en grand. Sur une case calcinée : +50 % de dégâts. |
| **Explosion de cendres** | 3 PA, portée 1–6, cercle de rayon 2, 1/tour | cendres aux ennemis | Souffle sur les braises de la zone : dégâts pour chaque niveau d'embrasement (une case calcinée compte 4), puis tout s'éteint. |
| **Mur de flammes** | 3 PA, portée 2–5, 1/tour | glyphe (1 t.) : [6–8 Flamme aux ennemis] | Un mur de feu en travers : il brûle ceux qui y commencent leur tour, un tour de plus par niveau d'embrasement. Sur une case calcinée, il ne tient pas mais brûle bien plus fort tout de suite. |
| **Fumées âcres** | 3 PA, portée 1–5, 1/tour | −2 PM au prochain tour aux ennemis | Une fumée qui pique les yeux et coupe les jambes. Sur une case calcinée, on n'y voit plus rien : −2 de portée. |
| **Pas de braise** | 2 PA, portée 1–3, sans ligne de vue, 1/tour | téléportation sur la case | Disparaît dans une gerbe d'étincelles. Portée 6 vers une case embrasée ; sur une case calcinée, +1 PM. |
| **Peau de cendre** | 2 PA, portée soi, 1/tour | bouclier 8–10 (Flamme) | Une croûte de cendre chaude qui absorbe les coups (+10 % par niveau de sa case). Sur une case calcinée, elle brûle qui la frappe. |
| **Feu de camp** | 3 PA, portée 0–4, cercle de rayon 1, 1/tour | soin 5–7 (Flamme) aux alliés | On se réchauffe ensemble (serviteurs compris, ils ont insisté). Sur une case calcinée : soins doublés, sans rallumer. |

### Guerrier

Au contact, il encaisse et rend les coups. Réfléchit après, de préférence. Voie Impie : chevalier d'un ordre dissous pour faute grave, il paie chaque coup de son propre sang, puis se rembourse sur l'adversaire. PV 50, PA 6, PM 3, initiative 100. Départ : .

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Frappe** | 3 PA, portée 1, 2/tour | 8–12 Acier | Un bon coup d'épée, sans fioritures. Le classique indémodable. |
| **Lancer de hache** | 4 PA, portée 2–5, 1/tour | 6–9 Acier | Lance sa hache de secours. Pensez à aller la rechercher. |
| **Tourbillon** | 4 PA, portée soi, cercle de rayon 1 (sans le lanceur), sans ligne de vue, 1/tour | 7–10 Acier | Tourne sur lui-même lame tendue. Frappe tout ce qui est au contact, amis compris. |
| **Second souffle** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 3 t. | soin 12–18 (Acier) | Une grande inspiration, une gorgée de gourde, et ça repart. |
| **Charge** | 3 PA, portée 2–4, en ligne, 1/tour, relance 2 t. | charge en ligne jusqu'au contact (effets suivants au contact seulement) ; 6–9 Acier | Il fonce droit devant, épée en avant, jusqu'au contact. Le freinage est en option, la réflexion aussi. |
| **Cri de guerre** | 3 PA, portée soi, cercle de rayon 2, sans ligne de vue, 1/tour, relance 4 t. | +4–6 Dommages (2 t.) aux alliés | Un hurlement qui galvanise les alliés proches et réveille tout le voisinage. |
| **Fendoir** | 5 PA, portée 1, 1/tour | 16–22 Acier | Le grand coup qu'on garde pour la fin, avec toute sa rancune : +6 % de dégâts par cran de Rancune, qui sont dépensés. |
| **Croc-en-jambe** | 2 PA, portée 1, 1/tour, relance 2 t. | 3–5 Acier aux ennemis ; −2 PM au prochain tour aux ennemis | Un pied qui traîne, comme par hasard. L'ennemi perd 2 PM à son prochain tour. |
| **Crochet** | 3 PA, portée 2–4, en ligne, 1/tour, relance 2 t. | attire de 3 case(s) aux ennemis | Un crochet au bout d'une chaîne : l'ennemi vient au contact, qu'il le veuille ou non. |
| **Recul stratégique** | 2 PA, portée 1–3, sans ligne de vue, 1/tour, relance 3 t. | téléportation sur la case | Ce n'est pas une fuite, c'est un repositionnement héroïque. Saute sur une case libre sans être taclé. |
| **Serment de sang** | 1 PA, portée soi, sans ligne de vue, 1/tour, relance 2 t. | +2 PA tout de suite | Il signe de son sang un contrat qu'il n'a pas lu : 15 % de ses PV max contre 2 PA ce tour. |
| **Lame impie** | 3 PA, portée 1, 2/tour | 7–11 Impie aux ennemis | Une lame maudite qui boit pour deux. Vole 30 % des PV qu'elle ôte. |
| **Onde funèbre** | 4 PA, portée 2–4, cercle de rayon 1, 1/tour | 6–9 Impie | Une onde de malheur autour de la cible. Les alliés aussi : c'est un chevalier maudit, pas un chevalier servant. |
| **Exécution** | 5 PA, portée 1, 1/tour | 15–21 Impie aux ennemis | La sentence tombe, sans appel : +30 % de dégâts contre une cible sous 30 % de ses PV. |
| **Rage du damné** | 4 PA, portée 1, 1/tour | 10–14 Impie aux ennemis | Plus il saigne, plus il frappe : +1 % par % de PV manquant (60 % au plus), et dépense sa Rancune (+6 % par cran). |
| **Regard du damné** | 2 PA, portée 1–4, 1/tour, relance 2 t. | −2 PA (1 t.) aux ennemis | Un regard qui glace le sang (le sien est déjà froid) : −2 PA à la cible pendant son prochain tour. |
| **Étreinte de la tombe** | 3 PA, portée 1–2, 1/tour, relance 3 t. | attire de 1 case(s) aux ennemis ; −3 PM au prochain tour aux ennemis ; 4–6 Impie aux ennemis | Des mains d'outre-tombe l'attirent d'une case, lui retirent 3 PM et lui volent des PV. |
| **Pas du spectre** | 2 PA, portée 1–4, sans ligne de vue, 1/tour, relance 2 t. | téléportation sur la case | Il traverse un bout de l'au-delà et ressort plus loin, sans ligne de vue ni tacle. |
| **Armure de sang** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 3 t. | bouclier 8 (Impie) | Le sang versé fait une armure : un bouclier d'au moins deux fois les PV payés ce tour. |
| **Malédiction** | 3 PA, portée 1–5, 1/tour, relance 3 t. | −15 Résistance Acier (2 t.) aux ennemis ; −15 Résistance Impie (2 t.) aux ennemis | Une malédiction de famille, transmissible : la cible perd 15 % de résistance Acier et Impie pendant 2 tours. |

### Myrmidon

Myrmidon de la Légion des Boucliers Réglementaires. A juré de ne jamais reculer, surtout parce qu'on ne lui a jamais appris la marche arrière. PV 50, PA 6, PM 3, initiative 100. Départ : .

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Serrer les rangs** | 1 PA, portée soi, 1/tour | blindage | Il serre les dents, le bouclier et les rangs (seul, c'est plus facile) : +2 crans de Blindage, +4 % de résistance à tout par cran. |
| **Coup de bouclier** | 3 PA, portée 1, 2/tour | 8–11 Acier aux ennemis ; blindage | Le bouclier sert aussi à ça, le règlement est formel. +1 cran de Blindage. |
| **Bouclier lancé** | 4 PA, portée 2–5, 1/tour | 6–9 Acier aux ennemis ; rebond 4–6 Acier sur l'ennemi le plus proche (2 case(s) au plus) ; blindage | Il lance son bouclier, qui rebondit sur un deuxième ennemi et revient (en général). +1 cran de Blindage. |
| **Écrasement** | 5 PA, portée 1, 1/tour | 16–21 Acier aux ennemis ; blindage | Tout son poids, réglementaire, sur un seul ennemi. +1 cran de Blindage. |
| **Retour à l'envoyeur** | 4 PA, portée 1, 1/tour | 10–13 Acier aux ennemis | Rend tous les coups encaissés d'un seul : +20 % de dégâts par cran de Blindage, qui sont tous dépensés. |
| **Coup d'épaule** | 2 PA, portée 1, 1/tour | 3–5 Acier aux ennemis ; poussée de 2 case(s) aux ennemis ; blindage | Un coup d'épaule qui envoie l'ennemi deux cases plus loin, sans s'excuser. +1 cran de Blindage. |
| **Démolition** | 3 PA, portée 1–2, cercle de rayon 1, 1/tour, relance 1 t. | demolition ; 7–9 Acier aux ennemis ; blindage | Démolit un arbre ou un rocher pour le reste du combat ; les débris blessent les ennemis autour. +1 cran de Blindage. |
| **Bélier** | 3 PA, portée 2–5, sans ligne de vue, en ligne, 1/tour, relance 2 t. | charge en ligne jusqu'au contact (effets suivants au contact seulement) ; 5–7 Acier aux ennemis ; blindage | Il charge en ligne jusqu'au contact, en renversant le premier arbre ou rocher du chemin. +1 cran de Blindage. |
| **Peau de fer** | 2 PA, portée soi, 1/tour, relance 3 t. | +5 reduction_degats (2 t.) | Une peau si dure que les coups rebondissent : 5 de réduction de dégâts pendant 2 tours. |
| **Garde** | 2 PA, portée 1–3, sans ligne de vue, 1/tour, relance 2 t. | garde (2 t.) aux alliés | Il se met devant un allié : pendant 2 tours, la moitié des dégâts de sort qu'il subit est prise par le Myrmidon, avec ses propres résistances. |
| **Morsure du froid** | 2 PA, portée 1–2, 2/tour | 4–6 Givre aux ennemis ; gelure aux ennemis | Un froid qui mord les orteils : +1 Gelure (−1 PM au début de chacun de ses tours ; à 3 Gelures, gelé sur place un tour). |
| **Coup glacé** | 3 PA, portée 1, 2/tour | 8–11 Givre aux ennemis ; gelure aux ennemis | Un coup de lame givrée. +1 Gelure. |
| **Souffle hivernal** | 4 PA, portée 1–3, en ligne, 1/tour | 6–8 Givre aux ennemis ; gelure aux ennemis ; gel | Un souffle glacé qui traverse la ligne, blesse les ennemis et gèle l'eau sur son passage. +1 Gelure. |
| **Avalanche** | 5 PA, portée 1, cercle de rayon 1, 1/tour | 13–17 Givre aux ennemis ; gelure aux ennemis | Toute la neige de la montagne, sur la cible et ses voisins. +1 Gelure. |
| **Bris de glace** | 4 PA, portée 1, 1/tour | 9–12 Givre aux ennemis | Fait voler la glace en éclats : +25 % de dégâts par Gelure de la cible, qui tombent toutes. |
| **Entrave** | 2 PA, portée 1–4, 1/tour | −2 PM au prochain tour aux ennemis ; gelure aux ennemis | Des fers de glace aux chevilles : −2 PM et +1 Gelure. |
| **Coup sur le casque** | 3 PA, portée 1, 1/tour, relance 5 t. | 3–5 Givre aux ennemis ; assomme (1 t.) aux ennemis | Bong. L'ennemi passe son prochain tour à compter les étoiles (une fois par ennemi et par combat ; un boss perd 3 PA à la place). |
| **Glissade** | 3 PA, portée 2–5, en ligne, 1/tour, relance 2 t. | charge en ligne jusqu'au contact (effets suivants au contact seulement) | Il glisse en ligne jusqu'au contact, en gelant l'eau sur son chemin (3 tours ; qui est dessus au dégel est mis au sec). |
| **Carapace de glace** | 2 PA, portée soi, 1/tour, relance 1 t. | bouclier 8–10 (Givre) ; carapace_de_glace (2 t.) | Une carapace de glace qui absorbe les coups ; qui le frappe au contact y gagne une Gelure. |
| **Défi** | 2 PA, portée 1–5, 1/tour, relance 2 t. | attire de 2 case(s) aux ennemis ; provoque (2 t.) aux ennemis | « C'est à moi qu'il faut parler ! » Attire l'ennemi de 2 cases et le provoque 2 tours (son IA le vise ; −20 % de dégâts contre tout autre que le Myrmidon). |

### Ombre

Assassin à la pige de la Confrérie des Ombres (cotisation non remboursable). Frappe dans le dos et repart avant l'addition. PV 50, PA 6, PM 3, initiative 100. Départ : .

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Survoltage** | 2 PA, portée soi, 1/tour | image | Se dédouble en un éclair : une image d'elle-même, faite de foudre, reste sur sa case et explose au contact d'un ennemi (ou au bout d'un tour). |
| **Lame-éclair** | 3 PA, portée 1, 2/tour | 9–12 Tempête | Un coup de lame si rapide que la victime entend le tonnerre après. |
| **Shuriken d'orage** | 3 PA, portée 2–6, 2/tour | 7–9 Tempête ; rebond 7–9 Tempête sur l'ennemi le plus proche (2 case(s) au plus) | Une étoile chargée d'électricité qui ricoche sur un deuxième ennemi. |
| **Coup de tonnerre** | 5 PA, portée 1, 1/tour | 18–24 Tempête | Toute la foudre accumulée, d'un seul coup. Bruyant, mais efficace. |
| **Court-circuit** | 2 PA, portée 1–8, sans ligne de vue, 2/tour | court_circuit | Fait exploser tout de suite ses images sur la case visée, plus fort que d'habitude. |
| **Rafale** | 3 PA, portée 1–3, 1/tour | 5–7 Tempête ; poussée de 2 case(s) | Un coup de vent électrique qui renvoie l'ennemi d'où il vient. |
| **Foudroiement** | 3 PA, portée 2–5, en ligne, 1/tour, relance 1 t. | téléportation sur la case ; 6–8 Tempête aux ennemis ; image | Traverse la ligne comme un éclair, en blessant tous les ennemis sur son passage, et laisse une image à son point de départ. |
| **Pas de l'éclair** | 2 PA, portée 1–4, 1/tour, relance 1 t. | téléportation sur la case ; image | Disparaît dans un flash et réapparaît un peu plus loin ; une image reste à sa place. |
| **Corps électrique** | 2 PA, portée soi, 1/tour, relance 2 t. | bouclier 10–14 (Tempête) | Une peau crépitante qui absorbe les coups. |
| **Vent porteur** | 2 PA, portée 0–4, 1/tour, relance 3 t. | +1 PM (2 t.) ; +20 Agilité (2 t.) | Un vent dans le dos pour elle ou un allié : plus vite, plus agile. |
| **Fondu au noir** | 2 PA, portée soi, 1/tour, relance 2 t. | invisible (2 t.) | Elle disparaît. Personne ne sait où elle est, pas même son percepteur. |
| **Surin** | 3 PA, portée 1, 2/tour | 8–11 Acier | Le petit couteau de tous les jours. Bien plus douloureux quand on ne l'a pas vu venir. |
| **Lame de jet** | 3 PA, portée 2–5, 2/tour | 7–10 Acier | Une lame lancée de loin, pour ceux qui n'aiment pas les mains sales. |
| **Exécution** | 5 PA, portée 1, 1/tour | 16–20 Acier | Le coup de grâce : d'autant plus fort que la cible est affaiblie. |
| **Arme d'obscurité** | 3 PA, portée 1–5, 1/tour | arme_ombre aux ennemis | Cache une lame d'ombre dans l'ombre d'un ennemi : elle le suit et frappe au début de son prochain tour. Ne révèle pas l'Ombre. |
| **Coupe-jarret** | 2 PA, portée 1, 1/tour | −2 PM (1 t.) aux ennemis | Un coup bas derrière le genou : l'ennemi ira moins loin. |
| **Entaille** | 3 PA, portée 1, 2/tour | 5–7 Acier ; −10 Résistance Acier (2 t.) | Une entaille dans l'armure : chaque nouvelle entaille la fragilise un peu plus (3 fois au plus). |
| **Dans le dos** | 2 PA, portée 1–4, 1/tour, relance 2 t. | dans_le_dos | Se glisse derrière l'ennemi visé. Portée 7 sur un ennemi marqué par une arme d'obscurité. |
| **Monde des ombres** | 2 PA, portée 0–4, 1/tour | monde_des_ombres | Envoie la cible (elle-même, un allié ou un ennemi) dans le Monde des ombres pour 2 tours, ou l'en fait sortir. Sur un ennemi : relance dans 2 tours. |
| **Affûtage** | 1 PA, portée soi, 1/tour | +20 Force (3 t.) | Elle aiguise ses lames : +20 Force, cumulable 3 fois. |

### Paladin

Paladin breveté de l'Ordre du Saint Paratonnerre. Béni par les dieux, foudroyé par eux aussi (souvent). Persuadé d'être l'Élu, comme les 214 autres Élus de sa promotion. PV 50, PA 6, PM 3, initiative 100. Départ : .

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Aura de bravoure** | 2 PA, portée soi | aura | Une aura dorée de 2 cases qui le suit pendant 3 tours : ses alliés dedans (lui compris) font +15 % de dégâts. Persuadés d'être des héros, ils frappent comme tels. Une seule aura à la fois : la nouvelle remplace l'ancienne. Rang 5 : un tour de plus. |
| **Coup béni** | 3 PA, portée 1, 2/tour | 9–12 Sacré aux ennemis | Un coup d'épée béni en série : le prêtre a signé la lame à la chaîne. |
| **Marteau lancé** | 3 PA, portée 2–5, 2/tour | 7–10 Sacré aux ennemis | Il lance son marteau béni. Il revient toujours (un écuyer court le chercher). |
| **Jugement** | 5 PA, portée 1, 1/tour | 20–26 Sacré aux ennemis | Le jugement divin tombe d'un seul coup, sans appel ni avocat. |
| **Onde sacrée** | 4 PA, portée soi, 1/tour | 8–11 Sacré aux ennemis | Une onde de lumière part de lui et frappe chaque ennemi dans son aura (à 1 case sans aura). |
| **Coup de bouclier** | 3 PA, portée 1, 1/tour | 5–7 Sacré aux ennemis ; poussée de 2 case(s) aux ennemis | Un grand coup de bouclier, blason en avant : l'ennemi recule de 2 cases. |
| **Sceau de pénitence** | 3 PA, portée 1–4, relance 2 t. | −2 PM au prochain tour aux ennemis | Un sceau de pénitence sur le front de l'ennemi : −2 PM à son prochain tour, le temps de réfléchir à ses fautes. |
| **Ruée sainte** | 2 PA, portée 2–5, en ligne, relance 2 t. | charge en ligne jusqu'au contact (effets suivants au contact seulement) | Il fonce en ligne droite jusqu'à la case visée ou au contact du premier combattant, sans frapper ; son aura le suit. |
| **Aura de protection** | 2 PA, portée soi | aura | Une aura argentée de 2 cases qui le suit pendant 3 tours : ses alliés dedans (lui compris) ont +10 % de résistance à tous les éléments. Une seule aura à la fois : la nouvelle remplace l'ancienne. Rang 5 : un tour de plus. |
| **Bénédiction** | 2 PA, portée 0–3, relance 3 t. | +30 Force (2 t.) aux alliés ; +30 Intelligence (2 t.) aux alliés | Une bénédiction en bonne et due forme : +30 Force et +30 Intelligence pendant 2 tours. |
| **Balise** | 2 PA, portée 1–5 | balise | Plante une balise sur une case libre (3 au plus, la plus ancienne part). Deux balises alignées à 6 cases au plus se relient par un arc qui frappe les ennemis qui y entrent ou y commencent leur tour. Un ennemi la casse en marchant dessus ou en la frappant. |
| **Étincelle** | 3 PA, portée 2–6, 2/tour | 7–10 Tempête aux ennemis | Une étincelle tirée au loin. Projectile : +25 % par arc traversé (2 au plus). |
| **Chaîne d'éclairs** | 4 PA, portée 2–5, 1/tour | 7–10 Tempête aux ennemis ; rebond 7–10 Tempête sur l'ennemi le plus proche (2 case(s) au plus) | Un éclair qui saute sur l'ennemi le plus proche (2 cases). La foudre ne tombe jamais deux fois au même endroit ; elle va à côté. |
| **Foudre céleste** | 5 PA, portée 3–6, 1/tour | 18–24 Tempête aux ennemis | Il lève l'épée au ciel et le ciel répond. Projectile : +25 % par arc traversé (2 au plus). |
| **Surtension** | 3 PA, portée 1–8, sans ligne de vue, 1/tour | surtension | Surcharge une de ses balises : chaque ennemi sur un de ses arcs ou à son contact subit les dégâts de l'arc × 1,5. |
| **Aimantation** | 3 PA, portée 2–5, 1/tour | attire de 3 case(s) aux ennemis | Un champ magnétique attire l'ennemi de 3 cases vers lui, à travers ses arcs s'il le faut. |
| **Électrocution** | 3 PA, portée 1–5, 1/tour | 4–6 Tempête aux ennemis ; −2 PM au prochain tour aux ennemis ; −1 PA (1 t.) aux ennemis | Une décharge qui raidit les jambes : −2 PM, et −1 PA de plus si l'ennemi est sur un arc. |
| **Saut d'éclair** | 2 PA, portée 1–8, sans ligne de vue, relance 2 t. | saut_balise | Il échange sa place avec une de ses balises, dans un éclair (et une odeur de brûlé). |
| **Bouclier statique** | 2 PA, portée soi, 1/tour | bouclier 12–16 (Tempête) ; +3 epines_tempete_fixes (1 t.) | Un bouclier qui crépite : il absorbe les coups et pique qui frappe au contact (3 épines Tempête). |
| **Paratonnerre vivant** | 2 PA, portée 0–4, relance 3 t. | paratonnerre aux alliés ; +1 PM (1 t.) aux alliés | La cible (lui ou un allié) sert de balise pendant 2 tours, avec ses arcs, et gagne 1 PM. Elle a signé une décharge. |

### Rôdeur

Tire de loin, file entre les arbres et prétend toujours connaître un raccourci. PV 50, PA 6, PM 3, initiative 100. Départ : .

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Pister** | 2 PA, portée 1–8, sans ligne de vue, 1/tour | trace aux ennemis | Il relève les traces, les brindilles cassées et les miettes de pain : +2 Traces sur la cible (3 au plus, 3 tours). |
| **Flèche** | 3 PA, portée 2–6, 2/tour | 5–8 Acier aux ennemis ; trace aux ennemis | Une flèche bien droite. Enfin, à peu près. +1 Trace. |
| **Tir perçant** | 4 PA, portée 3–7, 1/tour | 8–11 Acier aux ennemis ; trace aux ennemis | Une flèche lourde à pointe d'acier. Traverse les armures, et parfois le chapeau d'un voisin. +1 Trace. |
| **Tir de grâce** | 5 PA, portée 3–7, 1/tour | 15–20 Acier aux ennemis | Il vise longtemps, retient son souffle et ne rate (presque) jamais. |
| **Coup de dague** | 2 PA, portée 1, 2/tour | 3–5 Acier aux ennemis | Pour ceux qui s'approchent trop près, et pour ceux qu'il a pistés : +30 % par Trace de la cible, qui partent toutes. |
| **Collet** | 3 PA, portée 1–4, sans ligne de vue, 1/tour, relance 2 t. | piège invisible : [7–10 Acier aux ennemis ; −2 PM au prochain tour aux ennemis] | Un nœud coulant caché dans l'herbe. Le premier ennemi qui passe y laisse un bout de cheville et la moitié de son élan. |
| **Flèche de rabat** | 3 PA, portée 2–6, 1/tour | 3–5 Acier aux ennemis ; poussée de 2 case(s) aux ennemis ; trace aux ennemis | Une flèche qui pousse le gibier droit vers le piège. +1 Trace. |
| **Roulade** | 2 PA, portée 1–2, sans ligne de vue, 1/tour, relance 2 t. | téléportation sur la case | Une roulade élégante vers une case libre, pour reprendre ses distances. |
| **Couvert** | 2 PA, portée soi, cercle de rayon 0, 1/tour, relance 3 t. | +25 reduction_distance (2 t.) aux alliés | Derrière un buisson, un tronc ou un voisin : −25 % de dégâts reçus à distance (2 cases ou plus) pendant 2 tours. |
| **Œil de faucon** | 2 PA, portée 0–5, 1/tour, relance 4 t. | +2 Portée (2 t.) aux alliés ; +10 % Critique (2 t.) aux alliés | Il plisse les yeux comme un faucon (ou comme un myope) : +2 de portée et +10 % de critique pendant 2 tours. |
| **Mine** | 2 PA, portée 1–5, sans ligne de vue, 2/tour | piège invisible cercle de rayon 1 : [6–8 Flamme aux ennemis] | Un petit pot de poudre enterré : il saute (cercle de 1) au premier ennemi qui y entre, ou au Détonateur. 2 Mines à la fois. |
| **Flèche enflammée** | 3 PA, portée 2–6, 2/tour | 5–8 Flamme aux ennemis | Une flèche trempée dans la poix. Il prétend que c'est pour y voir clair. |
| **Bombe artisanale** | 4 PA, portée 2–5, cercle de rayon 1, sans ligne de vue, 1/tour | 7–10 Flamme aux ennemis | Une gourde de poudre et une mèche trop courte, lancée par-dessus les obstacles. |
| **Flèche explosive** | 5 PA, portée 3–7, cercle de rayon 1, 1/tour | 7–9 Flamme aux ennemis ; 7–9 Flamme aux ennemis | Elle explose à l'arrivée : gros dégâts à la cible, moitié autour. |
| **Détonateur** | 3 PA, portée soi, sans ligne de vue, 1/tour | detonateur | Il tire sur la ficelle : toutes ses Mines sautent d'un coup, +10 % par Mine qui saute. |
| **Mâchoire de loup** | 3 PA, portée 1–4, sans ligne de vue, 1/tour, relance 2 t. | piège invisible : [6–9 Flamme aux ennemis ; enchaine (3 t.) aux ennemis] | Un piège à loup bien graissé : la victime y reste enchaînée, à 3 cases au plus du piège, pendant 3 tours. |
| **Piège à fil** | 4 PA, portée 2–5, sans ligne de vue, 1/tour, relance 2 t. | piège invisible  : [8–11 Flamme aux ennemis] | Deux fils tendus en travers du chemin, un explosif à chaque bout : traverser un fil ou marcher sur un explosif fait tout sauter. |
| **Saut à la poudre** | 3 PA, portée 2–4, sans ligne de vue, 1/tour, relance 2 t. | téléportation sur la case ; 4–6 Flamme aux ennemis | Une pincée de poudre sous les bottes, et le voilà plus loin, les sourcils en moins. |
| **Écran de fumée** | 2 PA, portée soi, cercle de rayon 1, 1/tour, relance 3 t. | glyphe (2 t.) : [] | Un nuage de fumée autour de lui pendant 2 tours : personne ne voit au travers (lui non plus). |
| **Fusée éclairante** | 2 PA, portée 1–7, cercle de rayon 3, sans ligne de vue, 1/tour, relance 2 t. | revelation ; −15 Résistance Flamme (2 t.) aux ennemis | Une fusée qui éclaire tout (cercle de 3) : pièges ennemis et invisibles révélés, ennemis +15 % de dégâts Flamme reçus pendant 2 tours. |

### Théologue

Soigneur sacré. Bénit les alliés, sermonne les ennemis, et cite des textes que personne n'a lus. Le dimanche il soigne ; le reste de la semaine, il instruit des procès en hérésie. PV 50, PA 6, PM 3, initiative 100. Départ : .

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Terre consacrée** | 3 PA, portée 1–5, cercle de rayon 1, 1/tour, relance 3 t. | glyphe (3 t.) : [5–7 Sacré aux ennemis] | Il bénit le sol d'une croix de cinq cases pendant 3 tours : les alliés dessus reçoivent +20 % de soins et de boucliers, les ennemis qui y commencent leur tour se brûlent les pieds. |
| **Châtiment** | 4 PA, portée 2–5, 2/tour | 8–12 Sacré | Un rayon de lumière tombe sur la cible. Le ciel a l'air contrarié. |
| **Sermon** | 4 PA, portée 1–5, croix latine, en ligne, 1/tour | 4–7 Sacré aux ennemis ; soin 4–7 (Sacré) aux alliés | Une croix de paroles saintes : les ennemis qui s'y trouvent souffrent, les alliés reprennent courage (et encore plus si le croisement est sur une Terre consacrée). |
| **Coup de goupillon** | 2 PA, portée 1–4, 3/tour | 4–6 Sacré aux ennemis | Un coup d'eau bénite, à température ambiante. Ça pique un peu. |
| **Imposition des mains** | 3 PA, portée 0–3, 1/tour | soin 12–18 (Sacré) | Une main sur l'épaule, une prière, et les plaies se referment. Les remerciements sont facultatifs mais conseillés. |
| **Rempart de foi** | 2 PA, portée 0–3, 1/tour, relance 2 t. | bouclier 12–16 (Sacré) | Un halo doré qui encaisse les coups à votre place jusqu'à votre prochain tour. |
| **Absolution** | 3 PA, portée 0–5, 1/tour, relance 2 t., critique 0 % | retire les bonus aux ennemis ; retire les malus et les poisons aux alliés | Pardonne aux alliés leurs malus et leurs poisons, retire aux ennemis leurs bonus. Le Théologue prélève une petite commission spirituelle au passage. |
| **Génuflexion** | 3 PA, portée 1–4, 1/tour, relance 2 t. | −2 PM (1 t.) aux ennemis ; −15 % dégâts infligés (1 t.) aux ennemis | « À genoux ! » L'ennemi obéit, surpris : −2 PM et −15 % de dégâts infligés pendant 1 tour. |
| **Procession** | 2 PA, portée 1–4, sans ligne de vue, 1/tour, relance 2 t. | procession | Il se rend en procession sur une case libre, ou prend la place d'un allié (qui prend la sienne, en chantant). |
| **Indulgence** | 2 PA, portée 0–3, 1/tour, relance 4 t. | +1 PA (2 t.) aux alliés ; +1 PM (2 t.) aux alliés | Une indulgence plénière, payée d'avance bien sûr : +1 PA et +1 PM pendant 2 tours. |
| **Accusation** | 2 PA, portée 1–6, 2/tour | heresie aux ennemis | Il pointe l'ennemi du doigt : +2 crans d'Hérésie. Il y a toujours un coupable. |
| **Tison** | 3 PA, portée 1–5, 3/tour | 6–9 Flamme aux ennemis ; heresie aux ennemis | Un tison bien choisi dans le brasier du jour. +1 cran d'Hérésie. |
| **Autodafé** | 4 PA, portée 2–5, cercle de rayon 1, 1/tour | 5–8 Flamme aux ennemis ; heresie aux ennemis | On brûle les mauvais livres, et leurs lecteurs avec. +1 cran d'Hérésie à chaque ennemi touché. |
| **Feu purificateur** | 5 PA, portée 2–5, 1/tour | 18–24 Flamme aux ennemis ; heresie aux ennemis | Une colonne de feu qui purifie tout, l'ennemi compris. +1 cran d'Hérésie. |
| **Bûcher** | 4 PA, portée 1–4, 1/tour | 4–6 Flamme aux ennemis | Le procès est terminé : 4 à 6 Flamme par cran d'Hérésie de la cible, qui sont tous consommés. |
| **Commandement** | 3 PA, portée 1–5, 1/tour, relance 2 t. | commandement (2 t.) aux ennemis | « Tu ne bougeras point. » Pendant 2 tours, chaque case que l'ennemi marche lui coûte une Pénitence (3 Flamme et un cran d'Hérésie). |
| **La Question** | 3 PA, portée 1–3, 1/tour, relance 2 t. | −2 PA (1 t.) aux ennemis ; heresie aux ennemis | Juste quelques questions, posées avec des pinces : −2 PA pendant 1 tour et +1 cran d'Hérésie. |
| **Saut des flammes** | 2 PA, portée 1–3, sans ligne de vue, 1/tour, relance 2 t. | téléportation sur la case | Il traverse les flammes d'un bond, la soutane à peine roussie. |
| **Expiation** | 2 PA, portée 0–3, 1/tour, relance 2 t. | soin 6–9 (Flamme) aux alliés | Le feu qui purifie soigne aussi, un peu, ceux qui ont déjà avoué. |
| **Zèle** | 2 PA, portée 0–3, 1/tour, relance 3 t. | +40 Intelligence (2 t.) aux alliés | Un zèle brûlant pour la bonne cause : +40 Intelligence pendant 2 tours. |

## Sorts de race

| Sort | Caractéristiques | Effets | Lanceurs | Description |
|---|---|---|---|---|
| **Coup bas** | 3 PA, portée 1, 1/tour | 4–7 Tempête ; −1 PM au prochain tour | Gobelin | Un coup dans le genou. Pas glorieux, mais la cible marchera moins vite au prochain tour. |
| **Coup de semelle** | 3 PA, portée 1, 1/tour, relance 2 t. | 5–8 Acier ; poussée de 2 case(s) | Géant | Le Géant ne frappe pas vraiment : il avance le pied. Pour la cible, la différence est difficile à faire. |
| **Cri de guerre** | 3 PA, portée soi, cercle de rayon 2, sans ligne de vue, 1/tour, relance 4 t. | +10 % dégâts infligés (2 t.) aux alliés | Orc | « WAAAH ! » Personne ne sait ce que ça veut dire, mais tout le monde autour cogne plus fort. |
| **Fureur des profondeurs** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 4 t. | +15 % dégâts infligés (2 t.) | Nain | Acculé, le Nain se souvient de toutes les galeries qu'on lui a volées : +15 % de dégâts pendant 2 tours. Seulement sous 50 % de PV. |
| **Pas léger** | 2 PA, portée 1–3, sans ligne de vue, 1/tour, relance 3 t. | téléportation sur la case | Elfe | Un bond gracieux vers une case libre. L'herbe n'en garde même pas la trace. |
| **Ragot** | 2 PA, portée 2–6, 1/tour, relance 3 t. | −1 PA (1 t.) aux ennemis ; −10 % dégâts infligés (1 t.) aux ennemis | Mycélien | « Tu sais ce qu'on dit sur toi ? » La rumeur fait son chemin : −1 PA et −10 % de dégâts infligés pendant 1 tour. |
| **Ralliement** | 1 PA, portée soi, sans ligne de vue, 1/tour, relance 4 t. | +2 PA tout de suite | Humain | Un cri d'encouragement. À soi-même, faute d'alliés pour l'instant. |
| **Remonter les os** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 3 t. | soin 15 (Impie) | Squelette | Le tibia ici, la rotule là… Il en reste une, mais ça tiendra. Soigne 15 % de ses PV max. |
| **Éruption** | 3 PA, portée soi, cercle de rayon 1, sans ligne de vue, 1/tour, relance 3 t. | 4–7 Flamme aux ennemis | Arkhé | L'Arkhé laisse déborder ce qu'il a dedans. Ceux qui se tenaient trop près s'en souviendront. |
| **Éruption** | 3 PA, portée soi, cercle de rayon 1, sans ligne de vue, 1/tour, relance 3 t. | 4–7 Acier aux ennemis | Arkhé | L'Arkhé laisse déborder ce qu'il a dedans : des éclats de métal. Ceux qui se tenaient trop près s'en souviendront. |
| **Éruption** | 3 PA, portée soi, cercle de rayon 1, sans ligne de vue, 1/tour, relance 3 t. | 4–7 Givre aux ennemis | Arkhé | L'Arkhé laisse déborder ce qu'il a dedans : une gerbe de glace. Ceux qui se tenaient trop près s'en souviendront. |
| **Éruption** | 3 PA, portée soi, cercle de rayon 1, sans ligne de vue, 1/tour, relance 3 t. | 4–7 Tempête aux ennemis | Arkhé | L'Arkhé laisse déborder ce qu'il a dedans : une décharge d'orage. Ceux qui se tenaient trop près s'en souviendront. |

## Sorts des monstres

| Sort | Caractéristiques | Effets | Lanceurs | Description |
|---|---|---|---|---|
| **Appel** | 2 PA, portée 0–4, 1/tour, relance 2 t. | +1 PA tout de suite aux alliés | Adjudant Rotule (élite), palier 2, Le Colonel Ossature (mini-boss), palier 2 | « Présent ! » Même les morts répondent. |
| **Attention, ça tombe !** | 4 PA, portée 2–4, croix latine, en ligne, 1/tour, relance 1 t. | 5–7 Acier | Abatteur en chef (élite), palier 2, Bûcheron de Brumerive, palier 2 | Il crie toujours avant. Personne n'écoute jamais. |
| **Bal de minuit** | 3 PA, portée 0–3, 1/tour, relance 1 t. | soin 7–10 (Flamme) aux alliés | Cendrillon, palier 4, Marraine Cendrée (élite), palier 4 | Une valse de cendre qui referme les plaies d'un fidèle. |
| **Baptême express** | 4 PA, portée 1–2, 1/tour | 10 Sacré | Colombe baptiste, palier 1 | Un coup de bec bénit, puis elle s'envole. |
| **Barrissement** | 3 PA, portée soi, cercle de rayon 2 (sans le lanceur), sans ligne de vue, 1/tour, relance 1 t. | 3–5 Tempête aux ennemis ; −1 PM (1 t.) aux ennemis | Olifant de guerre, palier 4, Olifant-tour (élite), palier 5 | Le cor d'origine. Les oreilles saignent, les jambes flanchent. |
| **Battement d'ailes** | 3 PA, portée 1–2, 2/tour | 3–5 Tempête ; poussée de 1 case(s) | Ampa brun, palier 2, Ampa empire, palier 2, Ampa onyx, palier 3, Ampa stratos, palier 2, Grand ampa brun (élite), palier 2, Grand ampa empire (élite), palier 2, Grand ampa onyx (élite), palier 3, Grand ampa stratos (élite), palier 2 | Il ne sait pas voler. Il sait très bien souffler. |
| **Bavardage** | 2 PA, portée 1–3, 1/tour, relance 1 t. | −1 PA (1 t.) | Grand Réseau errant (élite), palier 2, La Rumeur (mini-boss), palier 2, Limace reine (élite), palier 1, Pied-de-Mouton ancestral (élite), palier 2, Vesse-de-loup bavarde, palier 1 | « Et là, tu sais pas ce qu'elle m'a dit… » Vous en oubliez d'agir. |
| **Bave froide** | 3 PA, portée 2–4, 1/tour | 3–4 Givre ; −1 PM au prochain tour | Limace gourmande, palier 1, Limace reine (élite), palier 1 | Gluante, glacée, et elle colle aux bottes. |
| **Bond** | 4 PA, portée 1–3, 1/tour, relance 2 t. | téléportation sur la case | Lion de Juda, palier 3 | Le lion saute sur sa proie (un tour sur deux). |
| **Bouclier levé** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 2 t. | bouclier 8–12 (Acier) | Milicien de Hautepierre, palier 2, Sergent de la milice (élite), palier 2 | Position de garde numéro 3. Il ne connaît que celle-là, mais il la connaît bien. |
| **Bouderie** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 2 t. | bouclier 4–6 (Givre) | Morille grincheuse, palier 1, Vieille Morille rancunière (élite), palier 1 | Elle boude. C'est étonnamment efficace. |
| **Boulon chauffé à blanc** | 4 PA, portée 2–5, 1/tour | 5–7 Flamme | Ferrailleur blindé (élite), palier 2, Ferrailleur orc, palier 2 | Il sort du four. Il y retourne, à travers vous. |
| **Bourrasque** | 4 PA, portée 2–6, 1/tour | 5–8 Tempête ; poussée de 2 case(s) | L'Indécis (mini-boss), palier 2, phase 1 (70 % PV) | « Non, la Tempête ! » Un coup de vent pour vous éloigner. |
| **Bourrasque de grange** | 3 PA, portée 2–5, 1/tour | 8–12 Tempête ; poussée de 2 case(s) | Père Fauchard, Épouvantail en chef (mini-boss), palier 2 | Il ouvre les portes de la grange : le courant d'air fait le reste. |
| **Brasier** | 4 PA, portée 2–7, 1/tour | 12–18 Flamme | Le Souverain Cendré (mini-boss), palier 5 | Le sol s'embrase sous vos pieds. |
| **Bélier humain** | 4 PA, portée 1–3, croix latine, en ligne, 1/tour | 5–8 Acier | Défonceur de portes (élite), palier 3 | Il fonce tête baissée. Il n'a jamais compris pourquoi ça fait mal aux autres et pas à lui. |
| **Bénédiction de Raphaël** | 3 PA, portée 1–5, croix latine, en ligne, 1/tour | soin 20 (Sacré) aux alliés | Archange Raphaël (mini-boss), palier 3 | Une croix de lumière qui soigne les alliés. |
| **Bêlement** | 2 PA, portée 1–2, 1/tour, relance 1 t. | −1 PM (1 t.) | Agneau géant, palier 1, Agneau-Montagne (élite), palier 1, Grand Bélier Corne-de-Brume (élite), palier 2, Grand Esprit des cimes (élite), palier 2 | Un « bêê » si grave que le sol tremble. Vos jambes aussi. |
| **Caillou d'échauffement** | 3 PA, portée 2–4, 1/tour | 3–5 Acier | Apprenti braillard, palier 1, Gorgrak la Grande Gueule (mini-boss), palier 2, Grand Gueulard (élite), palier 2 | On s'échauffe la voix, et le bras. |
| **Cendres ardentes** | 4 PA, portée 2–5, 1/tour | 6–9 Flamme | Cendrillon, palier 4, Marraine Cendrée (élite), palier 4 | Une poignée de cendre du Souverain, jetée au visage. Ça ne part pas. |
| **Cercle de sève** | 3 PA, portée soi, cercle de rayon 2, sans ligne de vue, 1/tour, relance 3 t. | glyphe (2 t.) : [soin 8–12 (Tempête) aux alliés ; −2 PM (1 t.) aux ennemis] | Arbre millénaire (élite), palier 2 | L'arbre plonge ses racines tout autour de lui. Ce qui pousse là le soigne ; ce qui marche là s'enlise. |
| **Champ maudit** | 3 PA, portée 1–4, cercle de rayon 1, sans ligne de vue, 1/tour, relance 2 t. | glyphe (2 t.) : [3–5 Tempête aux ennemis ; −1 PM (1 t.) aux ennemis] | Grand Épouvantail (élite), palier 2 | La terre se couvre d'épis noirs qui piquent les chevilles. |
| **Charge d'olifant** | 5 PA, portée 1, 1/tour | 9–13 Acier ; poussée de 2 case(s) | Olifant de guerre, palier 4, Olifant-tour (élite), palier 5 | Trois tonnes de bonne humeur, lancées droit sur vous. |
| **Charge de la Brèche** | 5 PA, portée 2–5, en ligne, 1/tour, relance 2 t. | 10–14 Acier ; poussée de 2 case(s) | Grondin, Bélier de la Brèche (mini-boss), palier 4, phase 2 (50 % PV) | Les chaînes lâchent : le bélier dévale la pente. Ce qui est devant lui ne le reste pas. |
| **Charge du grand cerf** | 5 PA, portée 1, 1/tour | 14–20 Tempête | Grand cerf de la Lisière (élite), palier 2 | Majestueux. Puis très, très douloureux. |
| **Charge laineuse** | 4 PA, portée 2–3, en ligne, 1/tour, relance 1 t. | charge en ligne jusqu'au contact (effets suivants au contact seulement) ; 5–7 Tempête | Bélier des cimes, palier 1, Grand Bélier Corne-de-Brume (élite), palier 2 | Trois cases d'élan, une tonne de laine, une étincelle au bout. |
| **Chausse-trape** | 3 PA, portée 1–4, sans ligne de vue, 1/tour, relance 2 t. | piège invisible : [8–12 Tempête aux ennemis ; −2 PM (1 t.) aux ennemis] | Frondeur vétéran (élite), palier 2 | Des cailloux pointus semés dans l'herbe. Vingt ans de métier : on ne les voit jamais avant de marcher dessus. |
| **Cocon** | 4 PA, portée 1–4, 1/tour, relance 1 t. | 6–9 Givre ; −2 PA (1 t.) | Grande Tisseuse (élite), palier 3 | Elle vous emballe pour plus tard. |
| **Complainte** | 3 PA, portée 1–4, cercle de rayon 1, 1/tour, relance 2 t. | 3–5 Givre aux ennemis | Grande Pleureuse (élite), palier 1, Pleureuse de l'Ossuaire, palier 1 | Une plainte si triste que les os eux-mêmes frissonnent. |
| **Corvée** | 3 PA, portée 1–4, 1/tour, relance 1 t. | 3–5 Impie ; −2 PA (1 t.) | Adjudant Rotule (élite), palier 2, Fémur du Général (élite), palier 1, Le Colonel Ossature (mini-boss), palier 2 | Corvée de patates, pour l'éternité. |
| **Coup d'acier** | 4 PA, portée 1, 2/tour | 8–11 Acier | L'Indécis (mini-boss), palier 2 | « Je suis l'Acier ! » Pour l'instant. |
| **Coup d'os** | 3 PA, portée 1, 2/tour | 3–5 Impie | Fémur du Général (élite), palier 1, Os errant, palier 1 | Il frappe avec lui-même. Ça fait mal aux deux. |
| **Coup d'épée réglementaire** | 4 PA, portée 1, 1/tour | 7–10 Acier | Milicien de Hautepierre, palier 2, Sergent de la milice (élite), palier 2 | Exécuté selon le manuel de la milice, page 12. |
| **Coup de baguette** | 4 PA, portée 1–4, cercle de rayon 1, 1/tour | 6–8 Flamme ; −1 PA (1 t.) | Marraine Cendrée (élite), palier 4 | Un geste gracieux, une citrouille qui explose. |
| **Coup de bec** | 3 PA, portée 1, 2/tour | 5–7 Acier | Ampa cramoisi, palier 2, Ampa cristal, palier 3, Ampa ocre, palier 2, Ampa onyx, palier 3, Ampa stratos, palier 2, Grand ampa cramoisi (élite), palier 2, Grand ampa cristal (élite), palier 3, Grand ampa ocre (élite), palier 2, Grand ampa onyx (élite), palier 3, Grand ampa stratos (élite), palier 2 | Un bec d'aigle au bout d'un cou d'autruche : il frappe de loin et de haut. |
| **Coup de bec** | 3 PA, portée 1, 1/tour | 5–7 Acier | Corbac chef espion (élite), palier 4, Corbac espion, palier 3 | Toujours dans l'œil. Il vise bien, il a de l'entraînement. |
| **Coup de branche** | 4 PA, portée 1, 1/tour | 10–15 Acier | Arbre calciné, palier 3, Arbre millénaire (élite), palier 2, Arbre vivant, palier 1 | Lent à venir, long à oublier. |
| **Coup de bâton** | 3 PA, portée 1–2, 2/tour | 5–7 Acier | Contremaître en chef (élite), palier 3, Contremaître zélé, palier 2 | Motivation par l'exemple. Et par le bâton. |
| **Coup de bâton** | 5 PA, portée 1, 1/tour | 10–13 Acier | Le Doyen Lentissime (mini-boss), palier 2 | Il lève le bâton. Lentement. Très lentement. Puis très vite. |
| **Coup de bélier** | 5 PA, portée 1, 1/tour | 12–16 Acier ; poussée de 2 case(s) | Grondin, Bélier de la Brèche (mini-boss), palier 4 | Le coup qui a fait trembler la Grande Porte. Vous êtes moins solide qu'une porte. |
| **Coup de cognée** | 4 PA, portée 1, 1/tour | 7–10 Acier | Abatteur en chef (élite), palier 2, Bûcheron de Brumerive, palier 2 | Bien droit, comme pour un chêne. Vous n'êtes pas un chêne. |
| **Coup de corne** | 3 PA, portée 1, 2/tour | 4–6 Tempête | Agneau-Montagne (élite), palier 1, Bélier des cimes, palier 1, Grand Bélier Corne-de-Brume (élite), palier 2 | Le classique. |
| **Coup de faux** | 4 PA, portée 1, 2/tour | 14–20 Tempête | Père Fauchard, Épouvantail en chef (mini-boss), palier 2 | Le Père Fauchard fauche tout ce qui dépasse. Vous dépassez. |
| **Coup de fourche** | 4 PA, portée 1–2, 1/tour | 6–9 Tempête | Grand Épouvantail (élite), palier 2, Épouvantail démotivé, palier 2, Épouvantail en arrêt maladie, palier 2 | Trois dents, une seule intention. |
| **Coup de fronde** | 3 PA, portée 2–5, 2/tour | 3–6 Tempête | Frondeur vétéran (élite), palier 2, Gobelin frondeur, palier 1 | Un caillou bien ajusté. Le gobelin a été payé à la pièce. |
| **Coup de hache** | 4 PA, portée 1, 1/tour | 7–10 Acier | Défonceur de portes (élite), palier 3, Gobelin briseur, palier 2 | Il brise les portes. Les genoux, c'est en bonus. |
| **Coup de massue** | 4 PA, portée 1, 1/tour | 8–11 Acier ; poussée de 1 case(s) | Troll des ponts, palier 3, Troll gastronome (élite), palier 4 | Pas de technique, beaucoup de massue. |
| **Coup de pioche** | 3 PA, portée 1, 2/tour | 4–6 Acier | Apprenti mineur, palier 1, Contrôleur des Poids et Mesures (élite), palier 2, Taupe contremaîtresse (élite), palier 1 | Stage non payé, coups bien appuyés. |
| **Coup de poing de séance** | 4 PA, portée 1, 2/tour | 8–11 Flamme | Gorgrak la Grande Gueule (mini-boss), palier 2 | La séance est ouverte. Votre arcade aussi. |
| **Coup de ramure** | 4 PA, portée 1, 1/tour | 8–12 Tempête | Cerf enchanté, palier 1, Grand cerf de la Lisière (élite), palier 2 | Des bois enchantés, mais des bois quand même. Il charge comme le vent. |
| **Coup de source** | 4 PA, portée 1, 2/tour | 6–9 Acier | Gardien de source, palier 2, Gardien du Puits (élite), palier 2 | Un coup chargé de tout ce que la source a de solide. |
| **Coup de surin** | 3 PA, portée 1, 2/tour | 5–7 Impie | Chef de bande (élite), palier 3, Détrousseur des grands chemins, palier 3 | Dans l'ombre, sans prévenir, sans facture. |
| **Coup de tête** | 3 PA, portée 1, 2/tour | 3–5 Acier ; poussée de 1 case(s) | Agneau géant, palier 1, Agneau-Montagne (élite), palier 1 | Un agneau, c'est mignon. Un agneau de la taille d'un cheval, c'est un bélier qui s'ignore. |
| **Coup de tête** | 3 PA, portée 1, 2/tour | 4–6 Flamme | Apprenti braillard, palier 1, Goret à trois défenses (élite), palier 1, Grand Gueulard (élite), palier 2 | La méthode orque : tête d'abord, réflexion jamais. |
| **Course folle** | 2 PA, portée soi, 1/tour, relance 2 t. | +2 PM (1 t.) | Ampa onyx, palier 3, Grand ampa onyx (élite), palier 3 | Personne ne rattrape un ampa onyx. Surtout pas à la nuit tombée. |
| **Crachat acide** | 4 PA, portée 2–4, 1/tour | 5–8 Flamme | Grouilleur, palier 1, Grouilleur ancestral (élite), palier 2 | Ça fume, ça pique, ça ne part pas au lavage. |
| **Crachat de feu** | 4 PA, portée 2–4, cercle de rayon 1, 1/tour | 5–7 Flamme | Grouilleur de braise, palier 3 | L'acide a pris feu. Il en est très fier. |
| **Crachat de lave** | 3 PA, portée 2–6, cercle de rayon 1, 1/tour | 4–6 Flamme | Le Balourd des Abîmes (mini-boss), palier 2 | Il n'a pas de manières. Il a de la lave. |
| **Cri d'encouragement** | 2 PA, portée 0–4, 1/tour, relance 2 t. | +10 % dégâts infligés (2 t.) aux alliés | Apprenti braillard, palier 1, Ferrailleur blindé (élite), palier 2, Grand Gueulard (élite), palier 2 | « ALLEZ ! » L'allié n'a rien compris, mais il tape plus fort. |
| **Cri de raid** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 3 t. | +25 Force (2 t.) aux alliés | Krasbouk, Chef de Raid (syndiqué) (mini-boss), palier 2 | « Pour la prime ! » Ses muscles y croient. |
| **Cri glacé** | 3 PA, portée 1–3, 2/tour | 3–5 Givre ; −1 PM (1 t.) | Ampa cramoisi, palier 2, Ampa cristal, palier 3, Ampa empire, palier 2, Ampa roux, palier 2, Grand ampa cramoisi (élite), palier 2, Grand ampa cristal (élite), palier 3, Grand ampa empire (élite), palier 2, Grand ampa roux (élite), palier 2 | Un cri de rapace, en plus froid. On en a les jambes coupées. |
| **Crise d'identité** | 3 PA, portée soi, cercle de rayon 2, 1/tour, relance 2 t. | −10 Résistance Flamme (2 t.) aux ennemis ; −10 Résistance Givre (2 t.) aux ennemis | Gardien du Puits (élite), palier 2, Grand Mal-Éclos (élite), palier 2 | Il ne sait plus ce qu'il est. Vos résistances non plus. |
| **Croc sanglant** | 4 PA, portée 1, 1/tour | 9–13 Tempête | Loup alpha (élite), palier 2 | Le chef de meute ne mord pas : il signe. |
| **Crépitement** | 3 PA, portée 1, 2/tour | 2–3 Flamme ; 1–2 Tempête | Grande Étincelle (élite), palier 1, Étincelle folle, palier 1 | Elle crépite, elle claque, elle brûle un peu, elle électrise beaucoup. |
| **Embuscade** | 3 PA, portée 1–4, sans ligne de vue, 1/tour, relance 2 t. | piège invisible : [9–13 Impie aux ennemis ; −2 PM (1 t.) aux ennemis] | Chef de bande (élite), palier 3 | Ils étaient cachés dans le fossé. Ils y sont toujours, d'ailleurs. |
| **Estocade de pillard** | 3 PA, portée 1, 2/tour | 5–7 Acier | Gobelin pillard, palier 2, Pillard émérite (élite), palier 2 | Un coup rapide, avant que la victime ne compte ses poules. |
| **Exorcisme** | 3 PA, portée 1, 1/tour | exorcisme (2 t.) aux ennemis | Archange Raphaël (mini-boss), palier 3 | La cible sera achevée par les prochains dégâts Sacré. |
| **Facture** | 2 PA, portée 1–3, 1/tour, relance 1 t. | −1 PA (1 t.) | Apprenti mineur, palier 1, Golem de filon d'or (élite), palier 2, Grand Trésorier Orbaril (mini-boss), palier 2 | « Pour la consultation. » Vous n'avez rien demandé. |
| **Facture groupée** | 3 PA, portée soi, cercle de rayon 2, 1/tour, relance 2 t. | −1 PA (1 t.) aux ennemis | Contrôleur des Poids et Mesures (élite), palier 2 | Une seule facture pour tout le monde. Montant : tout. |
| **Filaments** | 3 PA, portée 2–4, 1/tour | 3–5 Acier ; attire de 2 case(s) | Grand Réseau errant (élite), palier 2, Mycélium errant, palier 2 | Des filaments blancs qui vous ramènent vers lui, gentiment, fermement. |
| **Finalement, le feu !** | 4 PA, portée 1, 2/tour | 7–10 Flamme ; poison 2–3 Flamme par tour (2 t.) | L'Indécis (mini-boss), palier 2, phase 2 (30 % PV) | Il a choisi. Il le regrette déjà, mais vous plus encore. |
| **Flèche cupide** | 4 PA, portée 1–5, 1/tour | 10 Flamme | Cupidon, palier 1 | Elle ne rend personne amoureux, mais elle vole quelques PV. |
| **Fouet de flammes** | 4 PA, portée 1–3, 1/tour | 6–9 Flamme ; attire de 1 case(s) | Le Balourd des Abîmes (mini-boss), palier 2 | Il vous ramène vers lui, poliment, par le cou. |
| **Galerie** | 2 PA, portée 1–3, 1/tour, relance 1 t. | téléportation sur la case | Taupe contremaîtresse (élite), palier 1, Taupe-pioche, palier 1 | Elle s'enterre ici et ressort là. Sans payer le péage. |
| **Garde-à-vous** | 2 PA, portée soi, 1/tour, relance 2 t. | +15 Résistance Acier (1 t.) ; +15 Résistance Givre (1 t.) | Vétéran de la Première Ombre, palier 2 | Le dos droit, la mâchoire serrée (elle tient mal). |
| **Gargouillis** | 3 PA, portée 2–4, 1/tour | 5–7 Givre | Gargouille, palier 4, Gargouille de la Grande Porte (élite), palier 4 | Elle crache l'eau de pluie de la semaine. Glacée. |
| **Glaive** | 3 PA, portée 1, 2/tour | 20 Acier | Ange, palier 2 | Deux coups de glaive valent mieux qu'un sermon. |
| **Gnôle de raid** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 3 t. | soin 6–9 (Acier) | Défonceur de portes (élite), palier 3, Gobelin briseur, palier 2 | Une gorgée de gnôle. Ça soigne, d'après l'étiquette. |
| **Grande moisson** | 4 PA, portée soi, cercle de rayon 1 (sans le lanceur), 1/tour | 15–22 Tempête aux ennemis | Père Fauchard, Épouvantail en chef (mini-boss), palier 2, phase 2 (30 % PV) | Un moulinet de faux autour de lui. Rien ne repousse, surtout pas vous. |
| **Griffe de Juda** | 5 PA, portée 1, 1/tour | 1–50 Sacré | Lion de Juda, palier 3 | Un coup de patte imprévisible. |
| **Griffe-pioche** | 3 PA, portée 1, 2/tour | 3–5 Acier | Taupe contremaîtresse (élite), palier 1, Taupe-pioche, palier 1 | Elle creuse plus vite que les nains. Ils lui en veulent. |
| **Griffes de pierre** | 4 PA, portée 1, 1/tour | 7–10 Givre | Gargouille, palier 4, Gargouille de la Grande Porte (élite), palier 4 | Trois siècles à garder une gouttière gelée, ça aiguise les griffes. |
| **Grignotage** | 2 PA, portée 1, 1/tour | 1–2 Acier ; −1 PM au prochain tour | Rat des galeries, palier 1, Rat-roi (élite), palier 1 | Le rat s'attaque aux lacets. On avance moins vite. |
| **Groin brûlant** | 3 PA, portée 1–2, 1/tour | 2–3 Flamme ; poison 1–2 Flamme par tour (1 t.) | Goret de braise, palier 1, Goret à trois défenses (élite), palier 1 | Il s'est roulé dans les braises. Il vous en fait profiter. |
| **Grêle** | 4 PA, portée 2–6, cercle de rayon 1, sans ligne de vue, 1/tour | 5–8 Tempête aux ennemis | Le Doyen Lentissime (mini-boss), palier 2, phase 1 (70 % PV) | Des grêlons gros comme des moutons. Ce sont peut-être des moutons. |
| **Hachette de jet** | 3 PA, portée 2–5, 1/tour | 4–6 Acier | Krasbouk, Chef de Raid (syndiqué) (mini-boss), palier 2 | Il en a toujours une de rechange, glissée dans la botte. |
| **Hachoir réglementaire** | 4 PA, portée 1, 1/tour | 7–10 Acier | Krasbouk, Chef de Raid (syndiqué) (mini-boss), palier 2 | Coup porté selon l'article 3 du contrat de raid. |
| **Heures sup'** | 2 PA, portée 1–4, 1/tour, relance 2 t. | +2 PA tout de suite aux alliés | Contremaître en chef (élite), palier 3, Contremaître zélé, palier 2 | Un collègue gagne 2 PA tout de suite. Non payés, évidemment. |
| **Hurlement** | 3 PA, portée soi, cercle de rayon 2, 1/tour, relance 2 t. | −1 PM (1 t.) aux ennemis | Gorgrak la Grande Gueule (mini-boss), palier 2, phase 1 (70 % PV), Grand Gueulard (élite), palier 2 | Si fort que vos jambes refusent d'avancer vers lui. |
| **Il paraît que…** | 2 PA, portée 1–5, 1/tour, relance 1 t. | téléportation sur la case | La Rumeur (mini-boss), palier 2, phase 1 (70 % PV) | Elle disparaît dans un champignon et ressort d'un autre. Personne ne sait d'où elle vient. |
| **Jaillissement** | 4 PA, portée 1–5, en ligne, 1/tour, relance 1 t. | 4–7 Givre aux ennemis | Gardien de source, palier 2, Gardien du Puits (élite), palier 2, L'Indécis (mini-boss), palier 2 | La source jaillit d'un coup, droit devant, glacée. |
| **Javelot de service** | 4 PA, portée 2–5, 1/tour | 5–7 Impie | Adjudant Rotule (élite), palier 2, Vétéran de la Première Ombre, palier 2 | Le javelot réglementaire. Le même depuis la Première Ombre. |
| **Jet d'acide ancestral** | 5 PA, portée 2–5, cercle de rayon 1, 1/tour | 7–11 Flamme | Grouilleur ancestral (élite), palier 2 | Une recette transmise de grouilleur en grouilleur depuis mille générations. |
| **Jet de flamme** | 3 PA, portée 2–4, 1/tour | 3–5 Flamme | Grand Mal-Éclos (élite), palier 2, Grande Étincelle (élite), palier 1, Élémentaire mal éclos, palier 1 | Il voulait faire de l'eau. C'est sorti en feu. |
| **Jet de givre** | 3 PA, portée 2–4, 1/tour | 3–5 Givre | Grand Mal-Éclos (élite), palier 2, L'Indécis (mini-boss), palier 2, phase 1 (70 % PV), Élémentaire mal éclos, palier 1 | Il voulait faire du feu. C'est sorti en glace. |
| **La bourse ou la vie** | 3 PA, portée 1–2, 1/tour | 3–5 Tempête ; −15 Perception (2 t.) | Chef de bande (élite), palier 3, Détrousseur des grands chemins, palier 3 | Vous choisissez la bourse. Il prend quand même un peu de la vie. |
| **Lame de braise** | 4 PA, portée 1, 1/tour | 8–11 Flamme | Le Balourd des Abîmes (mini-boss), palier 2 | Une épée faite de feu. Ou un feu en forme d'épée : il n'a jamais su. |
| **Lame de cendre** | 4 PA, portée 1, 2/tour | 22–30 Flamme | Le Souverain Cendré (mini-boss), palier 5 | Une épée noire qui laisse des braises dans la plaie. |
| **Lance rouillée** | 4 PA, portée 1–2, 1/tour | 6–9 Acier | Adjudant Rotule (élite), palier 2, Vétéran de la Première Ombre, palier 2 | Trois siècles de service, et toujours pas de lance neuve. |
| **Lancer de lampe** | 3 PA, portée 2–4, 1/tour | 3–5 Tempête | Apprenti mineur, palier 1, Contrôleur des Poids et Mesures (élite), palier 2 | La lampe était éteinte. Elle ne l'est plus. |
| **Lancer de rocher** | 4 PA, portée 2–5, 1/tour | 5–8 Givre | Troll des ponts, palier 3, Troll gastronome (élite), palier 4 | Il arrache un bloc de pont gelé par le Fleuve Gris et vous le rend. |
| **Larmes glacées** | 4 PA, portée 2–5, 1/tour | 4–6 Givre ; −1 PM au prochain tour | Grande Pleureuse (élite), palier 1, Pleureuse de l'Ossuaire, palier 1 | Elle vous pleure d'avance. Ça gèle. |
| **Licenciement** | 4 PA, portée 1–2, 1/tour | 6–9 Flamme ; poussée de 3 case(s) | Contremaître en chef (élite), palier 3 | « Vous êtes viré ! » Et pour être sûr que vous ne reveniez pas, il brûle votre badge. Sur vous. |
| **Marinade** | 3 PA, portée 1–2, 1/tour | poison 4–6 Flamme par tour (3 t.) ; −10 Résistance Flamme (3 t.) | Troll gastronome (élite), palier 4 | Il vous assaisonne avant cuisson. Le feu vous fera plus mal ensuite. |
| **Marmite de braise** | 4 PA, portée 2–6, cercle de rayon 1, sans ligne de vue, 1/tour | 5–8 Flamme aux ennemis | Gorgrak la Grande Gueule (mini-boss), palier 2, phase 1 (70 % PV) | Le repas de la réunion. Servi brûlant, sur la tête. |
| **Marteau-tampon** | 4 PA, portée 1, 2/tour | 8–11 Acier | Grand Trésorier Orbaril (mini-boss), palier 2 | « Payé. » Le tampon s'imprime sur votre front. |
| **Masse de ferraille** | 4 PA, portée 1, 1/tour | 6–9 Acier ; poussée de 1 case(s) | Ferrailleur blindé (élite), palier 2, Ferrailleur orc, palier 2 | Une masse faite de tout ce qui traînait. Surtout de l'enclume. |
| **Morsure** | 3 PA, portée 1, 2/tour | 3–5 Tempête | Loup alpha (élite), palier 2, Loup cendreux, palier 3, Loup des collines, palier 1 |  |
| **Morsure brûlante** | 3 PA, portée 1, 1/tour | 4–6 Flamme ; poison 2–3 Flamme par tour (2 t.) | Loup cendreux, palier 3 | Ses crocs gardent la chaleur de la Cendre. |
| **Morsure de rat** | 3 PA, portée 1, 2/tour | 3–5 Acier | Rat des galeries, palier 1, Rat-roi (élite), palier 1 | Petite, mais elle revient souvent. |
| **Morsure glacée** | 3 PA, portée 1, 1/tour | 4–6 Givre ; poison 2–3 Givre par tour (2 t.) | Grande Tisseuse (élite), palier 3, La Mère-Toile (mini-boss), palier 2, Tisseuse de brume, palier 2 | Le venin des tisseuses gèle le sang. Et l'humeur. |
| **Morsure royale** | 4 PA, portée 1, 1/tour | 7–10 Sacré | Rat-roi (élite), palier 1 | Une morsure par droit divin. |
| **Nuage de rancune** | 4 PA, portée 1–5, cercle de rayon 1, 1/tour | poison 2–3 Givre par tour (3 t.) ; −1 Portée (1 t.) | Vieille Morille rancunière (élite), palier 1 | Elle n'oublie rien. Vos poumons non plus. |
| **Nuage de spores** | 4 PA, portée 2–5, cercle de rayon 1, sans ligne de vue, 1/tour, relance 1 t. | 2–3 Givre aux ennemis ; poison 1–2 Givre par tour (2 t.) aux ennemis | La Rumeur (mini-boss), palier 2, Pied-de-Mouton ancestral (élite), palier 2, Vesse-de-loup bavarde, palier 1 | Elle crache des spores en racontant sa vie. Les deux sont toxiques. |
| **Nuée de corbeaux** | 3 PA, portée 2–5, 1/tour | 4–6 Tempête | Grand Épouvantail (élite), palier 2, Épouvantail démotivé, palier 2 | Il ne fait plus peur aux corbeaux, alors il travaille avec eux. |
| **Nuée de la comtesse** | 5 PA, portée 1–4, cercle de rayon 1, 1/tour | 5–7 Impie | Vampipistrelle comtesse (élite), palier 2 | Toute la famille vient dîner. Vous êtes le dîner. |
| **On dit que…** | 4 PA, portée 2–6, 1/tour | 6–9 Givre | La Rumeur (mini-boss), palier 2 | Un ragot lancé à la volée. Il touche toujours quelqu'un. |
| **Pesée** | 2 PA, portée 0–4, 1/tour, relance 2 t. | +10 % dégâts infligés (2 t.) aux alliés | Contrôleur des Poids et Mesures (élite), palier 2 | Il pèse l'allié, le trouve trop léger, et le lui reproche. Ça motive. |
| **Pinces** | 3 PA, portée 1, 2/tour | 4–7 Flamme | Grouilleur, palier 1, Grouilleur ancestral (élite), palier 2, Grouilleur de braise, palier 3 | Des dizaines de pattes, et deux pinces chauffées à blanc. |
| **Piqué** | 4 PA, portée 2–5, 1/tour | 6–9 Tempête | Corbac chef espion (élite), palier 4, Corbac espion, palier 3 | Il tombe du ciel comme un mauvais présage, et c'en est un. |
| **Piétinement** | 4 PA, portée soi, cercle de rayon 1, 1/tour, relance 1 t. | 6–9 Acier aux ennemis | Le Doyen Lentissime (mini-boss), palier 2 | Il change de pied. Toute la montagne le sent. |
| **Piétinement** | 5 PA, portée soi, cercle de rayon 1 (sans le lanceur), sans ligne de vue, 1/tour | 10–13 Acier | Olifant-tour (élite), palier 5 | Il danse. Personne n'a envie d'être son cavalier. |
| **Pluie de braises** | 3 PA, portée 1–5, cercle de rayon 2, sans ligne de vue, 1/tour, relance 3 t. | glyphe (2 t.) : [3–5 Flamme aux ennemis] | Le Balourd des Abîmes (mini-boss), palier 2, phase 2 (40 % PV) | Le plafond de la galerie s'embrase. Personne ne va aimer la suite. |
| **Pluie de cailloux** | 5 PA, portée 2–6, cercle de rayon 1, 1/tour | 6–10 Tempête | Frondeur vétéran (élite), palier 2 | Vingt ans de service, et toujours pas de prime. Il se venge sur tout le monde. |
| **Pluie de cendres** | 3 PA, portée 1–6, cercle de rayon 1, sans ligne de vue, 1/tour, relance 2 t. | glyphe (2 t.) : [4–6 Flamme aux ennemis] | Arbre calciné, palier 3 | Il secoue ses branches mortes ; il en tombe des braises. |
| **Pluie de phalanges** | 4 PA, portée 1–6, cercle de rayon 1, sans ligne de vue, 1/tour | 5–8 Impie aux ennemis | Grande Pleureuse (élite), palier 1, Le Colonel Ossature (mini-boss), palier 2, phase 1 (70 % PV) | Il lance ses propres doigts. Il en a encore beaucoup. |
| **Pluie de pièces** | 4 PA, portée 2–6, cercle de rayon 1, sans ligne de vue, 1/tour | 5–8 Tempête aux ennemis ; −1 PA (1 t.) aux ennemis | Grand Trésorier Orbaril (mini-boss), palier 2, phase 1 (70 % PV) | Il jette l'argent par les fenêtres. Sur vous. |
| **Plumage scintillant** | 2 PA, portée soi, 1/tour, relance 2 t. | +2 PA (1 t.) | Ampa cristal, palier 3, Grand ampa cristal (élite), palier 3 | La lumière le traverse. Lui en ressort plus vif. |
| **Plumes ardentes** | 3 PA, portée 2–4, 2/tour | 4–6 Flamme | Ampa brun, palier 2, Ampa ocre, palier 2, Ampa roux, palier 2, Grand ampa brun (élite), palier 2, Grand ampa ocre (élite), palier 2, Grand ampa roux (élite), palier 2 | Il s'ébroue. Les plumes qui tombent sont en feu. Lui, non. |
| **Poing de roche** | 4 PA, portée 1, 1/tour | 6–9 Acier ; poussée de 1 case(s) | Golem de filon d'or (élite), palier 2, Golem de minerai, palier 2 | Un poing en minerai brut. Non raffiné, non poli, non négociable. |
| **Racines** | 3 PA, portée 1–6, 1/tour | 4–6 Givre ; −2 PM au prochain tour | Arbre calciné, palier 3, Arbre millénaire (élite), palier 2, Arbre vivant, palier 1 | Les racines gelées sortent de terre et vous retiennent. Elles ont pris froid, vous aussi. |
| **Rafale** | 4 PA, portée 2–6, 1/tour | 4–6 Tempête ; poussée de 2 case(s) | Esprit des bourrasques, palier 2, Grand Esprit des cimes (élite), palier 2 | Un vent qui a pris de mauvaises habitudes. Il pousse. |
| **Ragot** | 3 PA, portée soi, cercle de rayon 3, 1/tour, relance 2 t. | −10 % dégâts infligés (2 t.) aux ennemis | La Rumeur (mini-boss), palier 2, phase 1 (70 % PV), Pied-de-Mouton ancestral (élite), palier 2 | Un ragot sur vous circule déjà. Vous frappez moins fort, par gêne. |
| **Rappel à l'ordre** | 3 PA, portée 2–4, en ligne, 1/tour, relance 1 t. | attire de 2 case(s) ; 4–6 Sacré | Sergent de la milice (élite), palier 2 | « Vous, là ! Approchez ! Au nom de la Loi ! » On approche, c'est plus fort que soi. |
| **Rapport détaillé** | 3 PA, portée 1–6, 1/tour | −15 Résistance Tempête (2 t.) ; −1 Portée (1 t.) | Corbac chef espion (élite), palier 4 | Il a tout noté. Vos faiblesses aussi. |
| **Razzia** | 4 PA, portée soi, cercle de rayon 1 (sans le lanceur), sans ligne de vue, 1/tour | 6–9 Flamme | Pillard émérite (élite), palier 2 | Il tourne sur lui-même, torche au poing, en hurlant le nom de son raid. Tout ce qui l'entoure prend feu. |
| **Regard de pierre** | 3 PA, portée 1–3, 1/tour, relance 2 t. | 3–5 Givre ; −2 PM (1 t.) ; −1 PA (1 t.) | Gargouille de la Grande Porte (élite), palier 4 | Un regard figé. Vos jambes suivent l'exemple. |
| **Retenue sur salaire** | 3 PA, portée 2–5, 1/tour | 4–6 Flamme ; −3 Dommages (2 t.) | Contremaître en chef (élite), palier 3, Contremaître zélé, palier 2 | Vos dégâts sont retenus à la source. La source est brûlante. |
| **Ricochet** | 3 PA, portée 2–3, 1/tour | 2–4 Impie | Fémur du Général (élite), palier 1, Os errant, palier 1 | Il rebondit sur les murs, sur les cailloux, sur vous. |
| **Rompez les rangs !** | 2 PA, portée 1–4, 1/tour, relance 1 t. | téléportation sur la case | Le Colonel Ossature (mini-boss), palier 2, phase 1 (70 % PV) | Il s'effondre en tas d'os… et se remonte plus loin. |
| **Ronces millénaires** | 4 PA, portée 1–6, cercle de rayon 1, 1/tour | 8–12 Acier ; −1 PM au prochain tour | Arbre millénaire (élite), palier 2 | Le sol se hérisse d'épines plus vieilles que les royaumes. |
| **Ruade** | 3 PA, portée 1, 2/tour | 3–5 Flamme | Goret de braise, palier 1, Goret à trois défenses (élite), palier 1 | Un cochon de guerre ne recule jamais. Il rue. |
| **Sabre de parade** | 4 PA, portée 1, 2/tour | 7–10 Acier | Le Colonel Ossature (mini-boss), palier 2 | Il ne sert qu'aux défilés. Il défile sur vous. |
| **Saut** | 2 PA, portée 1–2, 1/tour, relance 1 t. | téléportation sur la case | Grande Étincelle (élite), palier 1, Étincelle folle, palier 1 | Une étincelle ne marche pas. Elle saute. |
| **Souche piégée** | 3 PA, portée 1–4, sans ligne de vue, 1/tour, relance 2 t. | piège invisible cercle de rayon 1 : [7–10 Acier aux ennemis ; −2 PM (1 t.) aux ennemis] | Abatteur en chef (élite), palier 2 | Une souche, des pointes, et un abatteur qui sourit. |
| **Souffle cendré** | 5 PA, portée 1–4, cercle de rayon 1, 1/tour | 15–22 Flamme | Le Souverain Cendré (mini-boss), palier 5 | Une vague de cendre brûlante autour de la cible. |
| **Souffle de forge** | 4 PA, portée 1–4, cercle de rayon 1, 1/tour | 8–11 Flamme | Grondin, Bélier de la Brèche (mini-boss), palier 4, phase 3 (20 % PV) | La tête de loup crache le feu de la forge où on l'a coulée. |
| **Souffle des cimes** | 4 PA, portée 1–6, en ligne, 1/tour, relance 1 t. | 5–8 Tempête aux ennemis ; poussée de 3 case(s) aux ennemis | Le Doyen Lentissime (mini-boss), palier 2, phase 1 (70 % PV) | Il reprend son souffle. Puis il vous le rend, d'un coup. |
| **Spores** | 3 PA, portée 1–5, 1/tour | 2–4 Givre ; poison 1–2 Givre par tour (2 t.) | Morille grincheuse, palier 1, Vieille Morille rancunière (élite), palier 1 | Un nuage de mauvaise humeur, très contagieux. |
| **Suçon** | 3 PA, portée 1, 2/tour | 3–5 Givre | Limace gourmande, palier 1, Limace reine (élite), palier 1 | Elle aspire. Vous perdez un peu de dignité. |
| **Suçon** | 3 PA, portée 1, 2/tour | 4–6 Impie | Vampipistrelle, palier 1, Vampipistrelle comtesse (élite), palier 2 | Une petite morsure, très affectueuse, très impie. |
| **Toile collante** | 3 PA, portée 2–5, 1/tour | 2–4 Tempête ; −2 PM (1 t.) | Grande Tisseuse (élite), palier 3, La Mère-Toile (mini-boss), palier 2, Tisseuse de brume, palier 2 | Une toile de brume que le vent rabat sur vous. |
| **Toile géante** | 4 PA, portée 2–5, cercle de rayon 2, sans ligne de vue, 1/tour, relance 3 t. | glyphe (2 t.) : [2–4 Givre aux ennemis ; −2 PM (1 t.) aux ennemis] | La Mère-Toile (mini-boss), palier 2, phase 1 (65 % PV) | Toute la clairière devient un piège. |
| **Toison électrique** | 2 PA, portée soi, 1/tour, relance 2 t. | +3 epines_tempete_fixes (2 t.) | Bélier des cimes, palier 1, Grand Bélier Corne-de-Brume (élite), palier 2 | La laine frotte, ça crépite. Ne caressez pas. |
| **Tourbillon** | 3 PA, portée soi, cercle de rayon 1, 1/tour, relance 1 t. | 4–6 Tempête aux ennemis | Esprit des bourrasques, palier 2, Grand Esprit des cimes (élite), palier 2 | Il tourne sur lui-même. Tout ce qui est autour aussi. |
| **Tourbillon syndical** | 4 PA, portée soi, cercle de rayon 1 (sans le lanceur), sans ligne de vue, 1/tour | 7–10 Acier | Krasbouk, Chef de Raid (syndiqué) (mini-boss), palier 2, phase 2 (30 % PV) | Il fait le tour de la question. Et de tous ceux qui l'entourent. |
| **Tout doit disparaître !** | 3 PA, portée 1, 2/tour | 6–9 Acier ; −1 PM au prochain tour | Grand Trésorier Orbaril (mini-boss), palier 2, phase 2 (30 % PV) | Liquidation totale. Vous compris. |
| **Tout le monde le sait !** | 4 PA, portée 1–2, cercle de rayon 1, 1/tour, relance 1 t. | 7–10 Acier aux ennemis ; enracine (1 t.) aux ennemis | La Rumeur (mini-boss), palier 2, phase 2 (30 % PV) | Le ragot vous serre de près, puis de plus près encore. |
| **Trait de lumière** | 4 PA, portée 2–7, 1/tour | 25 Sacré | Ange, palier 2 | Un rayon sacré, tiré de loin par prudence. |
| **Ultrason** | 3 PA, portée 1–4, 1/tour | 3–5 Tempête ; −1 Portée (1 t.) | Vampipistrelle, palier 1, Vampipistrelle comtesse (élite), palier 2 | Un cri si aigu qu'on ne vise plus droit. |
| **Venin ancestral** | 4 PA, portée 1, 1/tour | 7–10 Givre ; poison 3–4 Givre par tour (3 t.) | La Mère-Toile (mini-boss), palier 2 | Une seule morsure, et l'hiver s'installe dans vos veines. |
| **Vol à l'arraché** | 2 PA, portée 1, 1/tour | 2–4 Flamme ; −2 Dommages (2 t.) | Gobelin pillard, palier 2, Pillard émérite (élite), palier 2 | Il vous prend quelque chose et met le feu à ce qu'il laisse. Vous frappez moins fort, par dépit. |
| **Vote à main levée** | 3 PA, portée 1, 2/tour | 6–9 Flamme ; −1 PM au prochain tour | Gorgrak la Grande Gueule (mini-boss), palier 2, phase 2 (30 % PV) | La main est levée. Puis elle redescend, sur vous. |
| **Éboulis** | 4 PA, portée 2–5, cercle de rayon 1, 1/tour | 4–6 Acier aux ennemis | Golem de filon d'or (élite), palier 2, Golem de minerai, palier 2 | Il secoue les épaules. Il en tombe des cailloux. |
| **Éclat sylvestre** | 3 PA, portée 2–5, 2/tour | 5–8 Tempête | Cerf enchanté, palier 1, Grand cerf de la Lisière (élite), palier 2 | Une lueur verte jaillit des bois du cerf. |
| **Éclats de porte** | 3 PA, portée 2–5, cercle de rayon 1, 1/tour | 4–6 Acier | Grondin, Bélier de la Brèche (mini-boss), palier 4 | Il crache les morceaux des portes qu'il a déjà enfoncées. |
| **Élan** | 2 PA, portée soi, sans ligne de vue, 1/tour, relance 2 t. | +2 PM (1 t.) | Grondin, Bélier de la Brèche (mini-boss), palier 4 | Les roues grincent, les chaînes claquent : il recule pour mieux frapper. |
| **Épaulée** | 3 PA, portée 1, 1/tour | 3–5 Acier ; poussée de 2 case(s) | Défonceur de portes (élite), palier 3, Gobelin briseur, palier 2 | Un coup d'épaule de professionnel : on recule, on réfléchit. |
| **Éternuement** | 3 PA, portée 1–3, 1/tour | 6–9 Tempête ; −1 PM au prochain tour | Épouvantail en arrêt maladie, palier 2 | Un éternuement de paille humide : on en reste collé sur place. |
| **Étreinte du permafrost** | 4 PA, portée 1, 1/tour | 8–11 Givre ; −2 PM au prochain tour | Le Colonel Ossature (mini-boss), palier 2, phase 2 (30 % PV) | Le froid de trois siècles de garde. |
| **Étreinte racinaire** | 4 PA, portée 1, 1/tour | 5–8 Acier ; enracine (1 t.) | Grand Réseau errant (élite), palier 2, La Rumeur (mini-boss), palier 2, phase 2 (30 % PV), Mycélium errant, palier 2 | Il vous prend dans ses racines. Il ne compte pas vous lâcher. |
| **…et donc… DÉGAGE !** | 4 PA, portée 1, 1/tour | 9–12 Acier ; poussée de 2 case(s) | Le Doyen Lentissime (mini-boss), palier 2, phase 2 (30 % PV) | Il a enfin fini sa phrase. Il ne la répétera pas. |

## Sorts sans lanceur

Sorts reliés à aucune Voie, race ou monstre (par exemple les anciens sorts de l'Arcaniste,
gardés comme trace de sa première version).

| Sort | Caractéristiques | Effets | Description |
|---|---|---|---|
| **Apprivoiser** | 3 PA, portée 1 | apprivoiser aux ennemis | Licol en main, on s'approche du dernier ennemi, à bout de souffle (moins d'un quart de ses PV), en parlant doucement. Réussi, il vous suit hors du combat, sans rien laisser derrière lui ; le licol est perdu. Raté, il vous en veut. |
| **Jugement dernier** | 3 PA, portée soi, cercle de rayon 1 (sans le lanceur), 1/tour | 25 Sacré aux ennemis | Seul, l'Archange frappe tout ce qui l'entoure. |
| **Crachat de soufre** | 2 PA, portée 2–4, cercle de rayon 1, 1/tour | 4–5 Impie aux ennemis | Un crachat qui éclabousse les voisins. |
| **Coup de fourche** | 2 PA, portée 1–4, 2/tour | 5–7 Impie aux ennemis | Un petit coup de fourche, pas bien méchant mais très insistant. |
| **Grognement** | 1 PA, portée 2–4, 1/tour | attire de 2 case(s) aux ennemis | Un grognement qui fait venir l'ennemi à lui. |
| **Morsure** | 3 PA, portée 1, 1/tour | 7–9 Impie aux ennemis | Il mord, et ne lâche pas avant la pause. |
| **Pause café** | 3 PA, portée 0–3, cercle de rayon 1, 1/tour | soin 4–6 (Impie) aux alliés | Tout le monde autour souffle un peu. |
| **Prime de motivation** | 2 PA, portée 0–4, 1/tour | +5 Dommages (2 t.) aux alliés | +5 Dommages pendant 2 tours. Non reconductible. |
| **Soin des RH** | 2 PA, portée 1–4, 1/tour | soin 6–8 (Impie) aux alliés | Un soin réglementaire, formulaire rempli en trois exemplaires. |
