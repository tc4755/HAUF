/// @desc typewriter

var delay = typespeed
var usetalksound = true

while (skips > 0) {
	var oldprog = progress
	var char = string_char_at(msg, ++progress)
	show_debug_message(char)
	switch (char) {
		case "^": // delay
			char = string_char_at(msg, ++progress)
			if (char != "0") {
				delay = real(char) * 10
			}
			usetalksound = false
		break
	
		case "\\":
			usetalksound = false
			switch (string_char_at(msg, ++progress)) {
				// color
				case "c":
					progress += 2
				break
				
				// icon
				case "i":
					progress += 4
				break
				
				// choicer
				case "?":
					confirmable = false
					progress = string_length(msg)
					with (instance_create_depth(x + tx, y + ty, depth - 1, obj_dialogue_choicer)) {
						spacingx = other.spacingx
						spacingy = other.spacingy
					}
				break
				
				// face
				case "F":
					if (string_char_at(msg, ++progress) == "0") {
						tx = 0
						face = noone
					} else {
						tx = 58 * ((global.battlestate != BattleState.Outside) + 1)
						//face = global.facecode[$ string_copy(msg, progress, 2)] ?? noone
						var facesprite = asset_get_index("spr_face_" + string_copy(msg, progress, 2))
						if (asset_get_type(facesprite) == asset_sprite)
							face = facesprite
						else
							face = noone
					}
					progress++
				break
				
				// typer
				case "T":
					typer = global.typercode[$ string_copy(msg, ++progress, 2)] ?? 0
					dialogue_typersetup(typer)
					progress++
				break
				
				// play sound
				case "s":
					var sound = global.textsfx[$ string_copy(msg, ++progress, 2)] ?? noone
					audio_play_sound(sound, 1, false)
					progress++
				break
				
				// shopkeeper emotion
				case "S":
					var _emotion = string_char_at(msg, ++progress)
					with (obj_shopkeeper__base) {
						if (variable_struct_exists(emotion, _emotion))
							sprite_index = emotion[$ _emotion]
					}
				break
			}
		break
	
		case "%": // skip
			char = string_char_at(msg, ++progress)
			if (char = "%") {
				event_user(0)
				exit
			} else
				skippable = !skippable
		break
	}
	
	skips -= progress - oldprog
}
skips = 1

if (usetalksound) {
	if (array_length(sounds) != 0 and string_char_at(msg, progress) != " ") {
		for (var i = 0; i < array_length(sounds); i++)
			audio_stop_sound(sounds[i])
		audio_play_sound(sounds[irandom(array_length(sounds) - 1)], 1, false)
	}
}

if (progress >= string_length(msg))
	done = true
else
	alarm[0] = delay