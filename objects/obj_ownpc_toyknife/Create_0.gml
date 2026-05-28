// Inherit the parent event
event_inherited();

if (global.save.areas.ruins.story.tookknife)
	instance_destroy()

interact_begin = function() {
	global.interacting = true
	interacting = true
	
	if (fc_item_add(Item.ToyKnife)) {
		global.msg = ["* You found the Toy Knife."]
		global.save.areas.ruins.story.tookknife = true
	} else
		global.msg = ["* You're carrying too much."]
	
	dialoguebox = fc_dialogue_create()
}

interact_chain = function() {
	global.interacting = false
	interacting = false
	
	if (global.save.areas.ruins.story.tookknife)
		instance_destroy()
}