"""Intérieurs des maisons et herbe des zones en pixel art (zip PixelLab de l'auteur dans assets/, 29/11/2026).
Depuis la racine du dépôt : python3 docs/design/interieurs/produire.py
- herbe : tuiles proches de la teinte de leur planche → game/art/sol/herbe_<palette>.png (bande de cases de 64 × HAUT,
  losange centré), les plus foncées de Crasse-Roc → boue_crasse_roc.png (réserve pour des zones boueuses) ;
- chemins : sol craquelé des Forges recoloré à la « terre » de chaque palette → game/art/sol/chemin_<palette>.png ;
- maisons : une pièce par race → game/art/interieurs/<maison>/ (pièce sans meubles + meubles détourés),
  fragment art/manifestes/interieurs.json (position de l'image, meubles par case) et plan de la carte refait à la
  forme de la pièce (coffre, lit, enclume, porte, départ). À relancer après forge/produire.py ou
  sous_zones/produire_sous_zone.py, qui recopient l'ancien plan des maisons."""
import io, json, os, re, runpy, zipfile
from PIL import Image, ImageChops, ImageFilter, ImageStat

ICI = os.path.dirname(os.path.abspath(__file__))
RACINE = os.path.join(ICI, "..", "..", "..")
JEU, ASSETS = os.path.join(RACINE, "game"), os.path.join(RACINE, "assets")
SEUIL = 20  # écart de teinte (somme R + V + B) au-delà duquel une tuile d'herbe tranche sur sa planche
BORDS_ADOUCIS = {"sylvebrume"}  # planches au liseré sombre trop marqué (demande de l'auteur du 29/11/2026)
CONTRASTE = 0.45  # part du relief des tuiles de sol craquelé gardée dans les chemins
HAUT = 40  # hauteur d'une tuile d'herbe dans la bande (losange de 32 px et son épaisseur)
HERBES = {"8db5": "brumerive", "93a8": "hautepierre", "7c84": "cendree", "6e7": "crasse_roc", "7fb8": "sylvebrume",
          "5a": "forges", "e8ee": "celeste"}  # début de la couleur dans le nom du fichier → palette
# Maison → (pack, meuble coffre, meuble lit) : le coffre et le lit du jeu prennent ces meubles.
MAISONS = {"maison_joueur": ("hero-s-cottage", "treasure-chest", "bed-with-red"),
           "maison_crasse_roc": ("goblin-scrap-shack", "treasure-chest", "burlap-sack"),
           "maison_sylvebrume": ("birch-reading-room", "treasure-chest", "canopy-bed"),
           "maison_barbe_fendue": ("dwarven-counting-house", "treasure-chest", "03-bed"),
           "maison_bois_farceur": ("mushroom-stump-home", "brown-cap-chest", "quilted-bed"),
           "maison_braillards": ("orc-war-hut", "treasure-chest", "bearskin"),
           "maison_hauts_perches": ("giant-s-highland-hall", "treasure-chest", "bed-with-bedding"),
           "maison_ossuaire": ("skeleton-barracks", "purple-topped", "with-bedding"),
           "maison_sources": ("elemental-sanctum", "ice-chest", "snow-covered")}


def ecrire_json(chemin, donnees):
    with open(chemin, "w", encoding="utf-8") as f:
        json.dump(donnees, f, ensure_ascii=False, indent=2)
        f.write("\n")


def adoucir(tuile, largeur=3):
    """Bord du losange repeint avec l'herbe un peu plus au centre : plus de liseré sombre entre les cases."""
    tuile, cx, cy = tuile.copy(), tuile.width / 2, tuile.height / 2
    interieur = tuile.split()[3].point(lambda v: 255 * (v > 0)).filter(ImageFilter.MinFilter(2 * largeur + 1))
    for y in range(tuile.height):
        for x in range(tuile.width):
            if tuile.getpixel((x, y))[3] and not interieur.getpixel((x, y)):
                dx, dy = cx - x, (cy - y) * 2  # vers le centre, à l'échelle du losange 2:1
                n = max(abs(dx), abs(dy), 1)
                for pas in range(largeur + 1, 4 * largeur):
                    sx, sy = int(x + dx / n * pas), int(y + dy / n * pas / 2)
                    if 0 <= sx < tuile.width and 0 <= sy < tuile.height and interieur.getpixel((sx, sy)):
                        tuile.putpixel((x, y), tuile.getpixel((sx, sy))[:3] + (tuile.getpixel((x, y))[3],))
                        break
    return tuile


# --- Herbe ----------------------------------------------------------------------------------------------
with zipfile.ZipFile(os.path.join(ASSETS, "tilesets.zip")) as z:
    for nom in z.namelist():
        cle = next((k for k in HERBES if re.search(r"_%s[0-9a-f]*(_|\.png)" % k, nom)), None)
        if cle is None:
            continue
        planche = Image.open(io.BytesIO(z.read(nom))).convert("RGBA")
        tuiles = [planche.crop((65 * (i % 4), 65 * (i // 4), 65 * (i % 4) + 64, 65 * (i // 4) + 65)) for i in range(16)]  # 4 × 4 cases
        teintes = [ImageStat.Stat(t.convert("RGB"), mask=t.split()[3]).mean for t in tuiles]
        mediane = [sorted(c)[8] for c in zip(*teintes)]
        ecart = [sum(abs(a - b) for a, b in zip(t, mediane)) for t in teintes]
        # Seulement les tuiles proches de la teinte de la planche (pas de damier) ; les plus foncées de Crasse-Roc
        # mises de côté pour des zones boueuses (art/sol/boue_crasse_roc.png, pas encore dessinées sur les cartes).
        lots = {f"herbe_{HERBES[cle]}": [t for t, e in zip(tuiles, ecart) if e <= SEUIL]}
        if HERBES[cle] == "crasse_roc":
            lots["boue_crasse_roc"] = [t for t, e, m in zip(tuiles, ecart, teintes) if e > SEUIL and sum(m) < sum(mediane)]
        for fichier, garde in lots.items():
            bande = Image.new("RGBA", (64 * len(garde), HAUT))
            for i, tuile in enumerate(garde):
                tuile = tuile.crop(tuile.getbbox())
                tuile = adoucir(tuile) if HERBES[cle] in BORDS_ADOUCIS else tuile
                bande.alpha_composite(tuile, (64 * i, (HAUT - tuile.height) // 2))
            bande.save(os.path.join(JEU, "art", "sol", f"{fichier}.png"))
            print(fichier, len(garde), "tuiles")


# --- Chemins (case « : ») : le sol craquelé des Forges recoloré en terre battue, à la couleur « terre » de chaque palette ---
art = json.load(open(os.path.join(JEU, "art", "art.json"), encoding="utf-8"))
palettes = {"brumerive": {}} | art["palettes"]
for fragment_json in sorted(f for f in os.listdir(os.path.join(JEU, "art", "manifestes")) if f.endswith(".json")):
    palettes |= json.load(open(os.path.join(JEU, "art", "manifestes", fragment_json), encoding="utf-8")).get("palettes", {})
craquele = Image.open(os.path.join(JEU, "art", "sol", "herbe_forges.png")).convert("RGBA")
for i in range(craquele.width // 64):  # bord des tuiles adouci : pas de pavés
    case = craquele.crop((64 * i, 0, 64 * i + 64, HAUT))
    craquele.paste(adoucir(case, 4), (64 * i, 0))
gris = craquele.convert("L")
moyenne = ImageStat.Stat(gris, mask=craquele.split()[3]).mean[0]
for nom_palette, palette in palettes.items():
    terre = bytes.fromhex(palette.get("couleurs", {}).get("terre", art["couleurs"]["terre"]))
    chemin = Image.new("RGBA", craquele.size)
    for x in range(craquele.width):
        for y in range(craquele.height):
            alpha = craquele.getpixel((x, y))[3]
            if alpha:  # relief du sol gardé à moitié (CONTRASTE), teinte de la terre de la zone
                k = 1 + CONTRASTE * (gris.getpixel((x, y)) / moyenne - 1)
                chemin.putpixel((x, y), tuple(min(255, int(c * k)) for c in terre) + (alpha,))
    chemin.save(os.path.join(JEU, "art", "sol", f"chemin_{nom_palette}.png"))


# --- Maisons --------------------------------------------------------------------------------------------
def piece(z, pack, n, m, tuiles):
    """Pièce de n × m cases construite avec le kit (murs hauts au fond, bas devant), comme l'image du pack."""
    sol = lambda x, y: 0 <= x < n and 0 <= y < m
    img = Image.new("RGBA", (32 * (n + m) + 64, 16 * (n + m) + 160))
    for q, r in sorted(((q, r) for q in range(n + 1) for r in range(m + 1)), key=lambda c: (c[0] + c[1], c[0] - c[1])):
        b = 8 * sol(q - 1, r - 1) + 4 * sol(q, r - 1) + 2 * sol(q - 1, r) + sol(q, r)
        if b:
            img.alpha_composite(tuiles.crop((b % 4 * 64, b // 4 * 128, b % 4 * 64 + 64, b // 4 * 128 + 128)),
                                ((q - r) * 32 + 32 * m, (q + r) * 16))
    boite = img.getbbox()
    # Case (x, y) du kit : le bas de la tuile (x, y), en pixels de l'image recadrée.
    return img.crop(boite), lambda x, y: ((x - y) * 32 + 32 * m + 32 - boite[0], (x + y) * 16 + 128 - boite[1])


fragment = {"interieurs": {}}
for maison, (pack, coffre, lit) in MAISONS.items():
    with zipfile.ZipFile(os.path.join(ASSETS, f"{pack}-room-pack.zip")) as z:
        lire = lambda nom: Image.open(io.BytesIO(z.read(nom))).convert("RGBA")
        tuiles, image = lire(f"kit/{pack}-tiles.png"), lire(f"{pack}-no-furniture.png")
        cadre = image.getbbox()
        somme = (cadre[2] - cadre[0] - 64) // 32  # n + m
        masque = lambda a: a.split()[3].point(lambda v: 255 * (v > 0))  # taille de la pièce : même silhouette
        ecart = lambda a, b: sum(ImageChops.difference(a, b).convert("L").get_flattened_data())
        n, (kit, case_px) = min(((n, piece(z, pack, n, somme - n, tuiles)) for n in range(2, somme - 1)),
                               key=lambda c: ecart(masque(c[1][0]), masque(image.crop(cadre))))
        m = somme - n
        px = lambda x, y: (case_px(x, y)[0] + cadre[0], case_px(x, y)[1] + cadre[1])  # centre de la case
        porte = (2, m - 1, 0, 1)  # l'ouverture du muret de devant, à gauche, la même dans toutes les pièces (vue sur l'image)
        depart = (porte[0] - porte[2], porte[1] - porte[3])
        # Meubles : la case sous leur pied ; le coffre et le lit du jeu, les autres bloquent seulement.
        meubles, cases = json.loads(z.read("furniture.json"))["pieces"], {}
        dossier = os.path.join(JEU, "art", "interieurs", maison)
        os.makedirs(dossier, exist_ok=True)
        image.save(os.path.join(dossier, "piece.png"))
        x0, y0 = px(0, 0)
        for meuble in meubles:
            dessin = lire(meuble["file"])
            fx, fy = meuble["x"] + dessin.width / 2 - x0, meuble["foot"] - 8 - y0
            case = (round((fx / 32 + fy / 16) / 2), round((fy / 16 - fx / 32) / 2))
            case = (min(max(case[0], 0), n - 1), min(max(case[1], 0), m - 1))
            role = "coffre" if coffre in meuble["file"] else "lit" if lit in meuble["file"] else "meuble"
            if case in [porte[:2], depart] or role != "meuble" and case in cases:  # case prise : la libre la plus proche
                case = min(((x, y) for x in range(n) for y in range(m) if (x, y) not in cases and (x, y) not in [porte[:2], depart]),
                           key=lambda c: abs(c[0] - case[0]) + abs(c[1] - case[1]))
            fichier = os.path.basename(meuble["file"])
            dessin.save(os.path.join(dossier, fichier))
            liste = cases.setdefault(case, {"role": "meuble", "dessins": []})
            liste["role"] = role if role != "meuble" else liste["role"]
            liste["dessins"].append({"image": f"interieurs/{maison}/{fichier}", "coin": [meuble["x"] - x0, meuble["y"] - y0]})
        assert {"coffre", "lit"} <= {c["role"] for c in cases.values()}, maison
        # Enclume : case libre du fond la plus au milieu.
        libres = [(x, 0) for x in range(n)] + [(0, y) for y in range(m)]
        enclume = min((c for c in libres if c not in cases and c != depart), key=lambda c: abs(c[0] - n / 2) + abs(c[1] - m / 2))
    # Plan : cases du kit décalées pour que la pièce et son mur tiennent dans le rectangle de la carte.
    k = m + 3 + (m + 1) % 2  # écart dx − dy impair, assez grand pour éviter la demi-case du bord gauche
    dx, dy = (3 + k) // 2, (3 - k) // 2  # le mur du haut sur la 1re ligne du plan
    car = {(x + dx, y + dy): "M" for x in range(-1, n + 1) for y in range(-1, m + 1)}
    car |= {(x + dx, y + dy): "." for x in range(n) for y in range(m)}
    car |= {(x + dx, y + dy): {"coffre": "$", "lit": "=", "meuble": "M"}[c["role"]] for (x, y), c in cases.items()}
    car |= {(porte[0] + dx, porte[1] + dy): "+", (depart[0] + dx, depart[1] + dy): "@", (enclume[0] + dx, enclume[1] + dy): "&"}
    vus, file = set(), [(depart[0] + dx, depart[1] + dy)]  # coffre, lit et enclume au bord d'une case atteignable
    while file:
        c = file.pop()
        if c not in vus and car.get(c) in ".@+":
            vus.add(c); file += [(c[0] + 1, c[1]), (c[0] - 1, c[1]), (c[0], c[1] + 1), (c[0], c[1] - 1)]
    car |= {c: "M" for c, v in car.items() if v == "." and c not in vus}  # sol coincé derrière les meubles
    for c, v in car.items():
        assert v not in "$=&" or {(c[0] + 1, c[1]), (c[0] - 1, c[1]), (c[0], c[1] + 1), (c[0], c[1] - 1)} & vus, (maison, v)
    lignes = max(x + y for x, y in car)
    colonnes = (max(x - y for x, y in car) + 2) // 2
    plan = []
    for ligne in range(lignes):
        r = ligne + 1
        texte = ""
        for j in range(colonnes):
            hc = 2 * j + r % 2
            texte += " " if r % 2 == 0 and j == 0 else car.get(((r + hc) // 2, (r - hc) // 2), "M")
        plan.append(texte)
    chemin = os.path.join(JEU, "data", "cartes", f"{maison}.json")
    with open(chemin, encoding="utf-8") as f:
        carte = json.load(f)
    carte["plan"] = plan
    ecrire_json(chemin, carte)
    # Positions à l'écran, par rapport au centre de la case (0, 0) de la carte (IsoGrid.cell_to_screen).
    ecran = lambda x, y: ((x + dx - y - dy) * 32, (x + dx + y + dy) * 16)
    ox, oy = ecran(0, 0)
    fragment["interieurs"][maison] = {
        "image": f"interieurs/{maison}/piece.png", "coin": [ox - x0, oy - y0],
        "meubles": {f"{x + dx},{y + dy}": [{"image": d["image"], "coin": [ox + d["coin"][0], oy + d["coin"][1]]} for d in c["dessins"]]
                    for (x, y), c in cases.items()}}
    print(maison, f"{n}×{m}", "porte", porte[:2], {c: v["role"] for c, v in cases.items()})
ecrire_json(os.path.join(JEU, "art", "manifestes", "interieurs.json"), fragment)
runpy.run_path(os.path.join(ICI, "..", "retouches", "appliquer.py"))
if os.environ.get("RV_APERCU"):  # planche de contrôle : cases de la pièce, porte en jaune, meubles en rouge
    planche = Image.new("RGBA", (500 * 3, 360 * 3), "white")
    for i, (maison, d) in enumerate(fragment["interieurs"].items()):
        from PIL import ImageDraw
        img = Image.open(os.path.join(JEU, "art", d["image"])).convert("RGBA")
        dessin = ImageDraw.Draw(img)
        carte = json.load(open(os.path.join(JEU, "data", "cartes", f"{maison}.json"), encoding="utf-8"))
        for ligne, texte in enumerate(carte["plan"]):
            for j, c in enumerate(texte):
                r = ligne + 1; hc = 2 * j + r % 2; x, y = (r + hc) // 2, (r - hc) // 2
                cx, cy = (x - y) * 32 - d["coin"][0], (x + y) * 16 - d["coin"][1]
                if c != "M" or f"{x},{y}" in d["meubles"]:
                    couleur = {"+": "yellow", "@": "cyan", "$": "orange", "=": "magenta", "&": "blue"}.get(c, "red" if c == "M" else "white")
                    dessin.polygon([(cx, cy - 16), (cx + 32, cy), (cx, cy + 16), (cx - 32, cy)], outline=couleur)
        planche.alpha_composite(img, (i % 3 * 500, i // 3 * 360))
    planche.save(os.environ["RV_APERCU"])
