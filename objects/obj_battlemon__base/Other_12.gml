/// @desc hurt

justhurt = true

instance_create_depth(x + hpbarxoff, y - hpbaryoff, depth - 1, obj_battle_damage)

if (!global.missed) {
	shake = 8
	alarm[3] = 1
	audio_play_sound(snd_hurtmoncrash, 1, false)
	alarm[4] = 11
	image_index = 1
	
	hp -= global.damage
	
	if ((hp - global.atk) + def < 0)
		lowhp = true
	if (lowhp and lowhpspare)
		spareable = true
}

obj_battle_damage.newhp = hp