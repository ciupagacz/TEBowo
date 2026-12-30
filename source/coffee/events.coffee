# Wbudowana funkcja, zezwalająca nam na reackję na ruch kursorem myszy.
window.addEventListener "mousemove", (event) ->
	# Aktualizujemy pozycję publicznego obiektu kursora.
	# Obliczamy ją na podstawie skali i odchylenia canvasu.
	cursor.x = (event.clientX / scaleX) - offsetX
	cursor.y = (event.clientY / scaleY) - offsetY

	# Dla sceny startowej.
	if window.scene == 0
		if !start.animation
			# Aktualizujemy status hoveru dla TEBulinka.
			start.TEBulinek.hover = collision cursor, start.TEBulinek

	# Dla menu głównego.
	else if window.scene == 1
		# Aktualizujemy status hoveru dla strzałki przy logu.
		menu.Logo.Base.hover = collision cursor, menu.Logo.Base

		# Aktualizujemy status hoveru dla przycisków głównej
		# części menu głównego.
		menu.Button.Start.hover = collision cursor, menu.Button.Start
		menu.Button.Settings.hover = collision cursor, menu.Button.Settings
		menu.Button.About.hover = collision cursor, menu.Button.About

		# Aktualizujemy status hoveru dla przycisku GitHuba.
		menu.GitHub.hover = collision cursor, menu.GitHub

		# Aktualizujemy status hoveru dla kolizji schowka.
		menu.ClipboardBar.hover = collision cursor, menu.ClipboardBar

# Wbudowana funkcja, zezwalająca nam na reackję na kliknięcie myszką.
window.addEventListener "click", (event) ->
	# Dla sceny startowej.
	if window.scene == 0
		# Ustawiamy status animacji startowej na status kolizji
		# kursora myszy z TEBulinkiem.
		# Kliknięcie przy kolizji z kursorem oznacza, że kliknęliśmy na
		# ten konkretny obiekt, co pozwala nam na prawidłową reackję.
		start.animation = collision cursor, start.TEBulinek

	# Dla menu głównego.
	else if window.scene == 1
		if collision cursor, menu.GitHub
			# Przenosimy do nowej karty przy kliknięciu w logo GitHuba.
			window.open(
				"https://github.com/ciupagacz/TEBowo/tree/unstable",
				"_blank"
			).focus()

		else if collision cursor, menu.Logo.Base
			# Przenosimy do nowej karty przy kliknięciu w strzałkę.
			window.open(
				"https://teb.pl",
				"_blank"
			).focus();

		else if collision cursor, menu.Button.Settings
			# Zmieniamy sekcję schowka przy kliknięciu w ustawienia.
			menu.Section.current = 1

			# Włączamy animację zmiany schowka.
			if !menu.clipActive
				menu.clipChange = true

		else if collision cursor, menu.Button.About
			# Zmieniamy sekcję schowka przy kliknięciu w informacje.
			menu.Section.current = 2

			# Włączamy animację zmiany schowka.
			if !menu.clipActive
				menu.clipChange = true

		# Ustawiamy status animacji schowka na status kolizji
		# kursora myszy z kolizją schowka.
		menu.clipChange = collision cursor, menu.ClipboardBar

# Wbudowana funkcja, zezwalająca nam na reackję na kliknięcie klawisza.
window.addEventListener "keyup", (event) ->
	# Dla sceny startowej.
	if scene == 0
		# Ustawiamy status animacji startowej na obecny status
		# kliknięcia klawisza Enter.
		start.animation = (event.key == "Enter")
