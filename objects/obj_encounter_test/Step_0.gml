if (global.encounter > 2000 and !global.interacting) {
	global.encounterid = EncounterID.TestEncounter
	if (global.save.areas[$ global.save.game.currentarea].population <= 0)
		global.encounterid = EncounterID.NobodyCame
	
	instance_create_depth(0, 0, obj_mainchara.depth, obj_battle_indicator)
}