if (!global.paused) {
	// arrows
	up = keyboard_check(global.controls.up)
	down = keyboard_check(global.controls.down)
	left = keyboard_check(global.controls.left)
	right = keyboard_check(global.controls.right)
	
	// arrow presses
	pressup = keyboard_check_pressed(global.controls.up)
	pressdown = keyboard_check_pressed(global.controls.down)
	pressleft = keyboard_check_pressed(global.controls.left)
	pressright = keyboard_check_pressed(global.controls.right)
	
	// controls
	confirm = keyboard_check_pressed(global.controls.confirm) or keyboard_check_pressed(vk_enter)
	cancel = keyboard_check_pressed(global.controls.cancel) or keyboard_check_pressed(vk_shift)
	menu = keyboard_check_pressed(global.controls.menu) or keyboard_check_pressed(vk_control)
	
	holdconfirm = keyboard_check(global.controls.confirm) or keyboard_check(vk_enter)
	holdcancel = keyboard_check(global.controls.cancel) or keyboard_check(vk_shift)
	holdmenu = keyboard_check(global.controls.menu) or keyboard_check(vk_control)
}

if (keyboard_check(vk_escape)) {
	if (room == room_start_menu and !instance_exists(obj_mainmenu_config))
		quittimer = 20
	
	if (instance_exists(obj_debugger) and obj_debugger.open) {
		quittimer = -1
		keyboard_key_release(vk_escape)
	}
	
	if (quittimer < 20)
		quittimer++
	else if (quittimer >= 0)
		game_end()
} else
	quittimer = 0

if (screenshot > 0)
    screenshot--