/// @description interaction

var interactedobject = noone
var targetobj = obj_ownpc__interact

switch (facing) {
	case Facing.Right:
		interactedobject = collision_rectangle(x + (sprite_width / 2) - 10, y + (sprite_height / 2) - 30, x + sprite_width + 5, y + sprite_height - 30, targetobj, 0, 1)
	break 
	case Facing.Left:
		interactedobject = collision_rectangle(x + (sprite_width / 2) - 10, y + (sprite_height / 2) - 27, x - 25, y + sprite_height - 27, targetobj, 0, 1)
	break
	case Facing.Down:
		interactedobject = collision_rectangle(x - 6, y - 10, x + sprite_width - 14, y + sprite_height - 15, targetobj, 0, 1)
	break
	case Facing.Up:
		interactedobject = collision_rectangle(x - 6, (y + sprite_height - 35), x + sprite_width - 14, y - 22, targetobj, 0, 1)
}
with (interactedobject) {
	switch (facing) {
		case Facing.Right:
			facing = Facing.Left
		break
		case Facing.Left:
			facing = Facing.Right
		break
		case Facing.Down:
			facing = Facing.Up
		break
		case Facing.Up:
			facing = Facing.Down
	}
	
	event_user(0)
}