target = obj_battle_fightqte_target
divisor = target.sprite_width

mon = global.mon[global.selectedmon]

flip = false
global.missed = false

image_speed = 0

hspeed = 10 + random(2)
if (flip)
	hspeed = -hspeed