if (!flip and x > target.x + target.sprite_width) 
	global.missed = true
else if (flip and x < target.x) 
	global.missed = true

if (global.missed) {
	global.damage = 0
	instance_destroy()
	with (target) event_user(0)
	exit
}

if (image_speed == 0 and obj_input.confirm) {
	accuracy = abs(x - (target.x + (divisor / 2)))
	global.accuracy = (divisor - accuracy) / divisor
	factor = accuracy <= 12 ? 2.2 : global.accuracy
	
	global.damage += round((global.atk - mon.def + random(2)) * factor)
	with (target) event_user(0)
	
	image_speed = 0.4
	hspeed = 0
}