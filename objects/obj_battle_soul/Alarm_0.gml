/// @desc begin game over

iframe = 0
room_goto(room_gameover)

with (instance_create_depth(x, y, depth, obj_battle_gameover))
	image_blend = other.image_blend