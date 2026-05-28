// Inherit the parent event
event_inherited();

dialoguei = 0
mymsg = ["* (Froggit text)&^1* Ribbit."]

interact_begin = function() {
	dialoguei = 0
	global.interacting = true
	interacting = true
	
	global.msg = mymsg
	dialoguebox = dialogue_create()
}