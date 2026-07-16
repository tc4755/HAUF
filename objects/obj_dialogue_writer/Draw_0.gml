var text_color = basecolor

var vx = camera_get_view_x(view_camera[0])
var vy = camera_get_view_y(view_camera[0])

var text_x = x + offset_x
var text_y = y + offset_y

var b = (global.battlestate != BattleState.Outside) + 1
if (face != noone)
	draw_sprite_ext(face, done ? 0 : frame / 4, x + vx + (20 * b), y + vy + (24 * b), b, b, 0, c_white, 1)

for (var i = 1; i <= progress; i++) {
	var char = string_char_at(msg, i)
	var draw_char = ""
	
	// tag behavior
	var tag = dialogue_tagcheck(msg, i)
	if (tag != false) {
		i += string_length(tag) + 1
		var args = string_split(tag, " ")
		
		switch (args[0]) {
			case "":
				draw_char = "\\"
			break
			
			case "^":
				draw_char = "^"
			break
			
			case "clr":
				text_color = global.textcolor[$ args[1]] ?? basecolor
			break
			
			case "icon":
				dialogue_drawicon(args[1], text_x + vx, text_y + vy)
			break
		}
	}
	// normal character behavior
	else switch (char) {
		case "\n":
		case "&":
			text_x = x + offset_x
			text_y += spacingy
		break
		
		case "^":
			i++
		break
		
		default:
			draw_char = char
	}
	
	if (draw_char != "") {
		var ch_x = round(random(shake)) - shake / 2
		var ch_y = round(random(shake)) - shake / 2
		
		if (wave != 0) {
			var wavedir = (i + frame) * wavespeed
			ch_x += lengthdir_x(wave, wavedir)
			ch_y += lengthdir_y(wave, wavedir)
		}
		
		draw_set_colour(text_color)
		draw_set_font(font)
		draw_text_transformed(text_x + vx + ch_x, text_y + vy + ch_y, draw_char, 1, 1, 0)
		
		text_x += spacingx
	}
}

frame++