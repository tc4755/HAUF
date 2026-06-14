if (instance_exists(writer)) {
	
	if (fade_velocity != 0) {
		fade_alpha += fade_velocity
		
		// on fade in finish
		if (fade_alpha >= 1) {
			fade_velocity = -fade_speed
			with (writer) event_user(0)
			if (frame < image_number)
				frame++
		
		// on fade out finish
		} else if (fade_velocity < 0 and fade_alpha <= 0) {
			fade_alpha = 0
			fade_velocity = 0
		}
	}
	else if (writer.done) {
		fade_velocity = fade_speed
	}
}

if (audio_exists(music)) {
	music_volume += music_fade
	audio_sound_gain(music, music_volume)
}

if (obj_input.confirm) {
	event_user(0)
}