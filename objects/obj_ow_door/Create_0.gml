// Inherit the parent event
event_inherited();

interact_begin = function() {
	global.interacting = true
	facing = obj_mainchara.facing
	
	room_persistent = false
	room_set_persistent(targetroom, false)
	
	global.markerid = markerid
	
	with (instance_create_depth(0, 0, -99999, obj_roomfade)) {
		targetroom = other.targetroom
		movechara = other.changepos
		targetx = other.targetx
		targety = other.targety
		
		changeface = true
		targetface = other.facing
	}
	
	if (musicfadeout) {
		obj_music.fade = -0.1
	}
}