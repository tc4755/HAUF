if (global.feature.facingdelay)
	sprite_index = facingsprite[facing]

if (!global.interacting) {
	if (canmove and (dirx != 0 or diry != 0)) {
		var canface = true
		var oldspeed = modspeed
		var oldruntimer = runtimer
		
		// horizontal
		if (dirx != 0) {
			var allow = !place_meeting(x + (modspeed * dirx), y, collisions)
			var resetrun = !allow
			if (global.feature.stickywalls and obj_input.left and obj_input.right and place_meeting(x, y + (modspeed * diry), collisions)) {
				allow = false
				facing = Facing.Right
				canface = false
				if (place_meeting(x - modspeed, y, array_concat(collisions, [obj_solid_ddownright, obj_solid_dupright]))) {
					var push = !place_meeting(x + modspeed, y, collisions)
					if (place_meeting(x + modspeed, y, collisions))
						push = false
					if (place_meeting(x + modspeed, y, [obj_solid_ddownleft, obj_solid_dupleft]))
						push = false
					if (push) {
						x += modspeed
						image_index = 1
					}
				}
			} else if (dirx == 1 and place_meeting(x + modspeed, y, [obj_solid_ddownleft, obj_solid_dupleft])) {
				allow = false
			} else if (dirx == -1 and place_meeting(x - modspeed, y, [obj_solid_ddownright, obj_solid_dupright])) {
				allow = false
			}
			
			if (resetrun or place_meeting(x, y + (modspeed * diry), collisions)) {
				runtimer = 0
				modspeed = basespeed
			}
			
			if (allow) {
				x += modspeed * dirx
			} else if (diry != 0 and !place_meeting(x, y + (modspeed * diry), collisions))
				facing = 1 - diry
			
			// turning
			if (canface) and !((diry == -1 and facing == Facing.Up) or (diry == 1 and facing == Facing.Down)) {
				var oldfacing = facing
				if (facing == Facing.Left) and (diry == -1) and (dirx != -1)
					facing = Facing.Up
				else if (diry != -1)
					facing = 2 - dirx
				
				if (dirx == -1 and diry == -1 and oldfacing == Facing.Right)
					facing = Facing.Left
			}
			
			// diagonal
			if (dirx == 1) {  // going right
				for (step = 0; step < modspeed; step++)
					if (instance_position(bbox_right - step, bbox_bottom, obj_solid_ddownright)) {
						y -= modspeed - step
						break
					}
				for (step = 0; step < modspeed; step++)
					if (instance_position(bbox_right - step, bbox_top, obj_solid_dupright)) {
						y += modspeed - step
						break
					}
				
				if (place_meeting(x, y, [obj_solid_ddownright, obj_solid_dupright]))
					x = xprevious
			}
			if (dirx == -1) {  // going left
				for (step = 0; step < modspeed; step++)
					if (instance_position(bbox_left + step, bbox_bottom, obj_solid_ddownleft)) {
						y -= modspeed - step
						break
					}
				for (step = 0; step < modspeed; step++)
					if (instance_position(bbox_left + step, bbox_top, obj_solid_dupleft)) {
						y += modspeed - step
						break
					}
				
				if (place_meeting(x, y, [obj_solid_ddownleft, obj_solid_dupleft]))
					x = xprevious
			}
		}
		
		// vertical
		if (diry != 0) {
			var allow = !place_meeting(x, y + (modspeed * diry), collisions)
			var canfriskdance = global.feature.friskdance
			if (global.feature.stickywalls and obj_input.up and obj_input.down and place_meeting(x + (modspeed * dirx), y, collisions)) {
				allow = false
				facing = Facing.Down
				canface = false
				if (!place_meeting(x, y - modspeed, array_concat(collisions, [obj_solid_ddownright, obj_solid_ddownleft])))
					canfriskdance = false
			} else if (diry == 1 and place_meeting(x, y + modspeed, [obj_solid_dupright, obj_solid_dupleft])) {
				allow = false
				canfriskdance = false
			} else if (diry == -1 and place_meeting(x, y - modspeed, [obj_solid_ddownright, obj_solid_ddownleft]))
				allow = false
			
			if (allow) {
				y += modspeed * diry
			} else {
				var friskdancing = canfriskdance and obj_input.up and obj_input.down
				if (friskdancing) {
					if (!place_meeting(x, y + (oldspeed), collisions)) {
						diry = 1
						facing = Facing.Down
						y += oldspeed
						runtimer = oldruntimer
					} else {	// speed glitch
						var x_allow = !place_meeting(x + (modspeed * dirx), y, collisions)
						if (dirx == 1 and place_meeting(x + modspeed, y, [obj_solid_ddownleft, obj_solid_dupleft]))
							x_allow = false
						else if (dirx == -1 and place_meeting(x - modspeed, y, [obj_solid_ddownright, obj_solid_dupright]))
							x_allow = false
						if (x_allow and !(obj_input.left and obj_input.right)) {
							x += modspeed * dirx
							facing = 2 - dirx
						}
					}
				} else {
					runtimer = 0
					modspeed = basespeed
					if (canface and dirx != 0 and !place_meeting(x + (modspeed * dirx), y, collisions))
						facing = 2 - dirx
				}
			}
			
			if (canface) {
				if !((dirx == -1 and facing == Facing.Left) or (dirx == 1 and facing == Facing.Right))
					facing = 1 - diry
			}
			
			// diagonal
			if (diry = 1) {  // going down
				for (step = 0; step < modspeed; step++)
					if (instance_position(bbox_right, bbox_bottom - step, obj_solid_ddownright)) {
						x -= modspeed - step
						break
					}
				for (step = 0; step < modspeed; step++)
					if (instance_position(bbox_left, bbox_bottom - step, obj_solid_ddownleft)) {
						x += modspeed - step
						break
					}
				
				if (place_meeting(x, y, [obj_solid_ddownright, obj_solid_ddownleft]))
					y = yprevious
			}
			if (diry = -1) {  // going up
				for (step = 0; step < modspeed; step++)
					if (instance_position(bbox_right, bbox_top + step, obj_solid_dupright)) {
						x -= modspeed - step
						break
					}
				for (step = 0; step < modspeed; step++)
					if (instance_position(bbox_left, bbox_top + step, obj_solid_dupleft)) {
						x += modspeed - step
						break
					}
				
				if (place_meeting(x, y, [obj_solid_dupright, obj_solid_dupleft]))
					y = yprevious
			}
		}
		
		image_speed = modspeed
		
		if (place_meeting(x, y, obj_ownpc__solid)) {
			x = xprevious
			y = yprevious
		}
		
		with (instance_place(x + (oldspeed * dirx), y + (oldspeed * diry), obj_ownpc__contact)) {
			other.x = other.xprevious
			other.y = other.yprevious
			event_user(0)
		}
	}
	
	if (obj_input.confirm)
		event_user(0)
}

global.facing = facing