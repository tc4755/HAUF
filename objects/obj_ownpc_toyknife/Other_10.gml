// Inherit the parent event
event_inherited();

if (fc_item_add(Item.ToyKnife)) {
	global.msg = ["* You found the Toy Knife."]
	global.save.areas.ruins.story.tookknife = true
} else
	global.msg = ["* You're carrying too much."]

dialoguebox = fc_dialogue_create()