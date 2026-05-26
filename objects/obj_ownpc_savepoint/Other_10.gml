global.interacting = true
interacting = true

global.save.stat.hp = max(global.save.stat.hp, global.maxhp)

audio_play_sound(snd_heal, 1, false)
global.msg = mymsg
dialoguebox = fc_dialogue_create()