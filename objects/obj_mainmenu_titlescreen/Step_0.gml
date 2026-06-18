if (obj_input.confirm) {
	if (file_exists(global.currentsave))
		instance_create_depth(0, 0, depth, obj_mainmenu_start)
	else
		instance_create_depth(0, 0, depth, obj_mainmenu_instruction)
	
	instance_destroy()
}

if (!ball_played) {
	if (keyboard_string == "ball") {
		audio_play_sound(snd_ballchime, 1, false)
		ball_played = true
	} else if (!string_starts_with("ball", keyboard_string))
		keyboard_string = ""
}