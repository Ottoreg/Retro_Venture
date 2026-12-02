"""Zones de chasse instanciées (GDD § 6.3, demande de l'auteur du 02/12/2026) : une par famille de monstres (monstre de base
et son élite), 4 terrains de 3 groupes (2 à 5 monstres de la famille) puis le repaire de l'élite (l'élite et 3 monstres de
la famille). Instance comme un donjon (`donjon` : le 1er terrain, où l'on se réveille), ouverte chez le chasseur de la
zone de la famille contre `World.HUNT_PRICE` brumes par participant.

    python3 docs/design/chasses/produire.py      (depuis la racine du dépôt)
"""
import glob, json, os, random, runpy, sys
from collections import Counter

RACINE = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
sys.path.insert(0, os.path.join(RACINE, "docs", "design", "chantier3_brouillon", "src"))
from cartes import JEU, Plan, verifier, cellule  # noqa: E402
from placement import proposer  # noqa: E402

CARTES = os.path.join(JEU, "data", "cartes")
RETOUCHES = os.path.join(RACINE, "docs", "design", "retouches", "cartes.json")
lire = lambda chemin: json.load(open(chemin, encoding="utf-8"))
def ecrire(carte):
    with open(os.path.join(CARTES, carte["id"] + ".json"), "w", encoding="utf-8") as f:
        f.write(json.dumps(carte, ensure_ascii=False, indent=2) + "\n")

# Chasseur de chaque zone : carte (le village), palette des terrains, PNJ.
ZONES = {
    "brumerive": ("brumerive_0_0", "", "Gaston Traquelard, chasseur héroïque", "humain",
                  ["Je chasse tout ce qui bouge. Et ce qui ne bouge pas, je le chasse aussi, par précaution.",
                   "Cinq cents brumes par tête : j'ouvre une réserve rien que pour vous. Personne n'y revient tant que vous n'avez pas fini."]),
    "crasse_roc": ("crasse_roc_0_0", "crasse_roc", "Grabouk, chasseur syndiqué", "gobelin",
                   ["Chasse réglementée : pause toutes les deux bêtes, prime de risque, et c'est vous qui payez la prime.",
                    "Cinq cents brumes par camarade. Le syndicat garantit que les bêtes ne réapparaissent pas pendant votre service."]),
    "sylvebrume": ("sylvebrume_0_0", "sylvebrume", "Faelith, chasseresse distinguée", "elfe",
                   ["Les bêtes de la forêt méritent une chasseresse de qualité. Vous, vous ferez l'affaire.",
                    "Cinq cents brumes par personne. Ce n'est pas cher pour l'honneur d'être traqueur chez les elfes. Presque."]),
    "hautepierre": ("hautepierre_2_2", "hautepierre", "Sire Bertrand, grand veneur", "humain",
                    ["Grand veneur de Hautepierre, par décret, par héritage et par manque de candidats.",
                     "Cinq cents brumes par chasseur et la réserve est à vous jusqu'à la dernière bête."]),
    "grandesplaines": ("grandesplaines_-1_0", "", "Pampa, rabatteuse des plaines", "humain",
                       ["Les ampas courent vite, mais dans une réserve fermée ils finissent par tourner en rond.",
                        "Cinq cents brumes par cavalier, monture non comprise."]),
}
COULEURS = {"humain": {"tunique": "5a6a3a", "manches": "7a5a3a", "pantalon": "4a3a2a", "cheveux": "6a4a2a", "ceinture": "3a2a1a"},
            "gobelin": {"peau": "7c9a48", "tunique": "6a5a3a", "manches": "4a3a28", "pantalon": "3e3226", "cheveux": "2a2018"},
            "elfe": {"tunique": "3f6a4a", "manches": "8aa06a", "pantalon": "4a5a3a", "cheveux": "e8d8a0", "peau": "f3dcc4"}}

monstres = {m["id"]: m for m in map(lire, glob.glob(os.path.join(JEU, "data", "monstres", "*.json")))}
familles = {m["famille"]: id for id, m in monstres.items() if m.get("famille")}  # monstre de base → son élite
presence = {base: Counter() for base in familles}
for chemin in glob.glob(os.path.join(CARTES, "*.json")):
    carte = lire(chemin)
    zone = next((z for z in ZONES if carte["id"].startswith(z + "_")), None)
    for groupe in carte.get("groupes", []) if zone else []:
        for m in set(groupe.get("monstres", groupe.get("parmi", []))) & set(presence):
            presence[m][zone] += 1
for chemin in glob.glob(os.path.join(CARTES, "chasse_*.json")):
    os.remove(chemin)


def terrain(id, nom, palette, depart, sorties, groupes, pnj, graine):
    p = Plan(graine=graine)
    p.bord("A", **{cote: (0.42, 0.58) for cote in sorties})
    p.poser("@", *depart)
    if pnj:
        p.poser("a", depart[0] - 0.06, depart[1] + 0.12)
    for n, _ in enumerate(groupes, 1):
        p.poser(str(n), *[(0.4, 0.3), (0.62, 0.7), (0.78, 0.32)][n - 1] if len(groupes) > 1 else (0.62, 0.45))
    p.semer("A", 7)
    p.semer("R", 5)
    p.boucher("A")
    plan = p.texte()
    assert verifier(id, plan), id
    carte = {"id": id, "nom": nom, "donjon": id.rsplit("_", 1)[0] + "_1", **({"palette": palette} if palette else {}),
             "sorties": sorties, "plan": plan, "groupes": [{"monstres": g} for g in groupes], "placement": proposer(plan)}
    ecrire({**carte, **({"pnj": [pnj]} if pnj else {})})


chasses = {zone: [] for zone in ZONES}
for k, (base, elite) in enumerate(sorted(familles.items())):
    zone = presence[base].most_common(1)[0][0]
    village, palette = ZONES[zone][0], ZONES[zone][1]
    nom, prefixe, rng = monstres[base]["nom"], "chasse_" + base, random.Random(base)
    ids = [f"{prefixe}_{n}" for n in (1, 2, 3, 4)] + [prefixe + "_boss"]
    for n, id in enumerate(ids):
        sorties = {**({"gauche": ids[n - 1]} if n else {}), **({"droite": ids[n + 1]} if n < 4 else {})}
        if n < 4:
            pnj = {"marqueur": "a", "id": "rabatteur", "nom": "Rabatteur", "entree": {"carte": village},
                   "repliques": ["Vous rentrez déjà ? La réserve se referme derrière vous : il faudra repayer pour revenir."]} if n == 0 else None
            terrain(id, f"Chasse : {nom} — Terrain {n + 1}", palette, (0.12, 0.5) if n == 0 else (0.5, 0.5), sorties,
                    [[base] * t for t in rng.sample([2, 3, 4, 5], 3)], pnj, k * 10 + n)
        else:
            terrain(id, f"Chasse : {nom} — Repaire de {monstres[elite]['nom']}", palette, (0.2, 0.5), sorties, [[elite] + [base] * 3],
                    {"marqueur": "a", "id": "porteur_de_trophees", "nom": "Porteur de trophées", "entree": {"carte": village, "salle_videe": True},
                     "repliques": ["Je ramène les trophées au village dès que le chef de la meute est tombé. Pas avant : j'ai peur."]},
                    k * 10 + n)
    chasses[zone].append((monstres[base]["palier"], nom, {"carte": ids[0], "nom": f"{nom} (palier {monstres[base]['palier']})"}))

# Le chasseur de chaque zone, près du départ de son village (et dans la retouche de l'auteur si la carte en a une).
retouches = lire(RETOUCHES)
for zone, (village, _, nom, race, repliques) in ZONES.items():
    carte = lire(os.path.join(CARTES, village + ".json"))
    ancien = next((p["marqueur"] for p in carte.get("pnj", []) if p.get("chasses")), "?")  # Relance : l'ancien chasseur part.
    carte["pnj"] = [p for p in carte.get("pnj", []) if not p.get("chasses")]
    plans = [carte["plan"]] + ([retouches[village]["plan"]] if village in retouches else [])
    for plan in plans:
        plan[:] = [l.replace(ancien, ".") for l in plan]
    marqueur = next(c for c in "abcdefghijklmnopqrstuvwxyz" if c not in {p["marqueur"] for p in carte["pnj"]} and not any(c in l for l in carte["plan"]))
    calque = carte.get("placement", [])
    depart = next((i, j) for i, l in enumerate(carte["plan"]) for j, c in enumerate(l) if c in "@")
    libres = [(i, j) for i, l in enumerate(carte["plan"]) for j, c in enumerate(l) if c == "." and 3 < i < len(carte["plan"]) - 4 and 1 < j < len(l) - 2
              and all(p[i][j] == "." for p in plans) and (not calque or calque[i][j] in ". ")]
    i, j = min(libres, key=lambda c: abs(((c[0] - depart[0]) / 2) ** 2 + (c[1] - depart[1]) ** 2 - 9))  # À 3 cases environ.
    for plan in plans:
        plan[i] = plan[i][:j] + marqueur + plan[i][j + 1:]
    assert all(verifier(village, plan) for plan in plans), village
    carte["pnj"].append({"marqueur": marqueur, "id": "chasseur_" + zone, "nom": nom, "repliques": repliques,
                         "chasses": [c for _, _, c in sorted(chasses[zone], key=lambda c: c[:2])]})
    ecrire(carte)
with open(RETOUCHES, "w", encoding="utf-8") as f:
    json.dump(retouches, f, ensure_ascii=False, indent=1)

pnj = {"chasseur_" + zone: {"rig": "gobelin" if race == "gobelin" else "humain", "couleurs": COULEURS[race], "arme": "arc",
                            "accessoires": ["oreilles_elfe"] if race == "elfe" else []} for zone, (_, _, _, race, _) in ZONES.items()}
pnj["rabatteur"] = {"rig": "humain", "couleurs": {**COULEURS["humain"], "tunique": "8a6a3a"}, "accessoires": ["chapeau_paille"]}
pnj["porteur_de_trophees"] = {"rig": "humain", "couleurs": {**COULEURS["humain"], "tunique": "6a3a2a"}}
with open(os.path.join(JEU, "art", "manifestes", "chasses.json"), "w", encoding="utf-8") as f:
    f.write(json.dumps({"pnj": pnj}, ensure_ascii=False, indent=2) + "\n")
runpy.run_path(os.path.join(RACINE, "docs", "design", "retouches", "appliquer.py"))
print({zone: len(c) for zone, c in chasses.items()}, "zones de chasse")
