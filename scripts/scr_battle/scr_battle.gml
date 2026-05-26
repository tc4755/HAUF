function fc_battle_end(fadeslowly = false) {
	with (obj_battle_controller) audio_stop_sound(music)
    with (instance_create_depth(0, 0, -999999, obj_roomfade)) {
        targetroom = global.owroom
        if (!fadeslowly) {
            speed_fadein = 1
            delay = 1
        }
    }
    
	global.battlestate = BattleState.Outside
	global.typer = TyperID.Overworld
	global.instawrite = false
	global.canconfirmtext = true
	global.canskiptext = true
	
	global.interacting = false
}

function fc_battle_rewards() {
	var addgold = 0
	var addexp = 0
	var addkills = 0
	var addspares = 0
	
	for (var i = 0; i < array_length(global.mon); i++) {
		var mon = global.mon[i]
		if (mon != noone and mon.away) {
			addgold += mon.goldreward
			if (mon.dead) {
				addexp += mon.expreward
				addkills++
				global.save.battlemoral.killedlast = true
			}
			if (mon.spared) {
				addspares++
				global.save.battlemoral.sparedlast = true
			}
		}
	}
	global.save.stat.gold += addgold
	global.save.stat.xp += addexp
	global.save.battlemoral.kills += addkills
	global.save.areas[$ global.save.game.currentarea].population -= addkills
	global.save.battlemoral.spares += addspares
	var addlv = fc_stats_lvcheck()
	if (addlv > 0)
		audio_play_sound(snd_lvincrease, 1, false)
	
	return [addgold, addexp, addlv]
}