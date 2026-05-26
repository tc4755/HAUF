draw_sprite_ext(spr_pixel, 0, 0, 0, room_width, room_height, 0, c_black, 1)

if (showmainchara and instance_exists(mainchara))
	draw_sprite(mainchara.sprite_index, mainchara.image_index, mainchara.x, mainchara.y)

if (showsoul)
	draw_sprite_ext(spr_ow_soul, 0, soulx, souly, 1, 1, 0, c_red, 1)