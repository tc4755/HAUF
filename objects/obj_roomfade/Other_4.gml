if (!loadsave) {
	with (obj_mainchara) {
		if (other.changeface)
			facing = other.targetface
		global.interacting = false
		if (other.movechara) {
			x = other.targetx
			y = other.targety
		}
	}
} else
	global.interacting = false