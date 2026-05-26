if (audio_exists(mus)) {
	
	if (fade > 0) {
		if (volume < 1)
			volume += fade
		else
			volume = 1
			
	} else if (fade < 0) {
		if (volume > 0)
			volume += fade
		else
			audio_stop_sound(mus)
			
	}
	
	if (audio_exists(mus))
		audio_sound_gain(mus, volume * global.vol_music)
}