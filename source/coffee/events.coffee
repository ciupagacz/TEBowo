window.addEventListener "mousemove", (event) ->
	window.cursor.x = (event.clientX / window.scaleX) - window.offsetX
	window.cursor.y = (event.clientY / window.scaleY) - window.offsetY

	if scene == 0
		if !window.start.animation
			if window.collision window.cursor, window.start.TEBulinek
				window.start.TEBulinek.hover = true
			else window.start.TEBulinek.hover = false

	else if scene == 1
		if window.collision window.cursor, window.menu.logo.base
			window.menu.logo.base.hover = true
		else window.menu.logo.base.hover = false

		if window.collision window.cursor, window.menu.button.start
			window.menu.button.start.hover = true
		else window.menu.button.start.hover = false

		if window.collision window.cursor, window.menu.button.settings
			window.menu.button.settings.hover = true
		else window.menu.button.settings.hover = false

		if window.collision window.cursor, window.menu.button.about
			window.menu.button.about.hover = true
		else window.menu.button.about.hover = false

		if window.collision window.cursor, window.menu.github
			window.menu.github.hover = true
		else window.menu.github.hover = false

		if window.collision window.cursor, window.menu.clipboardBar
			window.menu.clipboardBar.hover = true
		else window.menu.clipboardBar.hover = false

window.addEventListener "click", (event) ->
	if scene == 0
		if window.collision window.cursor, window.start.TEBulinek
			window.start.animation = true
	else if scene == 1
		if window.collision window.cursor, window.menu.github
			window.open("https://github.com/ciupagacz/TEBowo/tree/unstable", "_blank").focus();

		else if window.collision window.cursor, window.menu.logo.base
			window.open("https://teb.pl", "_blank").focus();

		else if window.collision window.cursor, window.menu.button.settings
			window.menu.sections.current = 1

			if !window.menu.clipActive
				window.menu.clipChange = true

		else if window.collision window.cursor, window.menu.button.about
			window.menu.sections.current = 2

			if !window.menu.clipActive
				window.menu.clipChange = true

		else if window.collision window.cursor, window.menu.clipboardBar
			window.menu.clipChange = true

window.addEventListener "keyup", (event) ->
	if event.key == "Enter"
		window.start.animation = true
