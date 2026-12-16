#!/usr/bin/env python3
"""Métiers de l'enclume (16/12/2026, demande de l'auteur, GDD § 10.3) : le forgeron fait les armes, les outils et
l'armure en métal, le costumier l'armure en tissu et en cuir, le joaillier les anneaux et les amulettes.

Crée les métiers `costumier` et `joaillier`, les modèles des nouveaux types de `Forge.TYPES` (`forge_<type>`), leur
icône par matière (`art/objets/forge_<type>.svgt`, manifeste `art/manifestes/forge.json`), et passe les plans du
Heaume d'argent et du Casque cabossé en armure de métal. À lancer depuis la racine du dépôt."""
import json, os

G = "game"
ecrire = lambda chemin, d: open(chemin, "w", encoding="utf-8").write(json.dumps(d, ensure_ascii=False, indent=2) + "\n")
lire = lambda chemin: json.load(open(chemin, encoding="utf-8"))

METIERS = {
    "forgeron": ("Forgeron", "Forge à l'enclume les armes, les outils et l'armure en métal, à partir des ressources de monstres, du minerai et du bois."),
    "costumier": ("Costumier", "Coud à l'enclume l'armure en tissu et en cuir : coiffes, capes, ceintures et bottes."),
    "joaillier": ("Joaillier", "Façonne à l'enclume les bijoux : anneaux et amulettes, à partir du minerai et des ressources de monstres."),
}
for id_, (nom, description) in METIERS.items():
    ecrire(f"{G}/data/metiers/{id_}.json", {"id": id_, "nom": nom, "type": "artisanat", "description": description})

# Type → (nom du modèle, emplacement).
TYPES = {"coiffe_metal": ("Heaume", "coiffe"), "coiffe_cuir": ("Capuche", "coiffe"), "cape_metal": ("Plastron", "cape"),
         "cape_cuir": ("Pelisse", "cape"), "ceinture_metal": ("Ceinture de mailles", "ceinture"),
         "ceinture_tissu": ("Écharpe", "ceinture"), "bottes_metal": ("Solerets", "bottes"), "bottes_tissu": ("Chaussons", "bottes")}

TRAIT = 'stroke="#2a1c10" stroke-width="1.6" stroke-linejoin="round"'
OMBRE = '<ellipse cx="22" cy="39.5" rx="13" ry="2.6" fill="#000000" fill-opacity="0.18"/>'
# Métal : acier gris et reflets ; cuir : brun et coutures ; tissu : étoffe bleue et plis.
DESSINS = {
    "coiffe_metal": f'''<path d="M8 32 Q7 10 22 8 Q37 10 36 32 Q30 35 22 35 Q14 35 8 32Z" fill="#aab2bc" {TRAIT}/>
<path d="M12 21 H32 V24 H12Z" fill="#2a1c10"/>
<path d="M22 8 V20 M22 25 V35" stroke="#7d858f" stroke-width="2"/>
<path d="M11 15 Q14 11 19 10" stroke="#e4e8ec" stroke-width="1.6" fill="none" stroke-linecap="round"/>
<circle cx="13" cy="29" r="1.1" fill="#e4e8ec"/><circle cx="31" cy="29" r="1.1" fill="#e4e8ec"/>''',
    "coiffe_cuir": f'''<path d="M7 34 Q6 12 22 8 Q38 12 37 34 Q33 30 30 30 Q29 19 22 18 Q15 19 14 30 Q11 30 7 34Z" fill="#8a5a32" {TRAIT}/>
<path d="M14 30 Q15 19 22 18 Q29 19 30 30" fill="none" stroke="#5a381c" stroke-width="2"/>
<path d="M22 9 V17" stroke="#d9b47a" stroke-width="1.2" stroke-dasharray="2 2"/>
<path d="M10 30 Q9 18 16 12" stroke="#d9b47a" stroke-width="1.1" fill="none" stroke-dasharray="2 2"/>''',
    "cape_metal": f'''<path d="M9 9 Q15 12 22 12 Q29 12 35 9 L37 16 Q34 22 34 28 Q33 35 22 37 Q11 35 10 28 Q10 22 7 16Z" fill="#aab2bc" {TRAIT}/>
<path d="M22 13 V36" stroke="#7d858f" stroke-width="1.6"/>
<path d="M12 22 Q22 26 32 22 M12 29 Q22 33 32 29" stroke="#7d858f" stroke-width="1.4" fill="none"/>
<path d="M13 14 Q16 18 15 24" stroke="#e4e8ec" stroke-width="1.6" fill="none" stroke-linecap="round"/>
<path d="M5 12 Q8 7 13 9 L11 16 Q7 16 5 12Z M39 12 Q36 7 31 9 L33 16 Q37 16 39 12Z" fill="#8d959f" {TRAIT}/>''',
    "cape_cuir": f'''<path d="M16 8 H28 Q31 12 35 14 Q37 25 38 36 Q30 38 22 37 Q14 38 6 36 Q7 25 9 14 Q13 12 16 8Z" fill="#8a5a32" {TRAIT}/>
<path d="M15 16 Q13 26 12 35 M29 16 Q31 26 32 35" stroke="#d9b47a" stroke-width="1.1" stroke-dasharray="2 2" fill="none"/>
<path d="M22 15 V36" stroke="#5a381c" stroke-width="1.4"/>
<path d="M11 13 Q22 19 33 13 L31 10 Q22 14 13 10Z" fill="#6b4224" {TRAIT}/>
<rect x="19.5" y="14" width="5" height="4" rx="1" fill="#c9a86a" stroke="#2a1c10" stroke-width="1"/>''',
    "ceinture_metal": f'''<path d="M5 19 Q22 28 39 19 V25 Q22 34 5 25Z" fill="#aab2bc" {TRAIT}/>
<path d="M10 22.5 V27.5 M16 25 V30 M28 25 V30 M34 22.5 V27.5" stroke="#7d858f" stroke-width="1.4"/>
<path d="M7 21 Q22 29 37 21" stroke="#e4e8ec" stroke-width="1" fill="none"/>
<path d="M17 27 H27 L26 37 Q22 39 18 37Z" fill="#8d959f" {TRAIT}/>
<rect x="18" y="22" width="8" height="8" rx="1.5" fill="#d9b24a" {TRAIT}/>''',
    "ceinture_tissu": f'''<path d="M5 19 Q22 28 39 19 V25 Q22 34 5 25Z" fill="#5d7fa3" {TRAIT}/>
<path d="M8 22 Q22 30 36 22" stroke="#3f5f80" stroke-width="1.2" fill="none"/>
<path d="M22 27 Q17 33 15 38 L20 37 Q21 32 22 28 Q24 33 27 38 L31 36 Q26 32 22 27Z" fill="#5d7fa3" {TRAIT}/>
<path d="M22 27 Q15 21 13 27 Q16 32 22 27 Q29 22 31 27 Q28 32 22 27Z" fill="#7598bd" {TRAIT}/>
<circle cx="22" cy="27" r="2.4" fill="#3f5f80" stroke="#2a1c10" stroke-width="1.2"/>''',
    "bottes_metal": f'''<path d="M13 7 H27 V24 Q28 28 34 29 Q39.5 30.5 38.5 35 V37 H11 Q10.5 30 13 24Z" fill="#aab2bc" {TRAIT}/>
<path d="M13 13 H27 M13 19 H27 M27 24 Q30 27 34 29 M12 28 H28" stroke="#7d858f" stroke-width="1.4" fill="none"/>
<path d="M11.3 34 H38.6 V37 H11Z" fill="#6d757f" {TRAIT}/>
<path d="M15.5 9 V22" stroke="#e4e8ec" stroke-width="1.6" stroke-linecap="round"/>
<circle cx="20" cy="25" r="2" fill="#d9b24a" stroke="#2a1c10" stroke-width="1"/>''',
    "bottes_tissu": f'''<path d="M14 12 Q13 9 16 9 H26 Q28 9 27 13 L26 25 Q28 29 34 30 Q39.5 31.5 38.5 35.5 V37 H11 Q10 31 13 25Z" fill="#5d7fa3" {TRAIT}/>
<path d="M11.3 34.5 H38.6 V37 H11Z" fill="#3f5f80" {TRAIT}/>
<path d="M15 16 Q20 18 26 16 M14.5 21 Q20 23 26 21" stroke="#3f5f80" stroke-width="1.2" fill="none"/>
<path d="M13 12 Q20 15 28 12 Q28 8 25 8 Q20 10 15 8 Q12 8 13 12Z" fill="#e8dfc6" {TRAIT}/>
<circle cx="35" cy="31" r="2" fill="#e8dfc6" stroke="#2a1c10" stroke-width="1"/>''',
}

manifeste = lire(f"{G}/art/manifestes/forge.json")
for type_, (nom, emplacement) in TYPES.items():
    ecrire(f"{G}/data/objets/forge_{type_}.json", {"id": f"forge_{type_}", "nom": nom, "type": emplacement, "rarete": "commun",
        "niveau": 1, "boutique": False, "description": "Objet fabriqué à l'enclume."})
    open(f"{G}/art/objets/forge_{type_}.svgt", "w", encoding="utf-8").write(
        f'<svg xmlns="http://www.w3.org/2000/svg" width="44" height="44" viewBox="0 0 44 44">\n{OMBRE}\n{DESSINS[type_]}\n</svg>\n')
    manifeste["images"][f"objet_forge_{type_}"] = {"fichier": f"objets/forge_{type_}.svgt", "ancre": [22, 22]}
ecrire(f"{G}/art/manifestes/forge.json", manifeste)

# Plans d'armure en métal : le lin cède la place à un minerai.
for plan, minerai in {"plan_heaume_d_argent": "minerai_d_argent", "plan_casque_cabosse": "minerai_de_fer"}.items():
    d = lire(f"{G}/data/objets/{plan}.json")
    d["recette"]["type"] = "coiffe_metal"
    d["recette"]["ressources"] = {(minerai if k == "lin" else k): v for k, v in d["recette"]["ressources"].items()}
    ecrire(f"{G}/data/objets/{plan}.json", d)
