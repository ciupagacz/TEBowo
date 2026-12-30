object = (x, y, width = 960, height = 540, alpha = 100) ->
	# Pozycja na ekranie i rozmiar obiektu w px.
	x: x
	y: y

	width: width
	height: height

	# Obrót obiektu w stopniach [0 - 360].
	rotation: 0

	# Przezroczystość obiektu [0 - 100].
	alpha: alpha

	# Kolizja obiektu z kursorem myszy.
	hover: false

text = (x, y, size = 0, value = "", alpha = 100) ->
	# Pozycja na ekranie w px.
	x: x
	y: y

	# Rozmiar tekstu w pt.
	size: size

	# Podkreślenie tekstu.
	underline: false

	# Tekst sam w sobie.
	value: value

	# Przezroczystość tekstu [0 - 100].
	alpha: alpha

color = (r, g, b) ->
	# Kolor [255, 255, 255].
	r: r
	g: g
	b: b

image = (source) ->
	# Ścieżka zdjęcia.
	Object.assign new Image(), { src: source }

sound = (source) ->
	# Ścieżka dźwięku.
	Object.assign new Audio(), { src: source }

# Globalna zmienna okna definiująca aktualną scenę [0 - 1].
# 0 - Ekran startowy.
# 1 - Menu główne.
window.scene = 0

# Publiczne kolory.
(->@)().White = color 255, 255, 255
(->@)().Black = color 0, 0, 0

# Publiczny obiekt kursora myszy.
(->@)().cursor = object 0, 0, 4, 4

# Globalne obiekty i zmienne sceny 0.
(->@)().start =
	# Zapętlane 4 obiekty tła, automatycznie zajmują cały ekran.
	Background: [
		object 0, 0
		object -960, 0
		object 0, 540
		object -960, 540
	]
	# Tekstura tła w postaci strzałek.
	BackgroundSrc: image "./assets/textures/backgrounds/arrows.png"
	# Kolory tła, zmieniające się podczas animacji.
	BackgroundColor: [
		color 0, 50, 110
		color 0, 120, 160
		color 255, 0, 0
	]

	# TEBulinek, ten rekinek fajny.
	TEBulinek: object 660, 0, 300, 300
	# Dwie tekstury TEBulinka, które są zapętlane w trakcie przejścia.
	TEBulinekSrc: [
		image "./assets/textures/start/TEBulinek1.png"
		image "./assets/textures/start/TEBulinek2.png"
	]

	# Klaszczące płetwy TEBulinka.
	Clap: object 810, 300, 150, 150
	# Dwie zapętlane tekstury płetw w trakcie przejścia.
	ClapSrc: [
		image "./assets/textures/start/clap1.png"
		image "./assets/textures/start/clap2.png"
	]

	# Napis na dole ekranu przed animacją przejścia.
	PressText: text 245, 520, 32, "Kliknij TEBulinka, aby rozpocząć", 50

	# Dźwięk podczas przejścia.
	LoadSfx: sound "./assets/sounds/general/load.mp3"

	animation: false
	animationTimer: 0
	isFading: false

# Globalne obiekty i zmienne sceny 1.
(->@)().menu =
	# Zapętlane 6 obiektów tła, automatycznie zajmują cały ekran.
	Background: [
		object 0, 0
		object 0, 540
		object 960, 0
		object 960, 540
		object 1920, 0
		object 1920, 540
	]

	# Tekstura tła, czyli szafki.
	BackgroundSrc: image "./assets/textures/backgrounds/menu.jpg"

	# Przezroczyste tło głównej części menu.
	Gradient: object 80, 0, 360, 540
	# Przezroczysta tekstura tła głównej części menu.
	GradientSrc: image "./assets/textures/menu/gradient.png"

	Logo:
		# Obracająca się strzałka.
		Base: object 127, 40, 120, 120
		# Cień obracającej się strzałki.
		Shadow: object 137, 50, 120, 120, 75
		# Tytuł gry u boku strzałki.
		Text: text 272, 100, 40, "TEBowy\n Dzień"
	LogoSrc: 
		# Niezaznaczona strzałka.
		BaseOff: image "./assets/textures/menu/logo/off.png"
		# Zaznaczona strzałka.
		BaseOn: image "./assets/textures/menu/logo/on.png"
		# Cień strzałki.
		Shadow: image "./assets/textures/menu/logo/shadow.png"

	Button:
		# Przycisk startu.
		Start: object 110, 205, 80, 80
		# Przycisk ustawień.
		Settings: object 330, 305, 80, 80
		# Przycisk informacji.
		About: object 330, 405, 80, 80
	ButtonSrc:
		# Tekstura niezaznaczonego przycisku startu.
		StartOff: image "./assets/textures/menu/buttons/startOff.png"
		# Tekstura zaznaczonego przycisku startu.
		StartOn: image "./assets/textures/menu/buttons/startOn.png"

		# Tekstura niezaznaczonego przycisku ustawień.
		SettingsOff: image "./assets/textures/menu/buttons/settingsOff.png"
		# Tekstura zaznaczonego przycisku ustawień.
		SettingsOn: image "./assets/textures/menu/buttons/settingsOn.png"

		# Tekstura niezaznaczonego przycisku informacji.
		AboutOff: image "./assets/textures/menu/buttons/aboutOff.png"
		# Tekstura zaznaczonego przycisku informacji.
		AboutOn: image "./assets/textures/menu/buttons/aboutOn.png"

	ButtonText:
		# Tekst przycisku startu.
		Start: text 200, 255, 22, "Nowa gra"
		# Tekst przycisku ustawień.
		Settings: text 255, 355, 22, "Opcje"
		# Tekst przycisku informacji o grze.
		About: text 247, 455, 22, "O grze"

	# Guzik przenoszący na GitHuba na dole menu.
	GitHub: object 85, 500, 40, 40
	# Logo przycisku GitHuba.
	GitHubSrc: image "./assets/textures/menu/github.png"

	# Tekst na dole menu zawierający obecną wersję.
	VersionText: text 130, 527, 17, "[u] 27-12-2026"

	# Schowek, który zawiera dodatkową zawartość menu.
	Clipboard: object 540, 490, 320, 440
	# Tekstura schowka.
	ClipboardSrc: image "./assets/textures/menu/clipboard.png"
	# Górna kolizja schowka, która pozwala na ukrycie / pokazanie go.
	ClipboardBar: object 540, 520, 320, 40

	Section:
		# Numer obecnej sekcji [0 - 2].
		# 0 - Domyślna.
		# 1 - Ustawienia.
		# 2 - Informacje o grze.
		current: 0

		default:
			Text: text 680, 730, 33, "u.u"
		settings:
			Text: text 680, 730, 33, "o.o"
		about:
			Text: text 680, 730, 33, "z.z"

	clipChange: false
	clipActive: false
	clipTimer: 0

# Publiczny tekst, który opisuje obecną budowę w wersjach niestabilnych.
(->@)().BuildText =
	text 16, 36, 36,
	"Shared for testing purposes only!", 25
