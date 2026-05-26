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