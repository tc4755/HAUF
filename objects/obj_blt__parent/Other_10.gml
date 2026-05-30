/// @desc hurt

if (obj_battle_soul.iframe > 0) exit
	
var dmgscale = ceil((global.save.stat.hp / 10) - 2) // adapt to hp amount
var dmg = round(atk + dmgscale - (global.def / 5)) // generic damage formula
dmg = dmgcap == 0 ? dmg : min(dmg, dmgcap)

var newhp = global.save.stat.hp - max(dmg, 1)

if (!leaveat1 or (global.save.stat.hp <= 1))
	global.save.stat.hp = max(newhp, 0)
else if (global.save.stat.hp > 1)
	global.save.stat.hp = max(newhp, 1)

obj_battle_soul.iframe = global.invtime
	
audio_play_sound(snd_hurt, 1, false)
obj_camera.start_shake()