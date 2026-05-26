/// @desc pre-turn

if (!dead and hp <= 0) {
	if (!away) {
		global.awaymonsters++
		global.deadmonsters++
	}
	dead = true
	away = true
	with (instance_create_depth(x, y, depth - 1, obj_battle_monvapor)) {
		sprite_index = other.sprite_index
		image_index = 2
	}
	image_alpha = 0
}