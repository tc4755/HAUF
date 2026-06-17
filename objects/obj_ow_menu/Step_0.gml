depth = -99999

if (global.paused) exit

hasitems = array_length(global.save.item) > 0
cancell = global.save.game.cancell

switch (state) {
	case MenuState.None:
		if (obj_input.menu and !global.interacting) {
			obj_input.menu = false
			state = MenuState.Main
			audio_play_sound(snd_menumove, 1, false)
			global.interacting = true
		}
	break
	
	case MenuState.Inactive:
		if (!instance_exists(mywriter)) {
			state = MenuState.None
			global.interacting = false
		}
	break
	
	case MenuState.Main:
		if (obj_input.menu or obj_input.cancel) {
			state = MenuState.None
			global.interacting = false
		}
		
		if (obj_input.confirm) {
			if (state == MenuState.Main) switch (menui[0]) {
				case 0:
					if (hasitems) {
						menui[1] = 0
						state = MenuState.Item
						audio_play_sound(snd_select, 1, false)
					}
				break
				case 1:
					state = MenuState.Stat
					audio_play_sound(snd_select, 1, false)
				break
				case 2:
					if (array_length(global.save.cell) != 0) {
						state = MenuState.Cell
						menui_cell = 0
						audio_play_sound(snd_select, 1, false)
					}
				break
			} else {
				state = MenuState.Main
				global.interacting = true
			}
		}
		
		if (obj_input.pressup and menui[0] > 0) {
			menui[0]--
			audio_play_sound(snd_menumove, 1, false)
		}
		if (obj_input.pressdown and menui[0] < mainmenumax) {
			menui[0]++
			audio_play_sound(snd_menumove, 1, false)
		}
	break
	
	case MenuState.Item:
		thismenumax = array_length(global.save.item) - 1
		
		if (obj_input.confirm) {
			state = MenuState.Item2
			audio_play_sound(snd_select, 1, false)
			menui[2] = 0
		}
		if (obj_input.cancel)
			state = MenuState.Main
		
		if (obj_input.pressup and menui[1] > 0) {
			menui[1]--
			audio_play_sound(snd_menumove, 1, false)
		}
		if (obj_input.pressdown and menui[1] < thismenumax) {
			menui[1]++
			audio_play_sound(snd_menumove, 1, false)
		}
	break
	
	case (MenuState.Item2):
		if (obj_input.cancel)
			state = MenuState.Item
		if (obj_input.pressleft and menui[2] > 0) {
			menui[2]--
			audio_play_sound(snd_menumove, 1, false)
		}
		if (obj_input.pressright and menui[2] < 2) {
			menui[2]++
			audio_play_sound(snd_menumove, 1, false)
		}
		if (obj_input.confirm) {
			state = MenuState.Inactive
			switch (menui[2]) {
				case 0:
					item_use(menui[1])
				break
				case 1:
					global.msg = item_get_info(global.save.item[menui[1]])
					mywriter = dialogue_create()
				break
				case 2:
					iname = item_get_name(global.save.item[menui[1]])
					if (item_get_droppable(global.save.item[menui[1]])) {
						array_delete(global.save.item, menui[1], 1)
						switch (irandom(18)) {
							case 0:
								global.msg = [string("* You bid a quiet&  farewell to the {0}.", iname)]
							break
							case 1:
								global.msg = [string(
									"* You put the {0}&  on the ground and gave it a&  little pat.",
									iname)]
							break
							case 2:
								global.msg = [string(
								"* You threw the {0}&  on the ground like the piece&  of trash it is.",
								iname)]
							break
							case 3:
								global.msg = [string("* You abandoned the {0}.", iname)]
							break
							default:
								global.msg = [string("* The {0} was&  thrown away.", iname)]
						}
					} else {
						global.msg = [string("* You couldn't throw away&  the {0}.", iname)]
					}
					mywriter = dialogue_create()
				break
			}
		}
	break
	
	case MenuState.Stat:
		if (obj_input.cancel)
			state = MenuState.Main
	break
	
	case MenuState.Cell:
		thismenumax = array_length(global.save.cell) - 1
		
		if (obj_input.confirm) {
			var cellitem = global.save.cell[menui_cell]
			global.celldata[$ cellitem].event()
			array_delete(global.save.cell, menui_cell, 1)
			array_insert(global.save.cell, 0, cellitem)
		}
		else if (obj_input.cancel)
			state = MenuState.Main
		
		if (obj_input.pressup and menui_cell > 0) {
			menui_cell--
			audio_play_sound(snd_menumove, 1, false)
		}
		if (obj_input.pressdown and menui_cell < thismenumax) {
			menui_cell++
			audio_play_sound(snd_menumove, 1, false)
		}
	break
}

if (state == MenuState.Save) {
	if (!savemenu) {
		savemenui = 0
		savemenu = true
	}
	if (obj_input.pressleft and savemenui == 1)
		savemenui--
	if (obj_input.pressright and savemenui == 0)
		savemenui++
	if (obj_input.confirm) {
		obj_input.confirm = false
		if (savemenui == 0) {
			save_save()
			event_user(0)
			audio_play_sound(snd_save, 1, false)
			savemenui = -1
		} else {
			state = MenuState.None
			savemenu = false
			global.interacting = false
		}
	}
}