if (frame < image_number)
	draw_sprite(sprite_index, frame, 0, 0)

draw_set_alpha(fade_alpha)
draw_set_colour(c_black)
draw_rectangle(0, 0, room_width, room_height, false)
draw_set_alpha(1)