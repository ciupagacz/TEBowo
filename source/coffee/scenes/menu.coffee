# menuScene() o.o
#
# Opis:
# Funkcja ta operuje wszystkimi zjawiskami zachodzącymi w scenie
# menu głównego o ID równym 1. Od pierwszej klatki aż do zmiany sceny
# na ekranie są renderowane obiekty i prowadzone potrzebne kalkulacje.
(->@)().menuScene = () ->
	# Rysuj obiekty na ekranie.
	_draw()
	# Prowadź potrzebne kalkulacje.
	_handle()

# Prywatna funkcja rysująca obiekty menu głównego na ekranie.
# Odwołuje się do paru innych prywatnych funkcji.
_draw = () ->
	# Odwołanie do prywatnej funkcji rysującej tło.
	_drawBackground()
	# Odwołanie do prywatnej funkcji rysującej główne elementy menu.
	_drawMain()
	# Odwołanie do prywatnej funkcji rysującej schowek i jego elementy.
	_drawClipboard()

# Prywatna funkcja rysująca tło menu głównego.
_drawBackground = () ->
	# W zależności od pozycji tła rysujemy 4 z 6 obiektów Background.
	if menu.Background[0].x > -960
		render menu.Background[0], menu.BackgroundSrc
		render menu.Background[1], menu.BackgroundSrc
		render menu.Background[2], menu.BackgroundSrc
		render menu.Background[3], menu.BackgroundSrc
	else
		render menu.Background[2], menu.BackgroundSrc
		render menu.Background[3], menu.BackgroundSrc
		render menu.Background[4], menu.BackgroundSrc
		render menu.Background[5], menu.BackgroundSrc

# Prywatna funkcja rysująca główne elementy menu głównego.
_drawMain = () ->
	# Przezroczyste ciemne tło głównej części menu głównego.
	render menu.Gradient, menu.GradientSrc

	# Kręcąca się strzałka, jej cień oraz tekst tytułu gry.
	render menu.Logo.Shadow, menu.LogoSrc.Shadow
	if !menu.Logo.Base.hover
		render menu.Logo.Base, menu.LogoSrc.BaseOff
	else
		render menu.Logo.Base, menu.LogoSrc.BaseOn
	render menu.Logo.Text, White

	# Przycisk i tekst startu.
	if !menu.Button.Start.hover
		render menu.Button.Start, menu.ButtonSrc.StartOff
	else
		render menu.Button.Start, menu.ButtonSrc.StartOn
	render menu.ButtonText.Start, White

	# Przycisk i tekst ustawień.
	if !menu.Button.Settings.hover
		render menu.Button.Settings, menu.ButtonSrc.SettingsOff
	else
		render menu.Button.Settings, menu.ButtonSrc.SettingsOn
	render menu.ButtonText.Settings, White

	# Przycisk i tekst informacji o grze.
	if !menu.Button.About.hover
		render menu.Button.About, menu.ButtonSrc.AboutOff
	else
		render menu.Button.About, menu.ButtonSrc.AboutOn
	render menu.ButtonText.About, White

	# Przycisk GitHuba i tekst informujący o wersji gry.
	render menu.GitHub, menu.GitHubSrc
	render menu.VersionText, White

# Prywatna funkcja rysująca schowek i jego elementy w zależności
# od obecnej sekcji.
_drawClipboard = () ->
	# Podstawa schowka.
	render menu.Clipboard, menu.ClipboardSrc

	if menu.Section.current == 0
		render menu.Section.default.Text, Black
	else if menu.Section.current == 1
		render menu.Section.settings.Text, Black
	else
		render menu.Section.about.Text, Black

# Prywatna funkcja zajmująca się obliczeniami sceny i innymi pierdołami.
# Odwołuje się również do paru innych prywatnych wspomagających funkcji.
_handle = () ->
	# Nie zezwalaj na kliknięcie w kolizję schowka w trakcie
	# jego animacji.
	if menu.ClipboardBar.hover and menu.clipChange
		menu.ClipboardBar.hover = false

	# Tworzymy lokalną zmienną, która stwierdza, czy którykolwiek z
	# elementów menu głównego koliduje z kursorem myszy.
	_isHovering = (
		menu.Logo.Base.hover or

		menu.Button.Start.hover or
		menu.Button.Settings.hover or
		menu.Button.About.hover or

		menu.GitHub.hover or

		menu.ClipboardBar.hover
	)

	# W zależności od zawartości lokalnej zmiennej ustalamy
	# obecny status kursora.
	# Dla szybkiego przypomnienia.
	# pointer - kursor myszy przy najechaniu na jakiś obiekt.
	# auto - kursor myszy w domyślnym stanie.
	# wait - kursor myszy w trakcie ładowania obiektu.
	if _isHovering 
		document.body.style.cursor = "pointer"
	else
		document.body.style.cursor = "auto"

	# Odwołanie do prywatnej funkcji zarządzającej animacją tła.
	_handleBackground()
	# Odwołanie do prywatnej funkcji zarządzającej główną
	# częścią menu głównego.
	_handleMain()
	# Odwołanie do prywatnej funkcji zarządzającej schowkiem,
	# jego sekcjami i elementami.
	_handleClipboard()

# Prywatna funkcja zajmująca się animacją tła.
_handleBackground = () ->
	# Serfuj przez obiekty w Background.
	for obj in menu.Background
		# Dostosowywujemy animację w zależności od pozycji tła.
		# Zauważ, że przesuwamy tło o ratio ekranu.
		if menu.Background[0].x > -960
			obj.x -= 1.6
			obj.y -= 0.9
		else if menu.Background[2].x > -960
			obj.x -= 1.6
			obj.y += 0.9
		else
			# Zresetuj pozycje tła, gdy te zacznie wychodzić
			# poza ekran.
			menu.Background[0].x = 0
			menu.Background[0].y = 0

			menu.Background[1].x = 0
			menu.Background[1].y = 540

			menu.Background[2].x = 960
			menu.Background[2].y = 0

			menu.Background[3].x = 960
			menu.Background[3].y = 540

			menu.Background[4].x = 1920
			menu.Background[4].y = 0

			menu.Background[5].x = 1920
			menu.Background[5].y = 540

			# Zresetuj pętlę.
			break

# Prywatna funkcja zajmująca się główną częścią menu głównego.
_handleMain = () ->
	# Obracaj strzałkę o połowę stopnia.
	menu.Logo.Base.rotation += 0.5
	# Zmniejsz rotację o 360 stopni, gdy zostanie przekroczona.
	if menu.Logo.Base.rotation >= 360
		menu.Logo.Base.rotation -= 360

	# Ustaw tą samą rotację dla cienia strzałki.
	menu.Logo.Shadow.rotation = menu.Logo.Base.rotation

	# Zmień przezroczystość tekstu w zależności od stanu
	# najechania kursora myszki na strzałkę.
	if menu.Logo.Base.hover
		menu.Logo.Text.alpha = 50
	else
		menu.Logo.Text.alpha = 100

	# Zmień przezroczystość tekstu w zależności
	# od stanu najechania kursora myszki na przycisk startu.
	if menu.Button.Start.hover
		menu.ButtonText.Start.alpha = 50
	else
		menu.ButtonText.Start.alpha = 100

	# Zmień przezroczystość tekstu w zależności
	# od stanu najechania kursora myszki na przycisk ustawień.
	if menu.Button.Settings.hover
		menu.ButtonText.Settings.alpha = 50
	else
		menu.ButtonText.Settings.alpha = 100

	# Podkreśl tekst przycisku ustawień, gdy jest ona obecną
	# sekcją schowka.
	menu.ButtonText.Settings.underline = (menu.Section.current == 1)

	# Zmień przezroczystość tekstu w zależności od stanu
	# najechania kursora myszki na przycisk informacji o grze.
	if menu.Button.About.hover
		menu.ButtonText.About.alpha = 50
	else
		menu.ButtonText.About.alpha = 100

	# Podkreśl tekst przycisku informacji o grze, gdy jest ona
	# obecną sekcją schowka.
	menu.ButtonText.About.underline = (menu.Section.current == 2)

	# Zmień przezroczystość przycisku kierującego do GitHuba i
	# tekstu wersji, gdy kursor myszy znajduje się nad logiem GitHuba.
	if menu.GitHub.hover
		menu.GitHub.alpha = 50
		menu.VersionText.alpha = 50
	else
		menu.GitHub.alpha = 100
		menu.VersionText.alpha = 100

# Prywatna funkcja zajmująca się schowkiem i jego elementami.
_handleClipboard = () ->
	# Reaguj na animację schowka.
	if menu.clipChange
		if menu.clipTimer < 30
			# Pokaż schowek z dołu ekranu.
			if !menu.clipActive
				menu.Clipboard.y -= 15
				menu.ClipboardBar.y -= 15

				menu.Section.default.Text.y -= 15

				menu.Section.settings.Text.y -= 15

				menu.Section.about.Text.y -= 15
			# Schowaj schowek poza ekran.
			else
				menu.Clipboard.y += 15
				menu.ClipboardBar.y += 15

				menu.Section.default.Text.y += 15

				menu.Section.settings.Text.y += 15

				menu.Section.about.Text.y += 15

			# Zwiększ licznik czasowy.
			menu.clipTimer++
		else
			# Zresetuj animację, zmień status schowka i wyzeruj
			# licznik czasowy animacji.
			menu.clipChange = false
			menu.clipActive = !menu.clipActive

			menu.clipTimer = 0
