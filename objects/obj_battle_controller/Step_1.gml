for (var i = 0; i < array_length(oldwriters); i++) {
	if (instance_exists(oldwriters[i]))
		instance_destroy(oldwriters[i])
}
oldwriters = []

if (!quickmode and global.awaymonsters >= global.monamount and global.battlestate != BattleState.Outside)
	global.battlestate = BattleState.Victory