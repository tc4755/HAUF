facing = Facing.Down
interacting = false
dialoguebox = noone

interact_begin = function() {
	global.interacting = true
	interacting = true
}

interact_chain = function() {
	global.interacting = false
	interacting = false
}