function fc_battle_encountersetup() {
	global.mon = []
	global.canflee = true
	global.flavortext = ""
	global.wintext = "* YOU WON!&* You earned {0} EXP and {1} gold."
	global.battlestate = BattleState.Buttons
	
	if (!variable_global_exists("encounterid"))
		global.encounterid = 0
	
	switch (global.encounterid) {
		case EncounterID.NobodyCame:
			global.wintext = "\\TOW* But nobody came."
		break
		
		case EncounterID.TestEncounter:
			global.flavortext = "* Test encounter"
			music = audio_play_sound(mus_approachingbass, 2, true)
			global.mon = [
				instance_create_depth(65, 240, 10, obj_battlemon_testmonster),
				instance_create_depth(268, 240, 10, obj_battlemon_testmonster),
				instance_create_depth(472, 240, 10, obj_battlemon_testmonster),
			]
		break
		
		case EncounterID.QuickEncounterTest:
			quickmode = true
			
			fc_battle_boxsize_general(264, 180)
			fc_battle_box_centersoul()
			
			instance_create_depth(0, 200, obj_battle_box.depth - 1, obj_bltptn_quicktest)
		break
	}
	
	global.monamount = 0
	for (var i = 0; i < array_length(global.mon); i++)
		if (global.mon[i] != noone) {
			global.mon[i].myid = i
			global.monamount++
		}
	
	if (quickmode) {
		obj_battle_buttons.quickmode = true
		obj_battle_background.bg = BattleBg.None
		global.battlestate = BattleState.MonTurn
	}
}