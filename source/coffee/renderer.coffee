# Canvas, który deklarujemy w HTML; Całe renderowanie odbywa się na nim.
# Na początku dostosowywujemy jego pozycję, skalę i stylowanie.
# Później używany jest tylko i wyłącznie do renderowania obiektów.
# Domyślna rozdzielczość canvasu wynosi 960 x 540.
renderer = document.getElementById "renderer"

# Konfigurujemy context na podstawie canvasu.
# Chcemy zoptymalizować przeglądarkę pod kątem naszej gry.
context = renderer.getContext "2d",
	alpha: false

	willReadFrequently: true
	powerPreference: "high-performance"

# Zmienne prywante, które pomagają nam w ograniczeniu k/s.
_elapsed = 0
_start = 0
_last = 0

# Oczekiwany limit k/s.
_frameLimit = 60
# Zmienne prywante określające obecną liczbę k/s.
_frameCount = 0
_frameCurrent = 0

# Prywatny zapis poprzedniego rozmiaru canvasu.
# Za ich pomocą poprawiamy skalę po zmianie rozdzielczości.
_lastWidth = 0
_lastHeight = 0

# Globalna skala okna odnosząca się do domyślnej rozdzielczości.
(->@)().scaleX = 0
(->@)().scaleY = 0
# Globalny offset canvasu od lewego-górnego rogu okna.
# Umożliwia nam to obliczenie prawidłowej pozycji kursora myszy.
(->@)().offsetX = 0
(->@)().offsetY = 0

# Prywatna skala okna i jej zapis.
_scale = 1.00
_lastScale = 1.00

# render() o.o
#
# Parametry:
# object - Obiekt, z którego sprawdzamy i pobieramy parametry;
# może być zarówno tekstem jak i zwykłym obiektem.
# fill - Wypełnienie, którego typ stwierdzamy z parametrów;
# może być zarówno kolorem jak i teksturą.
#
# Opis:
# Funkcja ta służy do rysowania obiektów na canvasie. Na początku
# ustawiamy przezroczystość, jakiej ma używać context i którą pobieramy
# z object. Następnie za pomocą parametru value określamy, czy object
# jest tekstem, czy zwykłym obiektem. Dodatkowo, gdy podano jako
# parametr zwykły obiekt, sprawdzane jest, czy fill jest teksturą, czy
# też kolorem. Na końcu object jest rysowany przez context za pomocą
# fill w zależności od ustawionych parametrów.
(->@)().render = (object, fill) ->
	# Ustawiamy przezroczystość, która będzie używana przez context.
	context.globalAlpha = object.alpha / 100;

	# Sprawdzamy, czy object jest tekstem.
	if object.value == undefined
		# Sprawdzamy, czy fill jest kolorem.
		if fill.r == undefined
			if !object.rotation
				# Rysujemy obiekt bez rotacji.
				context.drawImage fill,
					object.x, object.y,
					object.width, object.height
			else
				# Rysujemy obiekt z rotacją.
				context.save()

				# Obliczamy nowe parametry obiektu.
				context.translate object.x + object.width / 2,
					object.y + object.height / 2
				context.rotate object.rotation * Math.PI / 180

				# Rysujemy obrócony obiekt na ekranie.
				context.drawImage fill,
					-object.width / 2, -object.height / 2,
					object.width, object.height

				# Przywracamy context do wcześniejszego stanu.
				context.restore()
		else
			# Ustalamy kolor dla contextu.
			context.fillStyle =
				"rgb(" + fill.r + "," + fill.g + "," + fill.b + ")"

			# Rysujemy obiekt podanym wcześniej kolorem.
			context.fillRect object.x, object.y,
				object.width, object.height
	else
		# Dostosowywujemy context pod naszą czcionkę i kolor.
		context.fillStyle = "rgb(" + fill.r + "," + fill.g + "," + fill.b + ")"
		context.font = object.size + "px comicSans"

		# Sprawdzamy, czy powinna zostać narysowana linia podkreślająca tekst.
		if !object.underline
			# Dzielimy tekst na linie i rysujemy je.
			object.value.split("\n").forEach (line, cur) ->
				context.fillText line,
					object.x, object.y + (cur * object.size), 960
		else
			# Dzielimy tekst na linie i rysujemy je.
			object.value.split("\n").forEach (line, cur) ->
				# Tworzymy lokalną zmienną, którą używamy do obliczenia
				# pozycji linii podkreślającej.
				_correctY = object.y + (cur * object.size)
				# Rysujemy tekst na ekranie.
				context.fillText line, object.x, _correctY, 960

				# Rozpoczynamy konfigurację linii.
				context.beginPath()

				# Ustalamy właściwości linii.
				context.strokeStyle = context.fillStyle
				context.lineWidth = 2

				# Ustawiamy pozycję i rysujemy linię.
				context.moveTo object.x, _correctY + 8
				context.lineTo object.x + context.measureText(line).width,
					_correctY + 8

				# Kończymy ten syf.
				context.stroke()

# collision() o.o
#
# Parametry:
# objectA - Pierwszy sprawdzany obiekt.
# objectB - Drugi sprawdzany obiekt.
#
# Opis:
# Funkcja ta służy do sprawdzania prostej prostokątnej kolizji
# między dwoma podanymi obiektami.
#
# Zwraca:
# true / false w zależności od statusu kolizji.
(->@)().collision = (objectA, objectB) ->
	objectA.x < objectB.x + objectB.width &&
	objectA.x + objectA.width > objectB.x &&
	objectA.y < objectB.y + objectB.height &&
	objectA.y + objectA.height > objectB.y

# Funkcja prywatna konfigurująca renderer w zależności od rozdzielczości.
# Ustala ona również wartości innych zmiennych prywatnych i globalnych.
# Uruchamiana jest na początku programu oraz przy zmianie rozdzielczości.
_setup = () ->
	# Sprawdzamy, czy dla obecnego okna pasuje ratio 16:9, czy 9:16.
	if window.innerWidth / 16 > window.innerHeight / 9
		# Obliczamy nowy rozmiar renderer.
		renderer.width = 16 * Math.floor window.innerHeight / 9
		renderer.height = window.innerHeight

		# Zaokrąglamy rozmiar renderer do 20 px.
		renderer.width -= renderer.width % 20
		renderer.height -= renderer.height % 20

		# Tworzymy prywatną zmienną, na podstawie której określamy
		# rozmiar obramowania.
		_border = Math.floor (8 * window.innerWidth) / 960

		# Ustalamy resztę stylowania canvasu.
		renderer.style.borderTop = 0
		renderer.style.borderBottom = 0
		renderer.style.borderLeft = _border + "px solid white"
		renderer.style.borderRight = renderer.style.borderLeft
	else
		# Obliczamy nowy rozmiar renderer.
		renderer.width = window.innerWidth
		renderer.height = 9 * Math.floor window.innerWidth / 16

		# Zaokrąglamy rozmiar renderer do 20 px.
		renderer.width -= renderer.width % 20
		renderer.height -= renderer.height % 20

		# Tworzymy prywatną zmienną, na podstawie której określamy
		# rozmiar obramowania.
		_border = Math.floor (8 * window.innerHeight) / 540

		# Ustalamy resztę stylowania canvasu.
		renderer.style.borderLeft = 0
		renderer.style.borderRight = 0
		renderer.style.borderTop = _border + "px solid white"
		renderer.style.borderBottom = renderer.style.borderTop

	# Nadpisujemy stylowanie rozmiaru canvasu.
	renderer.style.width = renderer.width + "px"
	renderer.style.height = renderer.height + "px"

	# Obliczamy publiczną skalę.
	(->@)().scaleX = renderer.width / 960
	(->@)().scaleY = renderer.height / 540

	# Obliczamy publiczną wartość odchylenia canvasu od lewego-górnego rogu.
	(->@)().offsetX =
		Math.floor ((window.innerWidth - renderer.width) / 2) / (->@)().scaleX
	(->@)().offsetY =
		Math.floor ((window.innerHeight - renderer.height) / 2) / (->@)().scaleY

	# Ustawiamy domyślny rozmiar renderer.
	renderer.width = 960
	renderer.height = 540

	# Wyłączamy rozmazywanie tekstur.
	context.imageSmoothingEnabled = false

	# Nadpisujemy zapis wartości szerokości i wysokości okna.
	_lastWidth = window.innerWidth
	_lastHeight = window.innerHeight

	# Nadpisujemy starą oraz obliczamy nową prywatną skalę.
	_lastScale = _scale
	_scale = renderer.width / 1280

# Prywatna funkcja, która ma za zadanie zmierzyć obecny czas przed przejściem
# do funkcji _refresh().
_start = () ->
	_last = window.performance.now()
	_start = _last

	# Przekierowanie do prywatnej funkcji aktualizacji programu
	_refresh()

# Funckja aktualizująca okno i ograniczająca jego k/s.
# Wywoływana jest przez prywatną funkcję _start().
# Używa zmiennych prywatnych i funkcji wbudowanych w celu
# obliczenia i ograniczenia klatek renderowanych przez przeglądarkę.
_refresh = (cur) ->
	requestAnimationFrame _refresh

	# Oblicz różnicę czasu i zapisz ją do zmiennej lokalnej.
	_elapsed = cur - _last

	# Sprawdzamy, czy upłynęła sekunda od ostatniej aktualizacji.
	if _elapsed > 1000 / _frameLimit
		# Obliczamy nową wartość prywatnego _last.
		_last = cur - (_elapsed % (1000 / _frameLimit))

		# Zwiększamy licznik k/s.
		_frameCount++
		# Obliczamy obecną liczbę k/s.
		_frameCurrent = Math.round 1000 / ((cur - _start) / _frameCount)

		# Wywołujemy prywatną funkcję, która aktualizuje resztę gry.
		_handle()

		# Resetujemy prywatną liczbę k/s.
		_frameCount = 0;
		# Zmieniamy czas prywatnego _start na wartość lokalnego cur.
		_start = cur;

# Inicjalizujemy canvas i rozpoczynamy pętlę gry.
_setup()
_start();

# Prywatna funckja, która wywołuje globalne funkcje z innych skryptów
# i utrzymuje główną pętlę gry.
# Sprawdza również, czy nie doszło do zmiany wielkości okna gry.
_handle = () ->
	# Wywołujemy ponownie funkcję _setup() w przypadku, gdy została
	# zmieniona rozdzielczość okna.
	if _lastWidth != window.innerWidth or _lastHeight != window.innerHeight
		_setup()

	# Wywołujemy funkcję w zależności od sceny.
	if window.scene == 0
		# Scena startowa.
		startScene()
	else if window.scene == 1
		# Menu główne.
		menuScene()

	# Rysujemy tekst załączony do wersji niestabilnej.
	render BuildText, White
