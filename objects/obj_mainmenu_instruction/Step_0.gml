if (!active) exit

if (obj_input.pressdown)
	option = 1

if (obj_input.pressup)
	option = 0

if (obj_input.confirm) {
	if (option == 0) {
		active = false
		instance_create_depth(0, 0, depth, obj_mainmenu_naming)
		exit
	} else if (option == 1) {
		active = false
		instance_create_depth(0, 0, depth, obj_mainmenu_config)
	}
}