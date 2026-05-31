// @desc battlestate

if (room != room_battle) {
	room_persistent = true
	room_set_persistent(room_battle, false)
} else {
	room_persistent = false
}

instance_destroy()
instance_destroy(obj_battle_transsoul)
room_goto(room_battle)