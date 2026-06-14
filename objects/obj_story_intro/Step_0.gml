if (!visible) exit

if (instance_exists(writer)) {
	
	if (fade_velocity != 0) {
		fade_alpha += fade_velocity
		
		// on fade in finish
		if (fade_alpha >= 1) {
			fade_velocity = -fade_speed
			with (writer) event_user(0)
			// frame advance
			if (frame <= image_number) {
				frame++
				if (frame == image_number)
					alarm[1] = 150
			}
		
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

if (y >= 230) {
	y = 230
	vspeed = 0
}

if (obj_input.confirm or !instance_exists(writer)) {
	event_user(0)
}