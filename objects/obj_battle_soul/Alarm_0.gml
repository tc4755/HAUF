/// @desc begin game over

iframe = 0

audio_stop_sound(obj_music.mus)
room_goto(room_gameover)

with (instance_create_depth(x, y, depth, obj_battle_gameover))
	image_blend = other.image_blend