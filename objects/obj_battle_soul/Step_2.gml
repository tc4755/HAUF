if ((global.battlestate == BattleState.MonTurn)) {
	x = min(max(x, box.boxsize.x1 + (sprite_width / 2)), box.boxsize.x2 - (sprite_width / 2) + 1)
	y = min(max(y, box.boxsize.y1 + (sprite_height / 2)), box.boxsize.y2 - (sprite_height / 2) + 1)
	
	if (y >= box.boxsize.y2 - (sprite_height / 2) + 1)
		jumptimer = 0
}