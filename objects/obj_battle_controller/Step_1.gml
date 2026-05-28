if (instance_exists(oldwriter))
	instance_destroy(oldwriter)

if (!quickmode and global.awaymonsters >= global.monamount and global.battlestate != BattleState.Outside)
	global.battlestate = BattleState.Victory