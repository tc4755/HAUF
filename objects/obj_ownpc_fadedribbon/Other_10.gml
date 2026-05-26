// Inherit the parent event
event_inherited();

if (fc_item_add(Item.FadedRibbon)) {
	global.msg = ["* You found a Faded Ribbon."]
	global.save.areas.ruins.story.tookribbon = true
} else
	global.msg = ["* You're carrying too much."]

dialoguebox = fc_dialogue_create()