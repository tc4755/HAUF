function mainmenu_music_main() {
	with (obj_music) {
		if (audio_exists(mus)) audio_stop_sound(mus)
		mus = audio_play_sound(mus_menu0, 2, true)
	}
}