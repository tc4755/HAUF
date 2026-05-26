/// @desc monster turn init
event_inherited();

alarm[2] = 120

if (spared and confused) {
	vspeed = -20
	hspeed = -((room_width / 2) - x) / 15
	gravity = 2

	global.flavortext = "* TestMonster " + string(myid + 1) + " jumped away."
	confused = false
}

// create bullet pattern
if (!away) {
	instance_create_depth(x, 160, obj_battle_box.depth - 1, obj_blt_test)
}