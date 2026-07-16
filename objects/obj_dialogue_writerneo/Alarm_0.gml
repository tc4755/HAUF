var delay = typespeed // how much to wait for next blip

while (skips > 0) {
	var char = string_char_at(msg, ++progress)
	
	var tag = dialogue_tagcheck(msg, progress)
	if (tag != false) {
		progress += string_length(tag) + 1
		var args = string_split(tag, " ")
		
		switch (args[0]) {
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
					tx = 58 * ((global.battlestate != BattleState.Outside) + 1)
					var facesprite = asset_get_index("spr_face_" + args[1])
					if (facesprite != -1 and asset_get_type(facesprite) == asset_sprite)
						face = asset_get_index("spr_face_" + args[1])
				}
			break
			
			case "typer":
				if (array_length(args) >= 1)
					typer = global.typercode[$ args[1]] ?? 0
				else
					typer = 0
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
	
	if (char == "^") {
		char = string_char_at(msg, ++progress)
		if (char != "0") {
			delay = real(char) * 10
		}
		usetalksound = false
	}
	
	skips -= 1
}
skips = 1 // reset skips


// move on to next blip, or finish typing
if (progress >= string_length(msg))
	done = true
else
	alarm[0] = delay