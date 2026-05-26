// buttons
if (!quickmode) {
	draw_sprite(spr_battle_btnfight, highlight and button == 0, btnx[0], 432)
	draw_sprite(spr_battle_btnact, highlight and button == 1, btnx[1], 432)
	draw_sprite(spr_battle_btnitem, highlight and button == 2, btnx[2], 432)
	draw_sprite(spr_battle_btnmercy, highlight and button == 3, btnx[3], 432)
}
// stats
draw_set_font(fnt_trouble)
draw_set_colour(c_white)

var hptxt = string("{0} / {1}", global.save.stat.hp, global.maxhp)
hptxt = (global.save.stat.hp < 10 ? "0" : "") + hptxt

// stats
if (!quickmode) {
	draw_text(30, 400, string("{0}   LV {1}", global.save.stat.name, global.save.stat.lv))
	
	// hp
	draw_sprite(spr_battle_hplabel, 0, 240, 400)
	draw_text(290 + (global.maxhp * 1.2), 400, hptxt)

	// hp bar
	draw_set_colour(c_red)
	draw_rectangle(275, 400, 275 + (global.maxhp * 1.2), 420, false)
	draw_set_colour(c_yellow)
	draw_rectangle(275, 400, 275 + (global.save.stat.hp * 1.2), 420, false)
	
} else {
	draw_text(200, 400, string("LV {0}", global.save.stat.lv))

	// hp
	draw_sprite(spr_battle_hplabel, 0, 270, 400)
	draw_text(330 + (global.maxhp * 1.2), 400, hptxt)

	// hp bar
	draw_set_colour(c_red)
	draw_rectangle(310, 400, 310 + (global.maxhp * 1.2), 420, false)
	draw_set_colour(c_yellow)
	draw_rectangle(310, 400, 310 + (global.save.stat.hp * 1.2), 420, false)
}

/*
draw_set_font(fnt_battle)

draw_set_colour(highlight and button == 0 ? #ffff40 : #ff7f27)
draw_text(66, 436, "Fight")

draw_set_colour(highlight and button == 0 ? #ffff00 : #ff7f27)
draw_text(226, 436, "Act")

draw_set_colour(highlight and button == 0 ? #ffff00 : #ff7f27)
draw_text(354, 436, "Item")

draw_set_colour(highlight and button == 0 ? #ffff00 : #ff7f27)
draw_text(498, 436, "Mercy")

// name
draw_text(66, 396, global.save.stat.name)

// lv
draw_text(178, 396, "LV")
draw_text(220, 396, "?")

// hp
draw_text(290, 396, "HP")
draw_text(336 + (global.maxhp * 2) + 18, 396, string("{0}/{1}", global.save.stat.hp, global.maxhp))

// hp bar
draw_set_colour(c_red)
draw_rectangle(336, 404, 336 + (global.maxhp * 2), 424, false)
draw_set_colour(c_yellow)
draw_rectangle(336, 404, 336 + (global.save.stat.hp * 2), 424, false)
*/