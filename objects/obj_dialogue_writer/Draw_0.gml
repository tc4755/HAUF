textcolor = basecolor

var vx = camera_get_view_x(view_camera[0])
var vy = camera_get_view_y(view_camera[0])

var b = (global.battlestate != BattleState.Outside) + 1
if (face != noone)
	draw_sprite_ext(face, done ? 0 : frame / 4, x + vx + (20 * b), y + vy + (24 * b), b, b, 0, c_white, 1)

var myx = x + tx
var myy = y + ty
	
for (var i = 1; i <= progress; i++) {
	var char = string_char_at(msg, i)
	var myletter = ""
		
	switch (char) {
		case "\\":
			i++
			char = string_char_at(msg, i)
			
			switch (char) {
				case "c":
					i++
					textcolor = global.textcolor[$ string_char_at(msg, i)] ?? basecolor
				break
				
				case "i":
					dialogue_drawicon(string_copy(msg, i + 1, 3), myx + vx, myy + vy)
					myx += spacingx
					i += 3
				break
				
				case "F":
				case "T":
				case "s":
					i += 2
				break
				
				case "S":
					i++
				break
			}
		break
		
		case "\n":
		case "&":
			myx = x + tx
			myy += spacingy
		break
		
		case "^":
			i++
		
		case "%":
		break
		
		default:
			char = string_char_at(msg, i)
		
			var offx = round(random(shake)) - shake / 2
			var offy = round(random(shake)) - shake / 2
			
			if (wave != 0) {
				var wavedir = (i + frame) * wavespeed
				offx += lengthdir_x(wave, wavedir)
				offy += lengthdir_y(wave, wavedir)
			}
		
			draw_set_colour(textcolor)
			draw_set_font(font)
			draw_text_transformed(myx + vx + offx, myy + vy + offy, char, 1, 1, 0)
		
			myx += spacingx
	}
}
frame++