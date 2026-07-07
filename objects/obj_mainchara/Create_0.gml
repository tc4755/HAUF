// sprites, down, right, up, left
facingsprite = [
	spr_maincharad,
	spr_maincharar,
	spr_maincharau,
	spr_maincharal
]

// walk and run
basespeed = 3
runmod = 2 // set to 0 to disable run
canmove = true

runtimer = 0
modspeed = basespeed


// collision related
collisions = [obj_solid_box]
if (!global.feature.stickynpcs)
	array_push(collisions, obj_ownpc__solid)

// other movement
moving = false
facing = global.facing
swimming = false

// direction
dirx = 0
diry = 0

// other
image_speed = 0