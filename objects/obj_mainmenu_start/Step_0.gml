if (!active) exit

if (obj_input.pressleft or obj_input.pressright) {
	if (menui == 0) menui = 1
	else if (menui == 1) menui = 0
}

if (obj_input.up and menui == 2)
	menui = 0

if (obj_input.down)
	menui = 2

if (obj_input.confirm) {
	if (menui == 0) {
		fc_save_load()
	} else if (menui == 1) {
		instance_destroy()
		instance_create_depth(0, 0, depth, obj_mainmenu_naming)
		exit
	} else if (menui == 2) {
		active = false
		instance_create_depth(0, 0, depth, obj_mainmenu_config)
	}
}