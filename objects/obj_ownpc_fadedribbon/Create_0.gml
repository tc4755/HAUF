// Inherit the parent event
event_inherited();

if (global.save.areas.ruins.story.tookribbon)
	instance_destroy()

interact_begin = function() {
	global.interacting = true
	interacting = true
	
	if (item_add(Item.FadedRibbon)) {
		global.msg = ["* You found a Faded Ribbon."]
		global.save.areas.ruins.story.tookribbon = true
	} else
		global.msg = ["* You're carrying too much."]
	
	dialoguebox = dialogue_create()
}

interact_chain = function() {
	global.interacting = false
	interacting = false
	
	if (global.save.areas.ruins.story.tookribbon)
		instance_destroy()
}