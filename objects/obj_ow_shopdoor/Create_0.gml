// Inherit the parent event
event_inherited();

interact_begin = function() {
	global.interacting = true
	global.markerid = markerid
	
	with (instance_create_depth(0, 0, -99999, obj_roomfade)) {
		targetroom = other.targetroom
	}
	
	obj_music.fade = -0.1
}