/// @desc begin interact

global.interacting = true
room_persistent = true

with (instance_create_depth(0, 0, -99999, obj_roomfade)) {
	targetroom = other.targetroom
}

obj_music.fade = -0.1