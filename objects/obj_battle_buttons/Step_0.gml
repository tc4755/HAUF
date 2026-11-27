if (global.battlestate == BattleState.Buttons) {
	highlight = true
	if (obj_input.pressleft) {
		var did = false
		for (var i = button - 1; (i >= 0) and !did; i--)
			if (button_selectable[i]) {
				button = i
				did = true
			}
		if (!did)
			for (var i = 3; i >= 0; i--)
				if (button_selectable[i]) {
					button = i
					break
				}
		audio_play_sound(snd_menumove, 1, false)
	}
	if (obj_input.pressright) {
		var did = false
		for (var i = button + 1; (i < 4) and !did; i++)
			if (button_selectable[i]) {
				button = i
				did = true
			}
		if (!did)
			for (var i = 0; i < 4; i++)
				if (button_selectable[i]) {
					button = i
					break
				}
		audio_play_sound(snd_menumove, 1, false)
	}
	
	if (obj_input.confirm) {
		obj_input.confirm = false
		var did = true
		switch (button) {
			case 0:
				global.battlestate = BattleState.FightMonSelect
			break
			case 1:
				obj_battle_controller.doprevcursor = false
				global.battlestate = BattleState.ActMonSelect
			break
			case 2:
				if (array_length(global.save.item) > 0) {
					global.battlestate = BattleState.ItemSelect
				} else
					did = false
			break
			case 3:
				global.battlestate = BattleState.Mercy
			break
		}
		if (did)
			with (obj_battle_controller) {
				doprevcursor = false
				statejustchanged = true
			}
		audio_play_sound(snd_select, 1, false)
	}
	
	soul.visible = true
	soul.y = btny + 22
	soul.x = btnx[button] + 16
}

switch (global.battlestate) {
	case BattleState.Outside:
	case BattleState.MonTalking:
	case BattleState.MonTurnEnd:
	case BattleState.MonTurn:
	case BattleState.Victory:
	case BattleState.Fleeing:
		highlight = false
	break
	
	default:
		highlight = true
	break
}