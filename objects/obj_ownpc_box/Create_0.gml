// Inherit the parent event
event_inherited();

interact_begin = function() {
	global.interacting = true
	interacting = true
	
	fc_dialogue_choicerpreset_yesno()
	global.msg = ["* Use the box?\n \n         Yes         No      \\? "]
	dialoguebox = fc_dialogue_create()
	
	dialoguei = 0
}

interact_chain = function() {
	if (global.choice == 0 and dialoguei++ == 0) {
		if (variable_struct_exists(global.save.storage, boxid)) {
			if (array_length(global.save.item) or array_length(global.save.storage[$ boxid])) {
				global.msg = [
					"* You have items^1, but I'm too&  lazy^1.",
					$"* Instead^1, you put a little&  {choose("time", "effort", "feeling")} into the box."
				]
				//dialoguebox = fc_dialogue_create()
				dialoguebox = instance_create_depth(0, 0, -999999, obj_ow_boxmenu)
				dialoguebox.boxid = boxid
			} else {
				global.msg = [
					$"* You have no items^1.\n* You put a little {choose("time into& ", "effort&  into", "feeling&  into")} the box.",
				]
				dialoguebox = fc_dialogue_create()
			}
		} else {
			global.msg = [
				"* Due to something known as\n  \"error^1,\" this box doesn't\n  actually exist."
			]
			dialoguebox = fc_dialogue_create()
		}
	} else {
		global.interacting = false
		interacting = false
	}
}