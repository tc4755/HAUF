// Inherit the parent event
event_inherited();

dialoguei = 0
mymsg = [
	"* (You try reading the sign.)",
	"* (There's nothing on it...)"
]

interact_begin = function() {
	dialoguei = 0
	global.interacting = true
	interacting = true
	
	global.msg = mymsg
	dialoguebox = dialogue_create()
}