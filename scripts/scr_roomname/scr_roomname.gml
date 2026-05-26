function fc_room_getname(fcroom) {
	switch (fcroom) {
		case room_ow_ruinstemp:
			return "Ruins - Entrance"
		
		default:
			return string("{0}", room_get_name(fcroom))
	}
}