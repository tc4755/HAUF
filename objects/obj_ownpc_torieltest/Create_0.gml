// Inherit the parent event
event_inherited();

dialoguei = 0

interact_begin = function() {
	global.interacting = true
	interacting = true
	
	global.msg = ["\\face T0;* Terrel from Underground"]
	dialoguebox = dialogue_create()
	dialoguei++
}