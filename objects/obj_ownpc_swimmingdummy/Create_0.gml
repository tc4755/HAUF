// Inherit the parent event
event_inherited();

dialoguei = 0

interact_begin = function() {
	global.interacting = true
	interacting = true
	
	global.msg = ["* Dummy text"]
	dialoguebox = fc_dialogue_create()
	dialoguei++
}