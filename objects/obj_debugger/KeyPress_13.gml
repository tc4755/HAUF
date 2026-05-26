if (!open) exit

command = string_lower(input)
output += "\n\n> " + input + "\n"
input = ""
keyboard_string = ""

switch (command) {
	case "help":
		output += @"WARNING: Some commands may crash the game.
List of commands:
  clear - Clear the console output
  owroom - Go back to overworld room

  battle - Trigger a battle
  quickbattle - Trigger a quick encounter
  battle_spareall - Spare all monsters in battle
  battle_killall - Kill all
  battle_stop - Stop battle without overlapping music

Press Esc or F7 to exit the console."
	break
	
	case "clear":
		output = output_default
	break
	
	case "owroom":
		room_goto(global.owroom)
		output += "Went to room"
	break
	
	case "battle":
		global.encounter = 10000
		output += "Encounter step should be high enough now.\nExit console to battle."
	break
	
	case "quickbattle":
		global.encounterid = EncounterID.QuickEncounterTest
		audio_pause_sound(obj_music.mus)
		instance_create_depth(0, 0, -99999, obj_battle_trans)
		output += "Quick encounter should start.\nExit console if you don't want to die."
	break

	case "battle_spareall":
		for (var i = 0; i < array_length(global.mon); i++)
			with (global.mon[i]) event_user(1)
		output += "Spared all monsters"
	break
	
	case "battle_killall":
		for (var i = 0; i < array_length(global.mon); i++)
			with (global.mon[i]) {
				hp = 0
				alarm[0] = 1
			}
		output += "Killed all monsters"
	break

	case "battle_stop":
		fc_battle_end()
		room_goto(global.owroom)
		output += "Exited battle"
	break

	default:
		output += "Unknown command."
}