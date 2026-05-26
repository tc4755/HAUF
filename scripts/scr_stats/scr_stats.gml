global.lvexp = [0,
	0,		// 1
	10,		// 2
	30,		// 3
	70,		// 4
	120,	// 5
	200,	// 6
	300,	// 7
	500,	// 8
	800,	// 9
	1200,	// 10
	1700,	// 11
	2500,	// 12
	3500,	// 13
	5000,	// 14
	7000,	// 15
	10000,	// 16
	15000,	// 17
	25000,	// 18
	50000,	// 19
	99999	// 20
]

function fc_stats_heal(amount) {
	var oldhp = global.save.stat.hp
	if (global.save.stat.hp < global.maxhp)
		global.save.stat.hp = min(global.save.stat.hp + amount, global.maxhp)
	
	return {
		maxed : global.save.stat.hp >= global.maxhp,
		diff : global.save.stat.hp - oldhp
	}
}

function fc_stats_lvcheck() {
	var oldlv = global.save.stat.lv
	for (var i = 20; i > 0; i--)
		if (global.save.stat.xp >= global.lvexp[i]) {
			global.save.stat.lv = i
			break
		}
	
	if (global.save.stat.lv < 20)
		global.maxhp = (global.save.stat.lv * 4) + 16
	else
		global.maxhp = 99
		
	global.atkraw = (global.save.stat.lv * 2) + 8
	global.defraw = ceil(global.save.stat.lv / 4) + 9
	fc_stats_atkdef()
	
	return global.save.stat.lv - oldlv
}

function fc_stats_atkdef() {
	var atk = 0
	var def = 0
	switch (global.save.stat.armor) {
		case Item.Bandage:		global.defit = 0		break
		case Item.FadedRibbon:	global.defit = 3		break
	}
	switch (global.save.stat.weapon) {
		case Item.Stick:		global.atkit = 0		break
		case Item.ToyKnife:		global.atkit = 3		break
	}
	
	global.atk = global.atkraw + global.atkit
	global.def = global.defraw + global.defit
}