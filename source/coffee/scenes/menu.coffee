init = false

window.menuHandler = () ->
	if !init
		initialize()
		init = true

	renderBackground()
	renderMain()
	renderClipboard()

	handle()
	handleBackground()
	handleMain()
	handleClipboard()

initialize = () ->
	document.body.style.cursor = "auto"

	window.menu.background[0].x = 0
	window.menu.background[0].y = 0
	window.menu.background[1].x = 0
	window.menu.background[1].y = 540
	window.menu.background[2].x = 960
	window.menu.background[2].y = 0
	window.menu.background[3].x = 960
	window.menu.background[3].y = 540
	window.menu.background[4].x = 1920
	window.menu.background[4].y = 0
	window.menu.background[5].x = 1920
	window.menu.background[5].y = 540

renderBackground = () ->
	if window.menu.background[0].x > -960
		window.render window.menu.background[0], window.menu.backgroundSrc
		window.render window.menu.background[1], window.menu.backgroundSrc
		window.render window.menu.background[2], window.menu.backgroundSrc
		window.render window.menu.background[3], window.menu.backgroundSrc
	else
		window.render window.menu.background[2], window.menu.backgroundSrc
		window.render window.menu.background[3], window.menu.backgroundSrc
		window.render window.menu.background[4], window.menu.backgroundSrc
		window.render window.menu.background[5], window.menu.backgroundSrc

renderMain = () ->
	window.render window.menu.gradient, window.menu.gradientSrc

	window.render window.menu.logo.shadow, window.menu.logoSrc.shadow
	if !window.menu.logo.base.hover
		window.render window.menu.logo.base, window.menu.logoSrc.baseOff
	else
		window.render window.menu.logo.base, window.menu.logoSrc.baseOn
	window.render window.menu.logo.text, window.white

	if !window.menu.button.start.hover
		window.render window.menu.button.start, window.menu.buttonSrc.startOff
	else window.render window.menu.button.start, window.menu.buttonSrc.startOn
	window.render window.menu.buttonText.start, window.white

	if !window.menu.button.settings.hover
		window.render window.menu.button.settings, window.menu.buttonSrc.settingsOff
	else window.render window.menu.button.settings, window.menu.buttonSrc.settingsOn
	window.render window.menu.buttonText.settings, window.white

	if !window.menu.button.about.hover
		window.render window.menu.button.about, window.menu.buttonSrc.aboutOff
	else window.render window.menu.button.about, window.menu.buttonSrc.aboutOn
	window.render window.menu.buttonText.about, window.white

	window.render window.menu.github, window.menu.githubSrc
	window.render window.menu.versionText, window.white

renderClipboard = () ->
	window.render window.menu.clipboard, window.menu.clipboardSrc

	if window.menu.sections.current == 0
		window.render window.menu.sections.default.text, window.black
	else if window.menu.sections.current == 1
		window.render window.menu.sections.settings.text, window.black
	else
		window.render window.menu.sections.about.text, window.black

handle = () ->
	if window.menu.clipboardBar.hover && window.menu.clipChange
		window.menu.clipboardBar.hover = false

	if(
		window.menu.logo.base.hover ||

		window.menu.button.start.hover ||
		window.menu.button.settings.hover ||
		window.menu.button.about.hover ||

		window.menu.github.hover ||

		window.menu.clipboardBar.hover
	)
		document.body.style.cursor = "pointer"
	else document.body.style.cursor = "auto"

handleBackground = () ->
	for cur in window.menu.background
		if window.menu.background[0].x > -960
			cur.x -= 1.6
			cur.y -= 0.9
		else if window.menu.background[2].x > -960
			cur.x -= 1.6
			cur.y += 0.9
		else
			window.menu.background[0].x = 0
			window.menu.background[0].y = 0
			window.menu.background[1].x = 0
			window.menu.background[1].y = 540
			window.menu.background[2].x = 960
			window.menu.background[2].y = 0
			window.menu.background[3].x = 960
			window.menu.background[3].y = 540
			window.menu.background[4].x = 1920
			window.menu.background[4].y = 0
			window.menu.background[5].x = 1920
			window.menu.background[5].y = 540

			break

handleMain = () ->
	window.menu.logo.base.rotation += 0.5
	if window.menu.logo.base.rotation >= 360
		window.menu.logo.base.rotation = window.menu.logo.base.rotation -= 360
	window.menu.logo.shadow.rotation = window.menu.logo.base.rotation

	if window.menu.logo.base.hover
		window.menu.logo.text.alpha = 50
	else window.menu.logo.text.alpha = 100

	if window.menu.button.start.hover
		window.menu.buttonText.start.alpha = 50
	else window.menu.buttonText.start.alpha = 100

	if window.menu.button.settings.hover
		window.menu.buttonText.settings.alpha = 50
	else window.menu.buttonText.settings.alpha = 100

	if window.menu.sections.current == 1
		window.menu.buttonText.settings.underline = true
	else window.menu.buttonText.settings.underline = false

	if window.menu.button.about.hover
		window.menu.buttonText.about.alpha = 50
	else window.menu.buttonText.about.alpha = 100

	if window.menu.sections.current == 2
		window.menu.buttonText.about.underline = true
	else window.menu.buttonText.about.underline = false

	if window.menu.github.hover
		window.menu.github.alpha = 50
		window.menu.versionText.alpha = 50
	else
		window.menu.github.alpha = 100
		window.menu.versionText.alpha = 100

clipTimer = 0

handleClipboard = () ->
	if window.menu.clipChange
		if clipTimer < 30
			if !window.menu.clipActive
				window.menu.clipboard.y -= 15
				window.menu.clipboardBar.y -= 15

				window.menu.sections.default.text.y -= 15

				window.menu.sections.settings.text.y -= 15

				window.menu.sections.about.text.y -= 15
			else
				window.menu.clipboard.y += 15
				window.menu.clipboardBar.y += 15

				window.menu.sections.default.text.y += 15

				window.menu.sections.settings.text.y += 15

				window.menu.sections.about.text.y += 15

			clipTimer++
		else
			window.menu.clipChange = false
			window.menu.clipActive = !window.menu.clipActive

			clipTimer = 0
