target = global.mon[global.selectedmon]

barcount = 1

global.damage = 0

bar = instance_create_depth(x - 9, y, depth - 1, obj_battle_fightqte_bar)

var flip_reticle = false
var speed_range = 1

switch (global.items[$ global.save.stat.weapon][$ "reticle_type"] ?? "normal") {
	case "normal":
		speed_range = random_range(10, 12)
	break
	
	case "toyknife":
		speed_range = random_range(12, 15)
		flip_reticle = choose(true, false)
	break
}


if (!flip_reticle) { // normal
	with (bar) {
		hspeed = speed_range
	}
} else { // flip
	with (bar) {
		flip = true
		x = other.x + 563
		hspeed = -speed_range
	}
}