mon = global.mon[global.selectedmon]
oldhp = mon.hp
newhp = oldhp
fakehp = oldhp

barwidth = mon.hpbarwidth
halfwidth = barwidth / 2

barx = x
bary = y

if (!global.missed and global.damage > 0) {
	color = c_red
	text = string(global.damage)
	drawhpbar = true
	
	vspeed = -4
	gravity = 0.5
} else {
	color = c_ltgray
	text = "MISS"
	drawhpbar = false
}

alarm[0] = 40