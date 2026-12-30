# startScene() o.o
#
# Opis:
# Funkcja ta operuje wszystkimi zjawiskami zachodzącymi w scenie
# startowej o ID równym 0. Od pierwszej klatki aż do zmiany sceny
# na ekranie są renderowane obiekty i prowadzone potrzebne kalkulacje.
(->@)().startScene = () ->
	# Rysuj obiekty na ekranie.
	_draw()
	# Prowadź potrzebne kalkulacje.
	_handle()

# Prywatna funkcja rysująca obiekty sceny startowej na ekranie.
_draw = () ->
	# Pętla przechodząca przez wszystkie elementy Background.
	for obj in start.Background
		# Rysujemy tła z kolorem zależącym od statusu animacji.
		if !start.animation
			render obj, start.BackgroundColor[0]
		else if start.animationTimer < 25
			render obj, start.BackgroundColor[1]
		else
			render obj, start.BackgroundColor[2]

		# Rysujemy małe strzałki na przodzie każdego tła.
		render obj, start.BackgroundSrc

	# Rysujemy obiekty początkowe.
	if !start.animation
		render start.TEBulinek, start.TEBulinekSrc[0]
		render start.Clap, start.ClapSrc[0]
		render start.PressText, White
	else
		# Rysujemy daną teksturę TEBulinka i jego płetw w
		# zależności od obecnej klatki animacji startowej.
		if start.animationTimer < 5 
			render start.TEBulinek, start.TEBulinekSrc[1]
			render start.Clap, start.ClapSrc[1]
		else if start.animationTimer < 25
			render start.TEBulinek, start.TEBulinekSrc[0]
			render start.Clap, start.ClapSrc[0]
		else if start.animationTimer < 30
			render start.TEBulinek, start.TEBulinekSrc[1]
			render start.Clap, start.ClapSrc[1]
		else if start.animationTimer < 50
			render start.TEBulinek, start.TEBulinekSrc[0]
			render start.Clap, start.ClapSrc[0]
		else
			# Gdy animacja zakończy się resetujemy status
			# kursora myszy i zmieniamy scenę.
			document.body.style.cursor = "auto"
			window.scene = 1

# Prywatna funkcja zajmująca się obliczeniami sceny i innymi pierdołami.
# Odwołuje się również do paru innych prywatnych wspomagających funkcji.
_handle = () ->
	# Przed animacją.
	if !start.animation
		# Odwołanie do prywatnej funkcji zarządzającej animacją tekstu.
		_handleText()

		# Zmieniamy wygląd kursora myszy w zależności od
		# statusu najechania na TEBulinka.
		# Może przy okazji przedstawię, co oznacza całe te nazewnictwo.
		# pointer - kursor myszy przy najechaniu na jakiś obiekt.
		# auto - kursor myszy w domyślnym stanie.
		# wait - kursor myszy w trakcie ładowania obiektu.
		if start.TEBulinek.hover
			document.body.style.cursor = "pointer"
		else
			document.body.style.cursor = "auto"

	# W trakcie animacji.
	else
		# Zagraj dźwięk i zmień kursor myszy podczas pierwszej
		# klatki animacji.
		if start.animationTimer == 0
			document.body.style.cursor = "wait"
			start.LoadSfx.play()

		# Zwiększanie licznika czasowego.
		start.animationTimer++

	# Odwołanie do prywatnej funkcji zarządzającej animacją tła.
	_handleBackground()

# Prywatna funkcja zajmująca się animacją tekstu.
_handleText = () ->
	# Zwiększaj / zmniejszaj przezroczystość w zależności od
	# obecnej fazy animacji tekstu.
	if !start.isFading
		start.PressText.alpha += 2
	else
		start.PressText.alpha -= 2

	# Zmień fazę animacji tekstu w zależności od
	# obecnej przezroczystości.
	if start.PressText.alpha >= 100 or start.PressText.alpha < 50
		start.isFading = !start.isFading

# Prywatna funkcja zajmująca się animacją tła.
_handleBackground = () ->
	# Serfuj przez obiekty w Background.
	for obj in start.Background
		# Zmień ich pozycję o ratio ekranu.
		obj.x += 1.6
		obj.y -= 0.9

	if start.Background[3].x > 0
		# Zresetuj pozycje tła, gdy te opuszczą ekran.
		start.Background[0].x = 0
		start.Background[0].y = 0

		start.Background[1].x = -960
		start.Background[1].y = 0

		start.Background[2].x = 0
		start.Background[2].y = 540

		start.Background[3].x = -960
		start.Background[3].y = 540
