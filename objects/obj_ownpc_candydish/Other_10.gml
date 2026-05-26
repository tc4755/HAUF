// Inherit the parent event
event_inherited();

dialoguei = 0
global.choices = [
	[9, 2], // x, y
	[21, 2],
]
global.msg = ["* It says 'nothing.'^1&  Take a candy? \\?&         Yes         No"]
dialoguebox = fc_dialogue_create()

instance_create_depth(0, 0, dialoguebox.depth, obj_dialogue_goldview)