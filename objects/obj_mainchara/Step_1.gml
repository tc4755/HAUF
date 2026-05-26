// movement

dirx = 0
diry = 0

if (canmove and !global.interacting) {
	if (obj_input.right)
		dirx = 1
	if (obj_input.down)
		diry = 1
	if (obj_input.left)
		dirx = -1
	if (obj_input.up)
		diry = -1
	
	modspeed = basespeed
	var newspeed = modspeed + round(runmod / (runtimer++ <= 60 ? (runtimer++ <= 10 ? 2 : 1.5) : 1))
	if (obj_input.holdcancel)// and !place_meeting(x + (newspeed * dirx), y + (newspeed * diry), collisions))
		modspeed = newspeed
	else
		runtimer = 0
}