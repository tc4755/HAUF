if (!done and writer.done) {
	var d = true
	with (obj_battle_speechbubble__base)
		if (!writer.done)
			d = false
	
	if (d) {
		done = true
		writer.confirmable = true
	}
}

if (done and !instance_exists(writer)) {
	global.canskiptext = true
	global.bubblesdone = true
	instance_destroy()
}

if (global.battlestate = BattleState.Victory) {
	instance_destroy(writer)
	instance_destroy()
}