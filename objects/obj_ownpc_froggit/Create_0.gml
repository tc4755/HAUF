// Inherit the parent event
event_inherited();

dialoguei = 0
mymsg = ["* (Froggit text)&^1* Ribbit."]

interact_begin = function() {
	global.interacting = true
	interacting = true
	
	global.msg = mymsg
	dialoguebox = fc_dialogue_create()
	dialoguei++
}