var delay = typespeed // how much to wait for next blip
var usetalksound = false

// while loop, so i can advance through multiple characters per alarm
while (skips > 0 and progress < string_length(msg)) {
	var char = string_char_at(msg, ++progress)
	
	var tag = dialogue_tagcheck(msg, progress)
	if (tag != false) {
		progress += string_length(tag) + 1
		var args = string_split(tag, " ")
		skips++
		
		switch (args[0]) {
			case "":
			case "^":
			case "&":
			case "icon":
				skips--
			break
			
			case "choice":
				confirmable = false
				progress = string_length(msg)
				with (instance_create_depth(x + offset_x, y + offset_y, depth - 1, obj_dialogue_choicer)) {
					spacingx = other.spacingx
					spacingy = other.spacingy
				}
			break
			
			case "face":
				if (array_length(args) == 1) {
					offset_x = 0
					face = noone
				} else {
					offset_x = 58 * ((global.battlestate != BattleState.Outside) + 1)
					var facesprite = asset_get_index("spr_face_" + args[1])
					if (facesprite != -1 and asset_get_type(facesprite) == asset_sprite)
						face = asset_get_index("spr_face_" + args[1])
				}
			break
			
			case "typer":
				typer = global.typercode[$ args[1]] ?? 0
				dialogue_typersetup(typer)
			break
			
			case "skip":
				event_user(0)
			break
			
			case "toggleskip":
				skippable = !skippable
			break
			
			// type multiple characters at once
			// arg 1: how many characters to type
			case "addskips":
				skips += string_digits(args[1])
			break
			
			case "sound":
				var sound = global.textsfx[$ args[1]] ?? noone
			break
			
			case "shop_emo":
				var _emotion = args[1]
				with (obj_shopkeeper__base) {
					if (variable_struct_exists(emotion, _emotion))
						sprite_index = emotion[$ _emotion]
				}
			break
		}
	}
	else if (char == "^") {
		char = string_char_at(msg, ++progress)
		if (char != "0") {
			delay = real(char) * 10
		}
	}
	else {
		usetalksound = true
	}
	
	skips -= 1
}
skips = 1 // reset skips

if (usetalksound) {
	if (array_length(sounds) != 0 and string_char_at(msg, progress) != " ") {
		for (var i = 0; i < array_length(sounds); i++)
			audio_stop_sound(sounds[i])
		audio_play_sound(sounds[irandom(array_length(sounds) - 1)], 1, false)
	}
}

// move on to next blip, or finish typing
if (progress >= string_length(msg))
	done = true
else
	alarm[0] = delay