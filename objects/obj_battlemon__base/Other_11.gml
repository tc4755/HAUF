/// @desc spare

spared = true
away = true
image_alpha = 0.5
audio_play_sound(snd_woosh, 1, false)
for (var i = 0; i < 14; i++) {
	var myx = random_range(x - (sprite_width / 2), x + (sprite_width / 2))
	var myy = random_range(y - (sprite_height), y - (sprite_height * 0.25))
	with (instance_create_depth(myx, myy, depth - 1, obj_battle_monsparedust))
		direction = point_direction(other.x, other.y - (other.sprite_height / 2), x, y)
}

global.awaymonsters++

image_index = 1