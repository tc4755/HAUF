switch (global.battlestate) {
	case BattleState.Buttons:
		global.msg = [global.flavortext]
		if (statejustchanged) {
			battle_boxsize_reset()
			event_user(0)
			statejustchanged = false
		}
	break
	
	case BattleState.FightMonSelect:
	case BattleState.ActMonSelect:
		if (statejustchanged) {
			statejustchanged = false
			choices[0] = []
			page = 0
			var monamount = array_length(global.mon)
			for (var i = 0; i < monamount; i++)
				array_push(choices[0], instance_exists(global.mon[i]) and !global.mon[i].away, false)
			
			var oldtop = global.boxsize.y1
			battle_boxsize_reset()
			if (monamount > 3)
				global.boxsize.y1 -= (monamount - 3) * 32
			with (obj_battle_box) event_user(0)
			if (oldtop > global.boxsize.y1) {
				transitioning = true
				obj_battle_soul.visible = false
			}
			
			if (!doprevcursor)
				event_user(2)
			else
				cursor = prevcursor
			
			event_user(0)
		}
		if (transitioning and obj_battle_box.matching) {
			transitioning = false
			event_user(0)
		}
		if (obj_input.cancel) {
			global.battlestate = BattleState.Buttons
			event_user(0)
			transitioning = false
			statejustchanged = true
		}
		event_user(1)
		global.selectedmon = cursory
		if (obj_input.confirm and variable_global_exists("selectedmon")) {
			obj_input.confirm = false
			cursorx = 0
			cursory = 0
			if (global.battlestate == BattleState.FightMonSelect)
				global.battlestate = BattleState.FightQte
			if (global.battlestate == BattleState.ActMonSelect) {
				prevcursor = cursor
				global.battlestate = BattleState.ActSelect
			}
			statejustchanged = true
			audio_play_sound(snd_select, 1, false)
		}
	break
	
	case BattleState.FightQte:
		if (statejustchanged) {
			statejustchanged = false
			battle_boxsize_reset()
			obj_battle_soul.visible = false
			instance_create_depth(global.boxsize.x1 + 1, global.boxsize.y1 + 1, -10, obj_battle_fightqte_target)
			event_user(0)
		}
	break
	
	case BattleState.ActSelect:
		if (statejustchanged) {
			statejustchanged = false
			var selmon = global.mon[global.selectedmon]
			choices = [selmon.act_map]
			global.msg = [selmon.act_text]
			
			var oldtop = global.boxsize.y1
			battle_boxsize_reset()
			var actsize = ceil(array_length(selmon.act_map) / 2)
			if (actsize > 3)
				global.boxsize.y1 -= (actsize - 3) * 32
			with (obj_battle_box) event_user(0)
			if (oldtop > global.boxsize.y1) {
				transitioning = true
				obj_battle_soul.visible = false
			}
			
			event_user(2)
			event_user(0)
		}
		if (transitioning and obj_battle_box.matching) {
			transitioning = false
			event_user(0)
		}
		if (obj_input.cancel) {
			global.battlestate = BattleState.ActMonSelect
			doprevcursor = true
			transitioning = false
			statejustchanged = true
		}
		event_user(1)
		if (obj_input.confirm) {
			global.battlestate = BattleState.Dialogue
			nextstate = BattleState.MonTalking
			statejustchanged = true
			with (global.mon[global.selectedmon]) {
				lastaction = other.cursor
				event_user(0)
			}
			audio_play_sound(snd_select, 1, false)
		}
	break
	
	case BattleState.ItemSelect:
		if (statejustchanged) {
			page = 0
			statejustchanged = false
			battle_boxsize_reset()
			maxpage = ceil(array_length(global.save.item) / 4) - 1
			choices = array_create(maxpage, array_create(4, true))
			choices[maxpage] = array_create(4, false)
			for (var i = 0; i < ((array_length(global.save.item) - 1) % 4) + 1; i++) {
				choices[maxpage][i] = true
			}
			event_user(1)
			event_user(2)
			event_user(0)
		}
		if (obj_input.cancel) {
			global.battlestate = BattleState.Buttons
			event_user(0)
		}
		if (obj_input.confirm) {
			item_use((page * 4) + cursor)
		}
		event_user(1)
	break
	
	case BattleState.Dialogue:
		if (statejustchanged) {
			obj_battle_soul.visible = false
			battle_boxsize_reset()
			event_user(0)
			statejustchanged = false
		}
		if (!instance_exists(writer)) {
			global.battlestate = nextstate
			statejustchanged = true
			if (nextstate == BattleState.MonTalking) {
				event_user(3)
			}
		}
	break
	
	case BattleState.MonTalking:
		if (global.bubblesdone) {
			global.battlestate = nextstate
			statejustchanged = true
			if (nextstate == BattleState.MonTurn) {
				global.monturnprogress = 0
				for (var i = 0; i < global.monamount; i++)
					if (global.mon[i] != noone)
						global.mon[i].alarm[1] = 1
			}
		}
	break
	
	case BattleState.MonTurn:
		if (!quickmode and global.monturnprogress >= global.monamount - global.awaymonsters) {
			battle_boxsize_reset()
			obj_battle_box.matching = false
			global.battlestate = BattleState.MonTurnEnd
		}
	break
	
	case BattleState.MonTurnEnd:
		obj_battle_soul.visible = false
		if (obj_battle_box.matching) {
			global.turn++
			global.monturnprogress = 0
			global.battlestate = BattleState.Buttons
			event_user(0)
		}
	break
	
	case BattleState.Mercy:
		if (statejustchanged) {
			statejustchanged = false
			battle_boxsize_reset()
			page = 0
			cursor = 0
			global.msg = ["   * Spare"]
			choices = [[true, false, false]]
			for (var i = 0; i < global.monamount; i++)
				with (global.mon[i])
					if (spareable and !away)
						global.msg = ["\\clr " + global.feature.sparecolor +  ";   * Spare"]
			
			if (global.canflee) {
				choices[0][2] = true
				global.msg[0] += "\\clr white;&   * Flee"
			}
			event_user(0)
		}
		event_user(1)
		if (obj_input.cancel) {
			global.battlestate = BattleState.Buttons
			event_user(0)
			statejustchanged = true
		}
		if (obj_input.confirm) {
			if (cursor != 2) { 				// spare
				for (var i = 0; i < global.monamount; i++)
					with (global.mon[i])
						if (spareable and !away)
							event_user(1)
				event_user(3)
			} else { 						// flee
				var flee = false
				if (global.items[$ global.save.stat.weapon][$ "always_flee"] ?? false) or (global.items[$ global.save.stat.armor][$ "always_flee"] ?? false)
					flee = true
				else if (irandom_range(0, 10) < (5 + global.turn))
					flee = true
				if (flee) {
					global.save.battlemoral.fledlast = true
					global.save.battlemoral.flees++
					global.battlestate = BattleState.Fleeing
					statejustchanged = true
				} else
					event_user(3)
			}
		}
	break
	
	case BattleState.Fleeing:
		if (statejustchanged) {
			statejustchanged = false
			with (obj_battle_soul) {
				hspeed = -3
				image_speed = 1
				sprite_index = spr_battle_soul_gtfo
			}
			audio_play_sound(snd_flee, 1, false)
			audio_stop_sound(music)
			
			var rew = battle_rewards()
			if (array_equals(rew, [0, 0, 0]))
				switch (round(random(20))) {
					case 0:
					case 1:
						global.msg = ["   * I'm outta here."]
					break
					case 2:
						global.msg = ["   * I've got better to do."]
					break
					case 3:
						global.msg = ["   * Don't slow me down."]
					break
					default:
						global.msg = ["   * Escaped..."]
				}
			else
				global.msg = [string("   * Ran away with {0} EXP&     and {1} GOLD.", rew[1], rew[0])]
			
			event_user(0)
		}
		if (obj_input.pressup or obj_input.pressdown)
			audio_play_sound(snd_menumove, 1, false)
	break
	
	case BattleState.Victory:
		if (!won) {
			won = true
			obj_battle_soul.visible = false
			battle_boxsize_reset()
			obj_battle_box.instant = true
			audio_stop_sound(music)
			
			var rew = battle_rewards()
			global.msg = [string(global.wintext, rew[1], rew[0])]
			if (rew[2] > 0)
				global.msg[0] += "&* Your LOVE increased."
			
			event_user(0)
		}
		if (won and obj_input.confirm and writer.done) {
			battle_end()
		}
		if (obj_input.pressup or obj_input.pressdown)
			audio_play_sound(snd_menumove, 1, false)
	break
	
	case BattleState.GameOver:
		if (statejustchanged) {
			obj_battle_soul.alarm[0] = 1
			audio_stop_sound(music)
		}
	break
}