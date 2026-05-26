var hit = true

switch (type) {
	case BulletType.White:
	case BulletType.Yellow:
		event_user(0)
	break
	
	case BulletType.Green:
		event_user(1)
	break
	
	case BulletType.Blue:
		if (obj_battle_soul.moving)
			event_user(0)
	break
	
	case BulletType.Orange:
		if (!obj_battle_soul.moving)
			event_user(0)
	break
}

if (fragile)
	instance_destroy()