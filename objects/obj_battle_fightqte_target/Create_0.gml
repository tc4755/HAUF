target = global.mon[global.selectedmon]

barcount = 1

global.damage = 0

bar = instance_create_depth(x - 9, y, depth - 1, obj_battle_fightqte_bar)

var wflip = false
var sprange = 1
switch (global.save.stat.weapon) {
	case Item.ToyKnife:
		wflip = true
		sprange = random_range(12, 15)
	break
	default:
		sprange = random_range(10, 12)
}

if !(wflip and choose(true, false)) { // normal
	with (bar) {
		hspeed = sprange
	}
} else { // flip
	with (bar) {
		flip = true
		x = other.x + 563
		hspeed = -sprange
	}
}