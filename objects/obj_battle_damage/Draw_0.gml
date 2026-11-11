if (text != "MISS") {
	var txlen = string_length(text)
	for (var i = 0; i < txlen; i++) {
		var ch = string_char_at(text, i)
		draw_sprite_ext(spr_battle_damagenumber, ch, x + (i * 32) - (txlen * 16) - 4, y - 36, 1, 1, 0, color, 1)
	}
	
	if (y > bary) {
		y = bary
		gravity = 0
		vspeed = 0
	}
	
	if (drawhpbar) {
		if (fakehp > newhp)
			fakehp -= global.damage / 16
		else
			fakehp = newhp
		
		for (var i = 0; i < global.monamount; i++)
			if (global.mon[i] != noone and !global.mon[i].away) {
				draw_set_color(c_dkgray)
				draw_rectangle(barx - halfwidth, bary, barx + halfwidth, bary + 12, false)
				draw_set_color(c_lime)
				if (fakehp > 0)
					draw_rectangle(barx - halfwidth, bary, (x - halfwidth) + (fakehp * (barwidth / mon.maxhp)), bary + 12, false)
			}
	}
} else {
	draw_sprite_ext(spr_battle_damagemiss, 0, x, y - 36, 1, 1, 0, color, 1)
}