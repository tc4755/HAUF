function save_new(newname) {
	global.save = {
		// general game data
		game : {
			time : 0,
			roomid : room_ow_ruinstemp,
			currentarea : "ruins",
			cancell : true,
		},
		
		// items the player is holding
		item : [],
		
		// boxes
		storage : {
			box : [
				Item.MonsterCandy
			]
		},
		
		// player's general stats
		stat : {
			name : newname,
			gold : 0,
			xp : 0,
			lv : 1,
			hp : 20,
			weapon : Item.Stick,
			armor : Item.Bandage,
		},
		
		// things the player did in battle
		battlemoral : {
			kills : 0,
			spares : 0,
			flees : 0,
			killedlast : false,
			sparedlast : false,
			fledlast : false
		},
		
		// celldata items the player can call by default
		cell : [
			"say_hi",
			"dimensional_box"
		],
		
		//
		areas : {
			ruins : {
				population : 20,
				story : {
					candiestook : 0,
					tookribbon : false,
					tookknife : false
				}
			}
		}
	}
	
	stats_lvcheck()
	room_goto(global.save.game.roomid)
}

function save_get() {
	var file = buffer_load(global.currentsave)
	var jsave = buffer_read(file, buffer_text)
	buffer_delete(file)
	return json_parse(jsave)
}

function save_save() {
	var file = file_text_open_write(global.currentsave)
	var save = json_stringify(global.save, true)
	file_text_write_string(file, save)
	file_text_close(file)
}

function save_load() {
	if (file_exists(global.currentsave))
		global.save = save_get()
	stats_lvcheck()
	
	with (obj_music) {
		audio_stop_sound(mus)
		volume = 1
		fade = 0
	}
	
	room_goto(global.save.game.roomid)
	global.roomreset = true
}