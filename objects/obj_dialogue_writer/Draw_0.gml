var vx = camera_get_view_x(view_camera[0])
var vy = camera_get_view_y(view_camera[0])

var b = (global.battlestate != BattleState.Outside) + 1
if (face != noone)
	draw_sprite_ext(face, done ? 0 : frame / 4, x + vx + (20 * b), y + vy + (24 * b), b, b, 0, c_white, 1)

var text_x = x + offset_x
var text_y = y + offset_y

// formatting
var text_color = basecolor
var _shake = shake
var _wave = wave
var _rainbow = -1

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
			case "&":
				draw_char = "&"
			break
			
			case "clr":
				text_color = global.textcolor[$ args[1]] ?? basecolor
			break
			
			case "shake":
				if (array_length(args) > 1)
					_shake = string_digits(args[1])
				else
					_shake = shake
			break
			
			case "wave":
				if (array_length(args) > 1)
					_wave = real(args[1])
				else
					_wave = wave
			break
			
			case "rainbow":
				if (array_length(args) > 1)
					_rainbow = string_digits(args[1])
				else
					_rainbow = -1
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
		var ch_x = round(random(_shake)) - _shake / 2
		var ch_y = round(random(_shake)) - _shake / 2
		
		if (_wave != 0) {
			var wavedir = (i * 30) + (frame * wavespeed)
			ch_x += lengthdir_x(_wave, wavedir)
			ch_y += lengthdir_y(_wave, wavedir)
		}
		
		if (_rainbow == -1)
			draw_set_colour(text_color)
		else
			draw_set_colour(make_colour_hsv(((i * 5) + frame * 2) % 256, 255 - _rainbow, 255))
		
		draw_set_font(font)
		draw_text_transformed(text_x + vx + ch_x, text_y + vy + ch_y, draw_char, 1, 1, 0)
		
		text_x += spacingx
	}
}

frame++