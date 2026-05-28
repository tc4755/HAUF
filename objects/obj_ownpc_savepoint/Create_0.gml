// Inherit the parent event
event_inherited();

mymsg = ["* HP fully restored."]

interact_begin = function() {
	global.interacting = true
	interacting = true
	
	global.save.stat.hp = max(global.save.stat.hp, global.maxhp)
	
	audio_play_sound(snd_heal, 1, false)
	global.msg = mymsg
	dialoguebox = fc_dialogue_create()
}

interact_chain = function() {
	interacting = false
	obj_ow_menu.state = MenuState.Save
}