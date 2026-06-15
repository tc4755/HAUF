/// @desc ui grid
switch (stage) {
	// type name
	case 0:
		var oldc = cursor[0]
		var oldpage = page

		if (obj_input.pressup) {
			var did = false
			for (var i = cursor[0] - width; (i >= 0) and !did; i -= width)
				if (choices[page][i]) {
					cursor[0] = i
					did = true
				}
			if (!did) {
				if (cursor[0] % width < 2)
					cursor[0] = 56
				else if (cursor[0] % width < 5)
					cursor[0] = 58
				else
					cursor[0] = 61
			}
		}
		if (obj_input.pressdown) {
			var did = false
			for (var i = cursor[0] + width; (i < array_length(choices[page])) and !did; i += width)
				if (choices[page][i]) {
					cursor[0] = i
					did = true
				}
			if (!did) {
				if (cursor[0] % width < 2)
					cursor[0] = 56
				else if (cursor[0] % width < 5)
					cursor[0] = 58
				else
					cursor[0] = 61
			}
		}

		if (obj_input.pressleft) {
			if (cursor[0] < 54) {
				for (var i = cursor[0] - 1; (i >= 0); i -= 1)
					if (choices[page][i]) {
						cursor[0] = i
						break
					}
			} else {
				if (cursor[0] == 61) cursor[0] = 58
				else if (cursor[0] == 58) cursor[0] = 56
				else cursor[0] = 61
			}
		}
		if (obj_input.pressright) {
			if (cursor[0] < 53) {
				for (var i = cursor[0] + 1; (i < array_length(choices[page])); i += 1)
					if (choices[page][i]) {
						cursor[0] = i
						break
					}
			} else if (cursor[0] > 54) {
				if (cursor[0] == 56) cursor[0] = 58
				else if (cursor[0] == 58) cursor[0] = 61
				else cursor[0] = 56
			}
		}
		
		var backspace = false
		
		if (obj_input.confirm) {
			obj_input.confirm = false
			if (cursor[0] < 54) {
				name = string_copy(name, 1, 5) + chars[cursor[0]]
			} else if (cursor[0] == 56) {
				if (instance_exists(obj_mainmenu_start) or instance_exists(obj_mainmenu_instruction)) {
					instance_destroy()
					with (obj_mainmenu_start) active = true
					with (obj_mainmenu_instruction) active = true
				} else {
					game_end()
				}
			} else if (cursor[0] == 58) {
				backspace = true
			} else if (cursor[0] == 61 and name != "") {
				stage = 1
			}
		}
		
		if (obj_input.cancel or backspace)
			if (string_length(name))
				name = string_delete(name, -1, 1)
	break
	
	// do you want this name?
	case 1:
		if (obj_input.pressleft and cursor[1] == 1)
			cursor[1]--
		if (obj_input.pressright and cursor[1] == 0)
			cursor[1]++
		
		if (obj_input.confirm) {
			if (cursor[1] == 0)
				stage = 1
			else if (cursor[1] == 1) {
				save_new(name)
			}
		}
	break
}