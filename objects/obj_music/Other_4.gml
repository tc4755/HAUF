var owmusic = noone

switch (room) {
	case room_ow_ruinstemp:
	case room_ow_openarea:
        owmusic = mus_ruins
	break
}

if (owmusic != noone and !audio_is_playing(owmusic)) {
	if (audio_exists(mus))
		audio_stop_sound(mus)
	
    mus = audio_play_sound(owmusic, 2, true)
	audio_sound_gain(mus, volume * global.vol_music)
}