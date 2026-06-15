if (state != MenuState.None and state != MenuState.Save) {
	var vx = camera_get_view_x(view_camera[0])
	var vy = camera_get_view_y(view_camera[0])
	var statsy = vy + (obj_mainchara.y - 30 - vy < 130 ? 0 : 135)
	
	draw_set_colour(c_white)
	draw_rectangle(vx + 16, vy + 84, vx + 86, vy + 157, false)
	draw_set_colour(c_black)
	draw_rectangle(vx + 19, vy + 87, vx + 83, vy + 154, false)
	
	draw_set_colour(c_white)
	draw_set_font(fnt_overworld)
	
	if (!hasitems) draw_set_colour(c_grey)
	draw_text(vx + 42, vy + 94, "ITEM")
	
	draw_set_colour(c_white)
	draw_text(vx + 42, vy + 112, "STAT")
	
	if (cancell) {
		if (array_length(global.save.cell) == 0) draw_set_colour(c_grey)
		draw_text(vx + 42, vy + 130, "CELL")
	}
	
	draw_set_colour(c_white)
	draw_rectangle(vx + 16, statsy + 26, vx + 86, statsy + 80, false)
	draw_set_colour(c_black)
	draw_rectangle(vx + 19, statsy + 29, vx + 83, statsy + 77, false)
	draw_set_colour(c_white)
	
	var labelx = 23
	draw_text(vx + labelx, statsy + 30, global.save.stat.name)
	draw_set_font(fnt_crypt)
	draw_text(vx + labelx, statsy + 47, string("LV  {0}", global.save.stat.lv))
	draw_text(vx + labelx, statsy + 56, string("HP  {0}/{1}", global.save.stat.hp, global.maxhp))
	draw_text(vx + labelx, statsy + 65, "G")
	draw_text(vx + labelx + 18, statsy + 65, string(global.save.stat.gold))
	draw_set_font(fnt_overworld)
	
	switch (state) {
		case MenuState.Main:
			draw_sprite_ext(spr_ow_soul, 0, vx + 28, vy + 98 + (menui[0] * 18), 1, 1, 0, soulcolor, 1)
		break
		
		case MenuState.Item:
		case MenuState.Item2:
			draw_set_colour(c_white)
			draw_rectangle(vx + 94, vy + 26, vx + 266, vy + 206, false)
			draw_set_colour(c_black)
			draw_rectangle(vx + 97, vy + 29, vx + 263, vy + 203, false)
			draw_set_colour(c_white)
			draw_set_font(fnt_overworld)
			for (var i = 0; i < array_length(global.save.item); i++)
				draw_text(vx + 116, vy + 40 + (i * 16), item_get_name(global.save.item[i]))
			
			draw_text(vx + 116, vy + 180, "USE")
			draw_text(vx + 164, vy + 180, "INFO")
			draw_text(vx + 221, vy + 180, "DROP")
			
			var soulx = vx + 104
			var souly = vy + 44 + (menui[1] * 16)
			if (state == MenuState.Item2) {
				if (menui[2] == 1) soulx += 48
				else if (menui[2] == 2) soulx += 105
				souly = vy + 184
			}
			draw_sprite_ext(spr_ow_soul, 0, soulx, souly, 1, 1, 0, soulcolor, 1)
		break
		
		case MenuState.Stat:
			draw_set_colour(c_white)
			draw_rectangle(vx + 94, vy + 26, vx + 266, vy + 234, false)
			draw_set_colour(c_black)
			draw_rectangle(vx + 97, vy + 29, vx + 263, vy + 231, false)
			draw_set_color(c_white)
			labelx = vx + 108
			valuex = labelx + 84
			
			draw_text(labelx, vy + 42, string("\"{0}\"", global.save.stat.name))
			draw_text(labelx, vy + 72, string("LV  {0}", global.save.stat.lv))
			draw_text(labelx, vy + 88, string("HP  {0} / {1}", global.save.stat.hp, global.maxhp))
			draw_text(labelx, vy + 120, string("AT  {0} ({1})", global.atkraw - 10, global.atkit))
			draw_text(labelx, vy + 136, string("DF  {0} ({1})", global.defraw - 10, global.defit))
			draw_text(labelx, vy + 166, string("WEAPON: {0}", item_get_name(global.save.stat.weapon)))
			draw_text(labelx, vy + 182, string("ARMOR: {0}", item_get_name(global.save.stat.armor)))
			draw_text(labelx, vy + 202, string("GOLD: {0}", global.save.stat.gold))
			
			draw_text(valuex, vy + 120, string("EXP: {0}", global.save.stat.xp))
			
			if (global.save.stat.lv < 20)
				draw_text(valuex, vy + 136, string("NEXT: {0}", global.lvexp[global.save.stat.lv + 1] - global.save.stat.xp))
			
			if (global.save.battlemoral.kills > 20)
				draw_text(valuex, vy + 202, string("KILLS: {0}", global.save.battlemoral.kills))
		break
	
		case MenuState.Cell:
			draw_set_colour(c_white)
			draw_rectangle(vx + 94, vy + 26, vx + 266, vy + 160, false)
			draw_set_colour(c_black)
			draw_rectangle(vx + 97, vy + 29, vx + 263, vy + 157, false)
			draw_set_colour(c_white)
			draw_set_font(fnt_overworld)
			
			for (var i = 0; i < array_length(global.save.cell); i++)
				draw_text(vx + 116, vy + 40 + (i * 16), global.celldata[$ global.save.cell[i]].name)
			
			// feather ignore once GM2044
			var souly = vy + 44 + (menui_cell * 16)
			draw_sprite_ext(spr_ow_soul, 0, vx + 104, souly, 1, 1, 0, soulcolor, 1)
		break
	}
}

if (state == MenuState.Save and savemenu) {
	var vx = camera_get_view_x(view_camera[0])
	var vy = camera_get_view_y(view_camera[0])
	
	draw_set_font(fnt_overworld)
	
	draw_set_colour(c_white)
	draw_rectangle(vx + 54, vy + 59, vx + 265, vy + 145, false)
	draw_set_colour(c_black)
	draw_rectangle(vx + 57, vy + 62, vx + 262, vy + 142, false)
	
	draw_set_color(savemenui >= 0 ? c_white : c_yellow)
	
	var nm = data.name
	draw_text(vx + 70, vy + 70, nm)
	var lvtx = string("LV {0}", data.lv)
	var timew = string_width(timetx)
	var lvx = round((160) + (string_width(data.name) / 2) - (timew / 2))
	
	draw_set_halign(fa_center)
	draw_text(vx + lvx, vy + 70, lvtx)
	draw_set_halign(fa_left)
	draw_text(vx + 250 - timew, vy + 70, timetx)
	
	draw_text(vx + 70, vy + 90, data.roomname)
	
	if (savemenui >= 0) {
		draw_text(vx + 85, vy + 120, "Save")
		draw_text(vx + 175, vy + 120, "Return")
		var soulx = savemenui == 0 ? 71 : 161
		draw_sprite_ext(spr_ow_soul, 0, soulx, vy + 123, 1, 1, 0, soulcolor, 1)
	} else
		draw_text(vx + 85, vy + 120, "File saved.")
}