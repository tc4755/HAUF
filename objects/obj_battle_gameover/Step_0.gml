if (stage >= 2)
	gameover_alpha += 0.02

if (stage >= 3 and obj_input.confirm and !instance_exists(obj_dialogue_writerneo)) {
	with (instance_create_depth(0, 0, -99999, obj_roomfade)) {
		loadsave = true
		speed_fadein = 0.08
		speed_fadeout = 0.08
		delay = 30
	}
	obj_music.fade = -0.02
}