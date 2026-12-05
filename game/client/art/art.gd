class_name Art
extends RefCounted
## Images du jeu : des SVG (`res://art/**/*.svgt`) décrits dans `res://art/art.json`.
##
## Ce sont des modèles : `{{peau}}`, `{{tunique}}`… y sont remplacés par des couleurs avant le
## rendu, ce qui permet de varier races, tenues et PNJ avec les mêmes dessins. Chaque image est
## rendue en 2× (nette si la fenêtre est agrandie) puis dessinée à sa taille, autour de son
## `ancre` (le point posé au sol, en pixels du SVG).

const ROOT := "res://art"
const MANIFEST := "res://art/art.json"
## Fragments du manifeste (un fichier par zone ou par lot de contenu), fusionnés dans `art.json` :
## chaque section (`images`, `monstres`, `pnj`, `palettes`…) reçoit leurs entrées en plus.
const FRAGMENTS := "res://art/manifestes"
## Facteur de rendu des SVG.
const SCALE := 2.0
## Images par seconde des planches animées.
const FPS := 6

static var _manifest: Dictionary = {}
## Palette de la zone affichée (voir « palettes » dans art.json), "" pour les couleurs de base.
static var palette := ""
## Monde des ombres (GDD § 4.3) : vrai pendant le dessin du décor vu depuis la dimension, qui passe alors presque en noir et
## blanc et s'assombrit (`SHADOW_SATURATION`, `SHADOW_BRIGHTNESS` ; la teinte bleue est posée par `MapView`).
static var shadow := false
const SHADOW_SATURATION := 0.12
const SHADOW_BRIGHTNESS := 0.62
static var _templates: Dictionary = {}
static var _textures: Dictionary = {}


## Contenu de `art.json` et de ses fragments (chargé une fois).
static func manifest() -> Dictionary:
	if _manifest.is_empty():
		var data: Variant = DataLoader.load_json(MANIFEST)
		_manifest = data if typeof(data) == TYPE_DICTIONARY else {"images": {}}
		for path in DataLoader.list_json(FRAGMENTS):
			_merge_fragment(_manifest, DataLoader.load_json(path), path)
	return _manifest


## Ajoute les entrées d'un fragment à chaque section du manifeste. Une entrée déjà définie ailleurs
## est signalée et ignorée (un nom = un seul fichier qui le décrit).
static func _merge_fragment(target: Dictionary, fragment: Variant, path: String) -> void:
	if typeof(fragment) != TYPE_DICTIONARY:
		push_error("Fragment d'images %s : objet JSON attendu" % path)
		return
	for section: String in fragment:
		var entries: Variant = fragment[section]
		if typeof(entries) != TYPE_DICTIONARY:
			push_error("Fragment d'images %s : la section « %s » doit être un objet" % [path, section])
			continue
		if not target.has(section):
			target[section] = {}
		for key: String in entries:
			if target[section].has(key):
				push_error("Fragment d'images %s : « %s » est déjà défini dans « %s »" % [path, key, section])
			else:
				target[section][key] = entries[key]


## Image PNG de `res://art` (pixel art : herbe, intérieurs), `null` si absente ; chargée une fois.
static func png(path: String) -> Texture2D:
	if not _textures.has(path):
		_textures[path] = load(ROOT.path_join(path)) if ResourceLoader.exists(ROOT.path_join(path)) else null
	return _shaded(_textures[path], path)


## `tex` telle quelle, ou sa version du Monde des ombres si `shadow` (gardée en cache sous `key`).
static func _shaded(tex: Texture2D, key: String) -> Texture2D:
	if not shadow or tex == null:
		return tex
	if not _textures.has("ombres:" + key):
		var image := tex.get_image()
		image.decompress()
		image.convert(Image.FORMAT_RGBA8)
		image.adjust_bcs(SHADOW_BRIGHTNESS, 1.0, SHADOW_SATURATION)
		_textures["ombres:" + key] = ImageTexture.create_from_image(image)
	return _textures["ombres:" + key]


static func has_image(image_name: String) -> bool:
	return manifest()["images"].has(image_name)


## Point d'ancrage de l'image (en pixels, taille réelle).
static func anchor(image_name: String) -> Vector2:
	var spec: Dictionary = manifest()["images"].get(image_name, {})
	var point: Array = spec.get("ancre", [0, 0])
	return Vector2(point[0], point[1])


## Texture de l'image avec ces couleurs (les couleurs absentes prennent celles par défaut du
## manifeste). `null` si l'image n'existe pas.
static func texture(image_name: String, colors: Dictionary = {}) -> Texture2D:
	var key := image_name + palette + str(colors)
	if _textures.has(key):
		return _shaded(_textures[key], key)
	var file := str(manifest()["images"].get(image_name, {}).get("fichier", ""))
	if file.ends_with(".png"):
		return _shaded(Sprites.texture(file), file)  # Pixel art agrandi sans lissage (planche de `images` images côte à côte).
	var svg := _svg(image_name, colors)
	if svg.is_empty():
		return null
	var image := Image.new()
	if image.load_svg_from_string(svg, SCALE) != OK:
		push_error("SVG illisible : %s" % image_name)
		return null
	# Les pixels transparents prennent la couleur de leurs voisins : pas de liseré sombre quand
	# l'image est réduite et filtrée.
	image.fix_alpha_edges()
	_textures[key] = ImageTexture.create_from_image(image)
	return _shaded(_textures[key], key)


## Texte SVG de l'image, couleurs remplacées ("" si elle n'existe pas).
static func _svg(image_name: String, colors: Dictionary) -> String:
	var spec: Dictionary = manifest()["images"].get(image_name, {})
	if spec.is_empty():
		return ""
	var path := ROOT.path_join(spec["fichier"])
	if not _templates.has(path):
		_templates[path] = FileAccess.get_file_as_string(path) if FileAccess.file_exists(path) else ""
	var svg: String = _templates[path]
	# Couleurs, de la moins à la plus prioritaire : celles par défaut, celles de la zone, celles de
	# l'image, celles de l'image dans cette zone, puis celles demandées.
	var zone: Dictionary = manifest().get("palettes", {}).get(palette, {})
	var chosen: Dictionary = manifest().get("couleurs", {}).duplicate()
	chosen.merge(zone.get("couleurs", {}), true)
	chosen.merge(spec.get("couleurs", {}), true)
	chosen.merge(zone.get("images", {}).get(image_name, {}), true)
	chosen.merge(colors, true)
	for color_name: String in chosen:
		svg = svg.replace("{{%s}}" % color_name, "#" + str(chosen[color_name]))
	return svg


## Image à utiliser à la place de `image_name` dans la zone en cours (« remplacer » de la palette :
## des champignons au lieu des fleurs chez les gobelins…).
static func substitute(image_name: String) -> String:
	return manifest().get("palettes", {}).get(palette, {}).get("remplacer", {}).get(image_name, image_name)


## Couleur de la palette en cours (« herbe »…).
static func color(color_name: String) -> Color:
	var zone: Dictionary = manifest().get("palettes", {}).get(palette, {})
	var result := Color("#" + str(zone.get("couleurs", {}).get(color_name, manifest()["couleurs"].get(color_name, "ff00ff"))))
	return Color.from_hsv(result.h, result.s * SHADOW_SATURATION, result.v * SHADOW_BRIGHTNESS) if shadow else result


## Dessine l'image sur `canvas`, son ancre en `position`, retournée si `flip`, à la taille
## `size_factor`. Une planche de pixel art (`images` > 1, comme la Pierre de Passage) défile à `FPS` images par seconde.
static func draw(canvas: CanvasItem, image_name: String, position: Vector2, colors: Dictionary = {},
		flip := false, modulate := Color.WHITE, size_factor := 1.0) -> void:
	var tex := texture(image_name, colors)
	if tex == null:
		return
	var frames: int = manifest()["images"][image_name].get("images", 1)
	var source := Rect2(Vector2.ZERO, tex.get_size() / Vector2(frames, 1))
	source.position.x = source.size.x * (Time.get_ticks_msec() * FPS / 1000 % frames)
	var size := source.size / SCALE * size_factor
	var origin := anchor(image_name) * size_factor
	# Retournée : taille négative, en partant du bord gauche de l'image retournée (miroir autour de l'ancre).
	var rect := Rect2(position + Vector2(origin.x - size.x, -origin.y), Vector2(-size.x, size.y)) if flip else Rect2(position - origin, size)
	canvas.draw_texture_rect_region(tex, rect, source, modulate)


## Rectangle occupé par l'image posée en `position` (sans retournement), vide si elle n'existe pas.
static func image_rect(image_name: String, position: Vector2) -> Rect2:
	var tex := texture(image_name)
	return Rect2() if tex == null else Rect2(position - anchor(image_name), tex.get_size() / Vector2(manifest()["images"][image_name].get("images", 1), 1) / SCALE)
