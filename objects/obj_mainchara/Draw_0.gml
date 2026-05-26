var oldswim = swimming
swimming = place_meeting(x, y, obj_swimmable)

if (swimming and oldswim != swimming)
	audio_play_sound(snd_click, 1, false, 0.7)

if (!swimming)
	draw_self()
else {
	draw_sprite_part_ext(sprite_index, image_index, 0, 0, sprite_width, sprite_height - 8,
						 x - sprite_get_xoffset(sprite_index), y - sprite_get_yoffset(sprite_index) + 8,
						 image_xscale, image_yscale, image_blend, image_alpha)
	draw_sprite(spr_swim, 0, x, y + 10)
}