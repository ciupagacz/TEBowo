# Define position structure, used for objects with no size
position = (x = 0, y = 0) ->
	x: x
	y: y

# Define object structure, used for pretty much everything
object = (x = 0, y = 0, width = 960, height = 540, alpha = 100) ->
	x: x
	y: y
	width: width
	height: height
	rotation: 0

	alpha: alpha

	hover: false

# Define text structure, used for every text object
text = (x = 0, y = 0, size = 0, value = "", alpha = 100) ->
	x: x
	y: y
	size: size
	underline: false

	value: value

	alpha: alpha

# Define color structure, used for declaring rgb color pallet
# Alpha is allways defined by the parent object
color = (r, g, b) ->
	r: r
	g: g
	b: b

# Define global default colors
window.white = color(255, 255, 255)
window.black = color(0, 0, 0)

# Define image structure, which loads texture from given file
image = (source) ->
	Object.assign new Image(), { src: source }

# Define sound structure, which loads audio from given file
sound = (source) ->
	Object.assign new Audio(), { src: source }

# Create global scene integer, which defines current scene ID
# 0: Loading screen
# 1: Menu
window.scene = 0

# Create start scene objects and stuff
window.start =
	animation: false

	background: [ object(); object(); object(); object() ]
	TEBulinek: object 660, 0, 300, 300
	clap: object 810, 300, 150, 150

	pressText: text 245, 520, 32, "Kliknij TEBulinka, aby rozpocząć", 50

	sound: sound "./assets/sounds/general/load.mp3"

	backgroundColor: [
		color 0, 50, 110
		color 0, 120, 160
		color 255, 0, 0
	]

	backgroundSrc: image "./assets/textures/backgrounds/arrows.png"

	TEBulinekSrc: [
		image "./assets/textures/start/TEBulinek1.png"
		image "./assets/textures/start/TEBulinek2.png"
	]
	clapSrc: [
		image "./assets/textures/start/clap1.png"
		image "./assets/textures/start/clap2.png"
	]

# Create menu objects and stuff
window.menu =
	# Looped image in the background
	background: [ object(); object(); object(); object(); object(); object() ]

	gradient: object 80, 0, 360, 540

	logo:
		base: object 127, 40, 120, 120
		shadow: object 137, 50, 120, 120, 75
		text: text 272, 100, 40, "TEBowy\n Dzień"

	button:
		start: object 110, 205, 80, 80
		settings: object 330, 305, 80, 80
		about: object 330, 405, 80, 80

	buttonText:
		start: text 200, 255, 22, "Nowa gra"
		settings: text 255, 355, 22, "Opcje"
		about: text 247, 455, 22, "O grze"

	github: object 85, 500, 40, 40
	versionText: text 130, 527, 17, "r1.0-indev"

	clipChange: false
	clipActive: false

	clipboard: object 540, 490, 320, 440
	clipboardBar: object 540, 520, 320, 40

	sections:
		current: 0

		default:
			text: text 680, 730, 33, "u.u"
		settings:
			text: text 680, 730, 33, "o.o"
		about:
			text: text 680, 730, 33, "z.z"

	# Source image of the background
	backgroundSrc: image "./assets/textures/backgrounds/menu.jpg"

	gradientSrc: image "./assets/textures/menu/gradient.png"

	logoSrc: 
		baseOff: image "./assets/textures/menu/logo/off.png"
		baseOn: image "./assets/textures/menu/logo/on.png"
		shadow: image "./assets/textures/menu/logo/shadow.png"

	buttonSrc:
		startOff: image "./assets/textures/menu/buttons/startOff.png"
		startOn: image "./assets/textures/menu/buttons/startOn.png"

		settingsOff: image "./assets/textures/menu/buttons/settingsOff.png"
		settingsOn: image "./assets/textures/menu/buttons/settingsOn.png"

		aboutOff: image "./assets/textures/menu/buttons/aboutOff.png"
		aboutOn: image "./assets/textures/menu/buttons/aboutOn.png"

	githubSrc: image "./assets/textures/menu/github.png"

	clipboardSrc: image "./assets/textures/menu/clipboard.png"

# Global cursor object
window.cursor = object 0, 0, 4, 4

# Debug build text
window.buildText =
	text 16, 36, 36, "unstable 14-11-2026 [r1.0-indev]\nshared only for testing purposes!", 25
