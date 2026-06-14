if (frame < image_number) {
	draw_sprite(sprite_index, frame, 0, 0)
} else {
	draw_sprite(spr_story_fall, 0, 0, y - sprite_height + 30)
	draw_sprite(spr_story_mask, 0, 0, 0)
}

draw_set_alpha(fade_alpha)
draw_set_colour(c_black)
draw_rectangle(0, 0, room_width, room_height, false)
draw_set_alpha(1)