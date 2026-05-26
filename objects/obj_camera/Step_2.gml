var cam = view_camera[0]
var camwidth = camera_get_view_width(cam)
var camheight = camera_get_view_height(cam)

if (following) {
	with (followtarget) {
		other.x = x - 5
		other.y = y - 30
	}
	x = clamp(x - (camwidth / 2), 0, room_width - (camwidth))
	y = clamp(y - (camheight / 2), 0, room_height - (camheight))
}

if (shake.shaking) {
	if (shake.counter % 2 == 0) { // mod used for delay
		shake.strength = shake.strength < 0 ? -(shake.strength + 1) : -shake.strength
		
		if (!shake.diagonal)
			camera_set_view_pos(cam,
				x + choose(-shake.strength, shake.strength),
				y + choose(-shake.strength, shake.strength)
			)
		else
			camera_set_view_pos(cam,
				x + shake.strength,
				y + shake.strength
			)
	}
	
	shake.counter++
	
	shake.shaking = shake.strength != 0
} else {
	shake.counter = 0
	
	camera_set_view_pos(cam, x, y)
}