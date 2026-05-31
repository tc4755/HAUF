/// @desc pre-turn

event_inherited()

if (dead)
	global.flavortext = string($"* TestMonster {myid} has low HP.^2&* Of course it would^1. It's dead.")

if (away or global.awaymonsters >= global.monamount) exit

if (lowhp)
	global.flavortext = string("* TestMonster {0} has low HP.", myid)

battle_boxsize_general(264, 180)
battle_box_centersoul()


global.typer = TyperID.SpeechBubble
global.canconfirmtext = true
global.instawrite = false

global.msg = [".^1.^1."]
if (justacted and lastaction == 1)
	global.msg = ["My Id\nIs " + string(myid)]

var blcon_x = x + (sprite_width / 2) - 10
var blcon_y = y - sprite_height + 10
var blcon_depth = obj_battle_box.depth - 1

with (instance_create_depth(blcon_x, blcon_y, blcon_depth, obj_battle_speechbubble_small)) {
	image_index = 1
}