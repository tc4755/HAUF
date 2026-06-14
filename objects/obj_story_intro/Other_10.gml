/// @desc complete

if (instance_exists(obj_roomfade)) exit

with (instance_create_depth(0, 0, -999999, obj_roomfade)) {
	targetroom = room_start_menu
	speed_fadein = 0.05
	speed_fadeout = 1
}
if (instance_exists(writer))
	instance_destroy(writer)

music_fade = -0.05