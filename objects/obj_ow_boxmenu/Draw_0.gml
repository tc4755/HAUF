var vx = camera_get_view_x(view_camera[0])
var vy = camera_get_view_y(view_camera[0])

draw_set_colour(c_white)
draw_rectangle(vx + 8, vy + 8, vx + 312, vy + 232, false)
draw_set_colour(c_black)
draw_rectangle(vx + 11, vy + 11, vx + 309, vy + 229, false)

draw_set_colour(c_white)
draw_set_font(fnt_overworld)
draw_text(vx + 52, vy + 15, "INVENTORY")
draw_text(vx + 224, vy + 15, "BOX")

draw_line(vx + 160, vy + 46, vx + 160, vy + 196)
draw_line(vx + 161, vy + 46, vx + 161, vy + 196)

draw_set_halign(fa_center)
draw_text(vx + 158, vy + 203, $"Press [{input_controlname("cancel")}] to Finish")

draw_set_halign(fa_left)

for (var i = 0; i < global.maxitems; i++) {
	
	if (i < array_length(global.save.item)) {
		draw_set_colour(c_white)
		draw_text(vx + 34, vy + 36 + (i * 16), item_get_name(global.save.item[i]))
		
	} else {
		draw_set_colour(c_red)
		var liney =  vy + 46 + (i * 16)
		draw_line(vx + 39, liney, vx + 129, liney)
	}
}


if (variable_struct_exists(global.save.storage, boxid)) {
	var thisbox = global.save.storage[$ boxid]
	
	for (var i = 0; i < 10; i++) {
		
		if (i < array_length(thisbox)) {
			draw_set_colour(c_white)
			draw_text(vx + 185, vy + 36 + (i * 16), item_get_name(thisbox[i]))
			
		} else {
			draw_set_colour(c_red)
			var liney =  vy + 46 + (i * 16)
			draw_line(vx + 190, liney, vx + 280, liney)
		}
	}
}


draw_sprite_ext(spr_ow_soul, 0, vx + 20 + (cursorx * 151), vy + 41 + (cursory * 16), 1, 1, 0, c_red, 1)