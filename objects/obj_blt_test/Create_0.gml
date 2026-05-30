event_inherited()

atk = 6

soul = obj_battle_soul

move_towards_point(soul.x, soul.y, 3)
image_angle = direction

alarm[0] = 120

if (choose(true, false)) {
	type = BulletType.Yellow
	//image_blend = c_yellow
}