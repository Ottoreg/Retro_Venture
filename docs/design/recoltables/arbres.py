"""Arbres du bûcheron en pixel art (zip PixelLab de l'auteur du 30/11/2026, rangés dans assets/recoltables/arbres/<bois>/) :
chaque bois a son arbre et sa souche (image après la coupe). Copie les images vers game/art/recolte/, pose l'ancre au pied du
tronc, remplace les SVG dans art.json (frêne, chêne) et manifestes/metiers.json (if, hêtre, malorme), et écrit
manifestes/arbres.json (souches et `epuisees` par image). Usage, depuis la racine du dépôt : python3 docs/design/recoltables/arbres.py"""
import json, os, re, shutil
from PIL import Image

SOURCE, ART = "assets/recoltables/arbres", "game/art"
os.makedirs(f"{ART}/recolte", exist_ok=True)


def ancre(chemin):
    """Pied de l'objet : milieu des pixels opaques des 4 dernières lignes, 4 px au-dessus du bas."""
    image = Image.open(chemin).convert("RGBA")
    bas = image.getbbox()[3]
    xs = [x for y in range(bas - 4, bas) for x in range(image.width) if image.getpixel((x, y))[3]]
    return [round(sum(xs) / len(xs)), bas - 4]


fragment = {"images": {}, "epuisees": {}}
for bois in sorted(os.listdir(SOURCE)):
    for quoi, nom in (("arbre", bois), ("souche", f"souche_{bois}")):
        shutil.copy(f"{SOURCE}/{bois}/{quoi}.png", f"{ART}/recolte/{nom}.png")
    entree = {"fichier": f"recolte/{bois}.png", "ancre": ancre(f"{SOURCE}/{bois}/arbre.png")}
    fragment["images"][f"souche_{bois}"] = {"fichier": f"recolte/souche_{bois}.png", "ancre": ancre(f"{SOURCE}/{bois}/souche.png")}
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
