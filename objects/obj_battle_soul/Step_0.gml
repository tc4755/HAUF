if (iframe > 0) {
	iframe--
	image_speed = 1
} else if (global.battlestate != BattleState.Fleeing) {
	image_index = 0
	image_speed = 0
}

moving = false
var active = canmove and global.battlestate == BattleState.MonTurn

switch (mode) {
	case SoulMode.Yellow:
		image_blend = c_yellow
		if (active and obj_input.confirm)
			with (instance_create_depth(x, y, depth - 1, obj_battle_soulbullet)) {
				direction = other.shootangle - 90
				x += lengthdir_x(6, direction)
				y += lengthdir_y(6, direction)
				image_angle = direction - 90
			}
	case SoulMode.Red:
		if (mode = SoulMode.Red)
			image_blend = c_red
		if (active) {
			modspeed = basespeed / (obj_input.holdcancel ? 2 : 1)
			if (obj_input.up)
				y -= modspeed
			if (obj_input.down)
				y += modspeed
			if (obj_input.left)
				x -= modspeed
			if (obj_input.right)
				x += modspeed
		}
		
		if (x != xprevious or y != yprevious)
			moving = true
	break
	/*
	case SoulMode.Blue:
		image_blend = #003cff
		if (active) {
			vspeed += 1
			if (obj_input.left)
				x -= modspeed
			if (obj_input.right)
				x += modspeed
			
			if (obj_input.up and jumptimer < 10) {
				vspeed = -6
				jumptimer++
			} else
				jumptimer = 10
		} else
			vspeed = 0
	break
	*/
}

if (global.save.stat.hp <= 0 and global.battlestate != BattleState.GameOver) {
	global.battlestate = BattleState.GameOver
	obj_battle_controller.statejustchanged = true
}

if (global.battlestate == BattleState.Fleeing and x < 40) {
	battle_end(true)
}