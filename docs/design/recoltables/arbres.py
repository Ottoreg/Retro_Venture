"""Arbres du bûcheron en pixel art (zip PixelLab de l'auteur du 30/11/2026, rangés dans assets/recoltables/arbres/<bois>/) :
chaque bois a son arbre et sa souche (image après la coupe, réduite à la largeur du tronc). Copie les images vers game/art/recolte/, pose l'ancre au pied du
tronc, remplace les SVG dans art.json (frêne, chêne) et manifestes/metiers.json (if, hêtre, malorme), et écrit
manifestes/arbres.json (souches et `epuisees` par image). Usage, depuis la racine du dépôt : python3 docs/design/recoltables/arbres.py"""
import json, os, re, shutil, statistics
from PIL import Image

SOURCE, ART = "assets/recoltables/arbres", "game/art"
os.makedirs(f"{ART}/recolte", exist_ok=True)


def ancre(chemin):
    """Pied de l'objet : milieu des pixels opaques des 4 dernières lignes, 4 px au-dessus du bas."""
    image = Image.open(chemin).convert("RGBA")
    bas = image.getbbox()[3]
    xs = [x for y in range(bas - 4, bas) for x in range(image.width) if image.getpixel((x, y))[3]]
    return [round(sum(xs) / len(xs)), bas - 4]


def largeur(image, lignes):
    """Plus large suite de pixels opaques, ligne par ligne (liste des largeurs)."""
    def plus_large(y):
        xs, meilleur, debut = [x for x in range(image.width) if image.getpixel((x, y))[3]], 0, None
        for i, x in enumerate(xs):
            debut = x if i == 0 or x != xs[i - 1] + 1 else debut
            meilleur = max(meilleur, x - debut + 1)
        return meilleur
    return [plus_large(y) for y in lignes]


def souche_a_l_echelle(bois):
    """Souche réduite pour que sa coupe (le haut) soit aussi large que le tronc de l'arbre (demande de l'auteur du 30/11/2026) :
    tronc = largeur médiane de 6 à 30 px au-dessus du pied, coupe = plus grande largeur du tiers haut de la souche."""
    arbre, souche = (Image.open(f"{SOURCE}/{bois}/{quoi}.png").convert("RGBA") for quoi in ("arbre", "souche"))
    bas, (g, h, d, b) = arbre.getbbox()[3], souche.getbbox()
    tronc = statistics.median(largeur(arbre, range(bas - 30, bas - 6)))
    echelle = min(1, tronc / max(largeur(souche, range(h, h + (b - h) // 3))))
    petite = souche.crop((g, h, d, b)).resize((max(1, round((d - g) * echelle)), max(1, round((b - h) * echelle))), Image.NEAREST)
    toile = Image.new("RGBA", souche.size)
    toile.paste(petite, ((g + d - petite.width) // 2, b - petite.height))
    toile.save(f"{ART}/recolte/souche_{bois}.png")
    return echelle


fragment = {"images": {}, "epuisees": {}}
for bois in sorted(os.listdir(SOURCE)):
    shutil.copy(f"{SOURCE}/{bois}/arbre.png", f"{ART}/recolte/{bois}.png")
    print(bois, "souche ×", round(souche_a_l_echelle(bois), 2))
    entree = {"fichier": f"recolte/{bois}.png", "ancre": ancre(f"{SOURCE}/{bois}/arbre.png")}
    fragment["images"][f"souche_{bois}"] = {"fichier": f"recolte/souche_{bois}.png", "ancre": ancre(f"{ART}/recolte/souche_{bois}.png")}
    fragment["epuisees"][bois] = f"souche_{bois}"
    for manifeste in (f"{ART}/art.json", f"{ART}/manifestes/metiers.json"):  # l'entrée de l'arbre, là où elle est définie
        texte = open(manifeste, encoding="utf-8").read()
        bloc = json.dumps({bois: entree}, indent=2, ensure_ascii=False)[2:-2].replace("\n", "\n  ")
        texte, n = re.subn(r'  "%s": \{.*?\n    \}' % bois, bloc, texte, count=1, flags=re.S)
        if n:
            open(manifeste, "w", encoding="utf-8").write(texte)
with open(f"{ART}/manifestes/arbres.json", "w", encoding="utf-8") as f:
    f.write(json.dumps(fragment, indent=2, ensure_ascii=False) + "\n")
print(fragment["epuisees"])
