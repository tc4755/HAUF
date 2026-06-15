with (obj_music) {
	volume = 0
	fade = 0.04
	if (audio_exists(mus))
		audio_resume_sound(mus)
}

global.battlestate = BattleState.Outside