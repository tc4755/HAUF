if (global.battlestate != BattleState.MonTurn)
	instance_destroy()

direction += sin(degtorad(point_direction(x, y, soul.x, soul.y) - direction)) * random(10)
image_angle = direction
speed = min(speed + 0.2, 4)