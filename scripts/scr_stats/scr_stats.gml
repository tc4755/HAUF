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

function stats_heal(amount) {
	var oldhp = global.save.stat.hp
	if (global.save.stat.hp < global.maxhp)
		global.save.stat.hp = min(global.save.stat.hp + amount, global.maxhp)
	
	return {
		maxed : global.save.stat.hp >= global.maxhp,
		diff : global.save.stat.hp - oldhp
	}
}

function stats_lvcheck() {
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
	stats_atkdef()
	
	return global.save.stat.lv - oldlv
}

function stats_atkdef() {
	global.atkit = 0
	global.defit = 0
	
	var weapon = global.items[$ global.save.stat.weapon]
	var armor = global.items[$ global.save.stat.armor]
	
	if (variable_struct_exists(weapon, "atk"))
		global.atkit += weapon.atk
	if (variable_struct_exists(armor, "atk"))
		global.atkit += armor.atk
	
	if (variable_struct_exists(weapon, "def"))
		global.defit += weapon.def
	if (variable_struct_exists(armor, "def"))
		global.defit += armor.def
	
	
	global.atk = global.atkraw + global.atkit
	global.def = global.defraw + global.defit
}