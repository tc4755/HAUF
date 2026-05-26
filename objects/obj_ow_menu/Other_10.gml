/// @desc get save data

if (file_exists(global.currentsave)) {
	var sv = fc_save_get()
	data = {
		name : sv.stat.name,
		lv : sv.stat.lv,
		time : sv.game.time,
		roomname : fc_room_getname(sv.game.roomid)
	}
	
	var minute = floor(data.time / (30 * 60))
	var second = string_replace(string_format(floor(data.time / 30) % 60, 2, 0), " ", "0")
	timetx = string("{0}:{1}", minute, second)
} else {
	data = {
		name : "EMPTY",
		lv : 0,
		time : 0,
		roomname : "--",
	}
	timetx = "0:00"
}