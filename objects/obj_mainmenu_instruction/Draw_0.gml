if (!active) exit

draw_set_colour(c_ltgray)
draw_set_font(fnt_overworld)

draw_text(85, origin_y, " --- Instruction ---")

var text_y = tips_y
for (var i = 0; i < array_length(tips); i++) {
	draw_text(85, text_y, tips[i])
	text_y += 18
}

draw_set_colour(option == 0 ? c_yellow : c_white)
draw_text(85, 172, "Begin Game")
draw_set_colour(option == 1 ? c_yellow : c_white)
draw_text(85, 192, "Settings")

draw_set_colour(c_gray)
draw_set_font(fnt_crypt)
draw_set_halign(fa_center)
draw_text(160, 229, $"HAUF v{GM_version} by tc4755 - UNDERTALE by Toby Fox")
draw_set_halign(fa_left)