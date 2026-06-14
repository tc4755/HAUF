draw_self()

if (showtip) {
	draw_set_font(fnt_crypt)
	draw_set_colour(c_gray)
	draw_set_halign(fa_center)
	draw_text(163, 180, $"[PRESS {input_controlname("confirm")} OR ENTER]")
	draw_set_halign(fa_left)
}