"""Pierre de Passage animée : planche des 7 images de `assets/portalstone.zip` (PixelLab, 64 × 96, runes qui pulsent),
côte à côte, vers game/art/decor/pierre_passage.png (manifeste : `images` = nombre d'images, Art.draw les fait défiler).
Usage, depuis la racine du dépôt : python3 docs/design/pierre_passage/produire.py"""
import io, zipfile
from PIL import Image
z = zipfile.ZipFile('assets/portalstone.zip')
images = [Image.open(io.BytesIO(z.read(n))).convert('RGBA') for n in sorted(n for n in z.namelist() if '/animations/' in n and n.endswith('.png'))]
planche = Image.new('RGBA', (64 * len(images), 96))
for i, image in enumerate(images): planche.paste(image, (64 * i, 0))
planche.save('game/art/decor/pierre_passage.png')
print(len(images), 'images')
