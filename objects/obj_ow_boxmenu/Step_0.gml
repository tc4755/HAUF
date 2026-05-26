if (obj_input.cancel) {
	instance_destroy()
	global.interacting = false
}


if (obj_input.pressleft) {
	cursorx = 0
	cursory = min(cursory, global.maxitems)
}
if (obj_input.pressright) {
	cursorx = 1
	cursory = min(cursory, 10)
}


if (obj_input.pressup and cursory > 0) {
	cursory--
}
if (obj_input.pressdown) {
	if (cursorx == 0 and cursory + 1 < global.maxitems)
		cursory++
	else if (cursorx == 1 and cursory + 1 < 10)
		cursory++
}


if (obj_input.confirm) {
	var thisbox = global.save.storage[$ boxid]
	
	// inventory column
	if (cursorx == 0) {
		
		if (cursory < array_length(global.save.item)) {
			if (array_length(thisbox) < 10) {
				array_push(thisbox, global.save.item[cursory])
				array_delete(global.save.item, cursory, 1)
			}
		}
	
	// box column
	} else if (cursorx == 1) {
		
		if (cursory < array_length(thisbox)) {
			if (array_length(global.save.item) < global.maxitems) {
				array_push(global.save.item, thisbox[cursory])
				array_delete(thisbox, cursory, 1)
			}
		}
	}
}