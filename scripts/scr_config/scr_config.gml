#region config main
	function fc_config_vol_master() {
	    ini_open("config.ini")
		var val = ini_read_real("Config", "MasterVolume", 100)
		ini_write_real("Config", "MasterVolume", val)
		ini_close()
		
		global.vol_master = val / 100
		audio_master_gain(val / 100)
		return val
	}
	
	function fc_config_vol_music() {
	    ini_open("config.ini")
		var val = ini_read_real("Config", "MusicVolume", 100)
		ini_write_real("Config", "MusicVolume", val)
		ini_close()
	    
	    global.vol_music = (val / 100) * global.vol_master
		audio_group_set_gain(audiogroup_music, val / 100)
	    return val
	}
	
	function fc_config_vol_sfx() {
	    ini_open("config.ini")
		var val = ini_read_real("Config", "SfxVolume", 100)
		ini_write_real("Config", "SfxVolume", val)
		ini_close()
	    
	    global.vol_sfx = (val / 100) * global.vol_master
		audio_group_set_gain(audiogroup_default, val / 100)
	    return val
	}
	
	function fc_config_windowsize(resize = true) {
		ini_open("config.ini")
		var scale = ini_read_real("Config", "WindowScale", round(display_get_dpi_y() / 96))
		ini_write_real("Config", "WindowScale", scale)
		ini_close()
		
	    if (resize) {
	    	window_set_size(640 * scale, 480 * scale)
	    	window_center()
	    }
		
		return scale
	}
#endregion

#region config controls
	global.default_controls = {
		confirm : ord("Z"),
		cancel : ord("X"),
		menu : ord("C"),
		
		down : vk_down,
		right : vk_right,
		up : vk_up,
		left : vk_left,
	}
	global.controls = variable_clone(global.default_controls)
	
	function fc_getkeyname(keycode) {
		switch (keycode) {
			case vk_nokey:	return "None"
			case vk_left:	return "Left"
			case vk_right:	return "Right"
			case vk_up: 	return "Up"
			case vk_down:	return "Down"
			
			case vk_escape:		return "Escape"
			case vk_space:		return "Space"
			case vk_lalt:		return "Left Alt"
			case vk_ralt:		return "Right Alt"
			case vk_backspace:	return "Backspace"
			case vk_tab:		return "Tab"
			case 20:			return "Caps Lock"
			
			case 186:	return ";"
			case 187:	return "="
			case 188:	return ","
			case 189:	return "-"
			case 190:	return "."
			case 191:	return "/"
			case 192:	return "`"
			case 219:	return "["
			case 220:	return "\\"
			case 221:	return "]"
			case 222:	return "'"
			
			case vk_home:			return "Home"
			case vk_end:			return "End"
			case vk_delete:			return "Delete"
			case vk_insert:			return "Insert"
			case vk_pageup:			return "Page Up"
			case vk_pagedown:		return "Page Down"
			case vk_pause:			return "Pause/Break"
			case vk_printscreen:	return "Print Screen"
			case 144:				return "Num Lock"
			
			case vk_f1:		return "F1"
			case vk_f2:		return "F2"
			case vk_f3:		return "F3"
			case vk_f4:		return "F4"
			case vk_f5:		return "F5"
			case vk_f6:		return "F6"
			case vk_f7:		return "F7"
			case vk_f8:		return "F8"
			case vk_f9:		return "F9"
			case vk_f10:	return "F10"
			case vk_f11:	return "F11"
			case vk_f12:	return "F12"
			
			case vk_numpad0:	return "Numpad 0"
			case vk_numpad1:	return "Numpad 1"
			case vk_numpad2:	return "Numpad 2"
			case vk_numpad3:	return "Numpad 3"
			case vk_numpad4:	return "Numpad 4"
			case vk_numpad5:	return "Numpad 5"
			case vk_numpad6:	return "Numpad 6"
			case vk_numpad7:	return "Numpad 7"
			case vk_numpad8:	return "Numpad 8"
			case vk_numpad9:	return "Numpad 9"
			
			case vk_multiply:	return "Numpad *"
			case vk_divide:		return "Numpad /"
			case vk_add:		return "Numpad +"
			case vk_subtract:	return "Numpad -"
			case vk_decimal:	return "Numpad ."
			
			default:
				if (keycode >= ord("A") and keycode <= ord("Z"))
				or (keycode >= ord("0") and keycode <= ord("9"))
					return chr(keycode)
				
				else return "Invalid"
		}
	}
	
	function fc_config_controls(controlname, newkey) {
		if (!variable_struct_exists(global.controls, controlname)) {
			show_debug_message("Control config was given invalid control name of {0}", controlname)
			return vk_nokey
		}
		
	    ini_open("config.ini")
		var val = newkey ?? ini_read_real("Controls", controlname, global.controls[$ controlname])
		ini_write_real("Controls", controlname, val)
		ini_close()
		
		global.controls[$ controlname] = val
		return val
	}
	function fc_config_controls_reset() {
		ini_open("config.ini")
		var controlnames = struct_get_names(global.controls)
		for (var i = 0; i < array_length(controlnames); i++) {
			var controlname = controlnames[i]
			ini_write_real("Controls", controlname, global.default_controls[$ controlname])
			global.controls[$ controlname] = global.default_controls[$ controlname]
		}
		ini_close()
	}
#endregion


fc_config_vol_master()
fc_config_vol_music()
fc_config_vol_sfx()
fc_config_windowsize()

var controlnames = struct_get_names(global.controls)
for (var i = 0; i < array_length(controlnames); i++) {
	fc_config_controls(controlnames[i])
}