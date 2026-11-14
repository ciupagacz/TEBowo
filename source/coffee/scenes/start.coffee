init = false
hiding = false
animationTimer = 0

window.startHandler = () ->
	if !init
		initialize()
		init = true

	render()
	handle()

initialize = () ->
	window.start.background[0].x = 0
	window.start.background[0].y = 0
	window.start.background[1].x = -960
	window.start.background[1].y = 0
	window.start.background[2].x = 0
	window.start.background[2].y = 540
	window.start.background[3].x = -960
	window.start.background[3].y = 540

render = () ->
	for cur in window.start.background
		if !window.start.animation
			window.render cur, window.start.backgroundColor[0]
		else if animationTimer < 25
			window.render cur, window.start.backgroundColor[1]
		else window.render cur, window.start.backgroundColor[2]

		window.render cur, window.start.backgroundSrc

	if !window.start.animation
		window.render window.start.TEBulinek, window.start.TEBulinekSrc[0]
		window.render window.start.clap, window.start.clapSrc[0]
		window.render window.start.pressText, window.white
	else
		if animationTimer < 5
			window.render window.start.TEBulinek, window.start.TEBulinekSrc[1]
			window.render window.start.clap, window.start.clapSrc[1]
		else if animationTimer < 25
			window.render window.start.TEBulinek, window.start.TEBulinekSrc[0]
			window.render window.start.clap, window.start.clapSrc[0]
		else if animationTimer < 30
			window.render window.start.TEBulinek, window.start.TEBulinekSrc[1]
			window.render window.start.clap, window.start.clapSrc[1]
		else if animationTimer < 50
			window.render window.start.TEBulinek, window.start.TEBulinekSrc[0]
			window.render window.start.clap, window.start.clapSrc[0]
		else window.scene = 1

handle = () ->
	if !window.start.animation
		textHandler()

		if window.start.TEBulinek.hover
			document.body.style.cursor = "pointer"
		else document.body.style.cursor = "auto"

	else
		if !animationTimer
			document.body.style.cursor = "wait"
			window.start.sound.play()

		animationTimer++

	backgroundHandler()

textHandler = () ->
	if !hiding
		window.start.pressText.alpha += 2
	else window.start.pressText.alpha -= 2

	if window.start.pressText.alpha >= 100 || window.start.pressText.alpha < 50
		hiding = !hiding

backgroundHandler = () ->
	for cur in window.start.background
		cur.x += 1.6
		cur.y -= 0.9

	if window.start.background[3].x > 0
		initialize()
