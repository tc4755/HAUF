/// @description refresh writer

if (instance_exists(writer)) {
	if (global.feature.battle_menu_overlap)
		oldwriter = writer
	else
		instance_destroy(writer)
}

global.typer = TyperID.BattleFlavor

var wx = (global.boxsize.x1) + 15
var wy = (global.boxsize.y1) + 15

if (!transitioning) switch (global.battlestate) {
	case BattleState.Buttons:
		global.instawrite = false
		global.canconfirmtext = false
		global.msg = [global.flavortext]
		writer = instance_create_depth(wx, wy, depth - 1, obj_dialogue_writer)
		writer.skippable = false
	break
	
	case BattleState.Dialogue:
		global.instawrite = false
		global.canconfirmtext = true
		writer = instance_create_depth(wx, wy, -1000, obj_dialogue_writer)
	break
	
	case BattleState.FightMonSelect:
	case BattleState.ActMonSelect:
		global.msg = [""]		// message change
		for (var i = 0; i < global.monamount; i++) {
			if (global.mon[i] == noone or global.mon[i].away) {
				global.msg[0] += "&"
				continue
			}
			if (global.mon[i].spareable)
				global.msg[0] += "\\c" + global.feature.sparecolor
			else
				global.msg[0] += "\\cW"
			
			var myname = global.mon[i].myname
			if (instance_number(global.mon[i].object_index) > 1) {
				var place = 0
				for (var ii = 0; ii < i; ii++)
					if (global.mon[ii].object_index == global.mon[i].object_index)
						place++
				myname += " " + chr(65 + place)
			}
			
			global.msg[0] += "   * " + myname + "&"
		}
	case BattleState.ActSelect:
	case BattleState.Mercy:
	case BattleState.Fleeing:
		global.typer = TyperID.BattleMenu
		global.instawrite = true
		global.canconfirmtext = false
		writer = instance_create_depth(wx, wy, depth - 1, obj_dialogue_writer)
	break
	
	case BattleState.ItemSelect:
		global.typer = TyperID.BattleMenu
		global.instawrite = true
		global.canconfirmtext = false
		global.msg = ["   "]
		for (var i = 0; i < (page < maxpage ? 4 : ((array_length(global.save.item) - 1) % 4) + 1); i++) {
			var name = string("* {0}", item_get_nameshort(global.save.item[i + (page * 4)]))
			global.msg[0] += name + string_repeat(" ", 15 - string_length(name))
			if (i == 1)
				global.msg[0] += "&   "
		}
		global.msg[0] += string_repeat("&", 2 - string_count("&", global.msg[0]))
		global.msg[0] += string("                     PAGE {0}", page + 1)
		
		writer = instance_create_depth(wx, wy, depth - 1, obj_dialogue_writer)
	break
	
	case BattleState.Victory:
		global.instawrite = false
		global.canconfirmtext = false
		writer = instance_create_depth(wx, wy, depth - 1, obj_dialogue_writer)
	break
}