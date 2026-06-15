if (obj_input.confirm) {
	if (file_exists(global.currentsave))
		instance_create_depth(0, 0, depth, obj_mainmenu_start)
	else
		instance_create_depth(0, 0, depth, obj_mainmenu_instruction)
	
	instance_destroy()
}