depth = -y

if (!global.feature.facingdelay)
	sprite_index = facingsprite[facing]

global.facing = facing

var oldmoving = moving
moving = x != xprevious or y != yprevious

if (moving and !oldmoving)
	if !(global.feature.rightframe and sprite_index == facingsprite[Facing.Right])
		image_index = 1

if (!moving) {
    image_speed = 0
    image_index = 0
	runtimer = 0
}

if (moving and !global.interacting)
	global.encounter += modspeed