if (global.roomreset) {
	room_persistent = false
	room_restart()
	global.roomreset = false
}

if (variable_struct_exists(global.save, "game"))
	global.save.game.roomid = room