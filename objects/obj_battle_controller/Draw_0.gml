if (global.battlestate = BattleState.FightMonSelect and !transitioning) {
	var offset = 209
	for (var i = 0; i < global.monamount; i++)
		if (global.mon[i] != noone and !global.mon[i].away)
			offset = max(offset, 209 + string_width(global.mon[i].myname))
	
	for (var i = 0; i < global.monamount; i++)
		if (global.mon[i] != noone and !global.mon[i].away) {
			var ypos = global.boxsize.y1 + 25 + (i * 32)
			draw_set_color(c_red)
			draw_rectangle(offset, ypos, offset + 100, ypos + 16, false)
			draw_set_color(c_lime)
			draw_rectangle(offset, ypos, offset + ((global.mon[i].hp / global.mon[i].maxhp) * 100), ypos + 16, false)
		}
}