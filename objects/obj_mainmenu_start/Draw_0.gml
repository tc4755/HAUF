if (!active) exit

#region draw friends
	draw_sprite(spr_flowey, 0, 80, 200)
	draw_set_font(fnt_overworld)
	draw_set_colour(c_gray)
	draw_text_transformed(100, 162, "(Pro Tip)", 0.5, 0.5, 0)
	draw_text(100, 170, "Face the sun and\nrun into the\nfriendliness pellets")
#endregion

#region draw save data
	draw_set_font(fnt_overworld)
	draw_set_halign(fa_left)
	draw_set_color(c_white)
	
	draw_text(70, 62, data.name)
	var lvtx = string("LV {0}", data.lv)
	var timew = string_width(timetx)
	var lvx = round((160) + (string_width(data.name) / 2) - (timew / 2))
	
	draw_set_halign(fa_center)
	draw_text(lvx, 62, lvtx)
	draw_set_halign(fa_left)
	draw_text(250 - timew, 62, timetx)
	
	draw_text(70, 80, data.roomname)
#endregion

#region draw options
	draw_set_color(menui == 0 ? c_yellow : c_white)
	draw_text(85, 105, "Continue")
	draw_set_color(menui == 1 ? c_yellow : c_white)
	draw_text(195, 105, "Reset")
	draw_set_color(menui == 2 ? c_yellow : c_white)
	draw_set_halign(fa_center)
	draw_text(160, 125, "Settings")
#endregion

draw_set_colour(c_gray)
draw_set_font(fnt_crypt)
draw_set_halign(fa_center)
draw_text(160, 229, $"HAUF v{GM_version} by tc4755 - UNDERTALE by Toby Fox")
draw_set_halign(fa_left)