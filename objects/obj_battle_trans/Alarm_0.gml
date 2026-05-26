/// @desc click

audio_play_sound(snd_click, 1, false)
clicks++

showmainchara = false
showsoul = !showsoul

if (clicks > 2) {
	audio_play_sound(snd_battlestart, 1, false)
	showsoul = false
	instance_create_depth(soulx, souly, depth - 1, obj_battle_transsoul)
} else
	alarm[0] = 4