if (!done and (!instance_exists(writer) or writer.done)) {
	var d = true
	with (obj_battle_speechbubble__base)
		if (instance_exists(writer) and !writer.done)
			d = false
	
	if (d) {
		done = true
		
		if (instance_exists(writer))
			writer.confirmable = true
	}
}

if (done and !instance_exists(writer)) {
	global.bubblesdone = true
	instance_destroy()
}

if (global.battlestate = BattleState.Victory) {
	instance_destroy(writer)
	instance_destroy()
}