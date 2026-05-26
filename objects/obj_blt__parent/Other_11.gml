/// @desc heal

if (obj_battle_soul.iframe > 0) exit

var oldhp = global.save.stat.hp
global.save.stat.hp = min(global.save.stat.hp + atk, global.maxhp)

audio_play_sound(snd_heal, 1, false)