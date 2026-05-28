// Inherit the parent event
event_inherited();

dialoguei = 0

interact_begin = function() {
	global.interacting = true
	interacting = true
	dialoguei = 0
	
	fc_dialogue_choicerpreset_yesno()
	global.msg = ["* It says 'nothing.'^1&  Take a candy? \\?&         Yes         No"]
	dialoguebox = fc_dialogue_create()
	
	instance_create_depth(0, 0, dialoguebox.depth, obj_dialogue_goldview)
}

interact_chain = function() {
	if (++dialoguei < 2) {
		if (global.choice == 0) {
			if (fc_item_add(Item.MonsterCandy)) {
				var candies = global.save.areas.ruins.story.candiestook++
				
				if (candies < 1)
					global.msg = ["* You took a piece of candy."]
				else if (candies == 1)
					global.msg = ["* You took more candy.^1&* Nobody said you can't."]
				else
					global.msg = ["* You took more candy."]
				
			} else
				global.msg = ["* You tried to take a piece,&^1  but you didn't have enough&  space."]
		}
		else {
			global.msg = ["* You decided not to take some."]
		}
			
		dialoguebox = fc_dialogue_create()
		dialoguei++
	} else {
		global.interacting = false
		interacting = false
		instance_destroy(obj_dialogue_goldview)
	}
}