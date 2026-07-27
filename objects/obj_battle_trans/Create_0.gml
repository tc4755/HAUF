mainchara = obj_mainchara
showsoul = false
showmainchara = true

soulx = 0
souly = 0
with (mainchara) {
	other.soulx = x - 5
	other.souly = y - 13
}

clicks = 0

audio_pause_sound(obj_music.mus)

alarm[0] = 1
alarm[1] = 32

global.interacting = true