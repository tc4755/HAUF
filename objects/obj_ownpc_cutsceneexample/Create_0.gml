// Inherit the parent event
event_inherited();

image_speed = 0

interact_begin = function() {
	global.interacting = true
	interacting = true
	
	instance_create_depth(0, 0, 0, cs_example)
}

interact_chain = function() {}