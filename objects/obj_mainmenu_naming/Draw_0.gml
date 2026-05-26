draw_set_font(fnt_overworld)
draw_set_color(c_white)

switch (stage) {
	case 0:
		draw_set_halign(fa_center)
		draw_text(160, 30, "Name the fallen human.")
		draw_set_halign(fa_left)
		draw_text(140, 55, name)

		for (var i = 0; i < 26; i++) {
			draw_set_color(cursor[0] == i ? c_yellow : c_white)
			draw_text(60 + ((i % width) * 32), 75 + (floor(i / width) * 14), chars[i])
		}

		for (var i = 0; i < 26; i++) {
			draw_set_color(cursor[0] == i + 28 ? c_yellow : c_white)
			draw_text(60 + ((i % width) * 32), 135 + (floor(i / width) * 14), chars[i + 28])
		}

		draw_set_color(cursor[0] == 56 ? c_yellow : c_white)
		draw_text(60, 200, "Quit")

		draw_set_color(cursor[0] == 58 ? c_yellow : c_white)
		draw_text(120, 200, "Backspace")

		draw_set_color(cursor[0] == 61 ? c_yellow : c_white)
		draw_text(220, 200, "Done")
	break
	
	case 1:
		draw_set_halign(fa_center)
		draw_text(160, 30, "Choose this name?")
		
		draw_text_transformed(160, 120, name, 2, 2, 0)
		
		draw_set_color(cursor[1] == 0 ? c_yellow : c_white)
		draw_text(80, 200, "No")
		draw_set_color(cursor[1] == 1 ? c_yellow : c_white)
		draw_text(240, 200, "Yes")
		draw_set_halign(fa_left)
	break
}