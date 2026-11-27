/// @desc ui grid

var oldc = cursor
var oldpage = page

if (obj_input.pressup) {
	var did = false
	for (var i = cursor - 2; (i >= 0) and !did; i -= 2)
		if (choices[page][i]) {
			cursor = i
			did = true
		}
	if (!did) {
		for (var i = (floor((array_length(choices[page]) - 1) / 2) * 2) + cursor % 2; i >= 0; i -= 2)
			if (choices[page][i]) {
				cursor = i
				break
			}
	}
}
if (obj_input.pressdown) {
	var did = false
	for (var i = cursor + 2; (i < array_length(choices[page])) and !did; i += 2)
		if (choices[page][i]) {
			cursor = i
			did = true
		}
	if (!did) {
		for (var i = cursor % 2; i < array_length(choices[page]); i += 2)
			if (choices[page][i]) {
				cursor = i
				break
			}
	}
}

if (obj_input.pressleft) {
	if (cursor % 2 == 1 and cursor - 1 >= 0 and choices[page][cursor - 1])
		cursor -= 1
	else if (cursor % 2 == 0 and cursor + 1 < array_length(choices[page])) {
		if (page > 0) {
			page -= 1
			if (!choices[page][cursor + 1])
				for (var i = (floor((array_length(choices[page]) - 1) / 2) * 2) + cursor % 2; i >= 0; i -= 2)
					if (choices[page][i + 1]) {
						cursor = i
						break
					}
		}
		if (choices[page][cursor + 1])
			cursor += 1
	}
}
if (obj_input.pressright) {
	if (cursor % 2 == 0 and cursor + 1 < array_length(choices[page]) and choices[page][cursor + 1])
		cursor += 1
	else if (cursor % 2 == 1 and cursor - 1 >= 0) {
		if (page < maxpage) {
			page += 1
			if (!choices[page][cursor - 1])
				for (var i = cursor % 2; i < array_length(choices[page]); i += 2)
					if (choices[page][i - 1]) {
						cursor = i
						break
					}
		}
		if (choices[page][cursor - 1])
			cursor -= 1
	}
}

if (oldpage != page)
	event_user(0)

if (oldc != cursor)
	audio_play_sound(snd_menumove, 1, false)

cursorx = (cursor % 2)
cursory = floor(cursor / 2)

if (global.battlestate == BattleState.ActSelect)
	uigridright = 260
else if (global.battlestate == BattleState.ItemSelect)
	uigridright = 248

if (!transitioning) {
	obj_battle_soul.visible = true
	obj_battle_soul.x = global.boxsize.x1 + 35 + ((cursor % 2) * uigridright)
	obj_battle_soul.y = global.boxsize.y1 + 31 + (floor(cursor / 2) * 32)
}