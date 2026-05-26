// Inherit the parent event
event_inherited();

global.choices = [
	[9, 2], // x, y
	[21, 2],
]
global.msg = ["* Use the box?\n \n         Yes         No      \\? "]
dialoguebox = fc_dialogue_create()

dialoguei = 0