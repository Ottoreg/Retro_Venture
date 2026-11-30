"""Pierre de Passage animée : planche des 7 images de `assets/pierre_passage/` (zip portalstone décompressé) (PixelLab, 64 × 96, runes qui pulsent),
côte à côte, vers game/art/decor/pierre_passage.png (manifeste : `images` = nombre d'images, Art.draw les fait défiler).
Usage, depuis la racine du dépôt : python3 docs/design/pierre_passage/produire.py"""
import glob
from PIL import Image
images = [Image.open(n).convert('RGBA') for n in sorted(glob.glob('assets/pierre_passage/*/animations/*/*/*.png'))]
planche = Image.new('RGBA', (64 * len(images), 96))
for i, image in enumerate(images): planche.paste(image, (64 * i, 0))
planche.save('game/art/decor/pierre_passage.png')
print(len(images), 'images')
