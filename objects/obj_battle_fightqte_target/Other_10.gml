/// @desc bar hit

if (!global.missed)
	instance_create_depth(target.x, target.y - target.sprite_height + 40, target.depth - 1, obj_battle_strike_slash)
else {
	with (target) event_user(2)
	obj_battle_controller.alarm[0] = 40
}