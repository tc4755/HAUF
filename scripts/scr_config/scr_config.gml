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
	global.controls = {
		confirm : ord("Z"),
		cancel : ord("X"),
		menu : ord("C"),
		
		down : vk_down,
		right : vk_right,
		up : vk_up,
		left : vk_left,
	}
	
	function fc_getkeyname(keycode) {
		switch (keycode) {
			case vk_nokey:	return "No Key"
			case vk_left:	return "Left"
			case vk_right:	return "Right"
			case vk_up: 	return "Up"
			case vk_down:	return "Down"
			
			case vk_enter:		return "Enter"
			case vk_escape:		return "Escape"
			case vk_space:		return "Space"
			case vk_shift:		return "Shift"
			case vk_control:	return "Control"
			case vk_alt:		return "Alt"
			case vk_backspace:	return "Backspace"
			case vk_tab:		return "Tab"
			
			case vk_home:			return "Home"
			case vk_end:			return "End"
			case vk_delete:			return "Delete"
			case vk_insert:			return "Insert"
			case vk_pageup:			return "Page Up"
			case vk_pagedown:		return "Page Down"
			case vk_pause:			return "Pause/Break"
			case vk_printscreen:	return "Print Screen"
			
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
			
			case vk_multiply:	return "Numpad Multiply"
			case vk_divide:		return "Numpad Divide"
			case vk_add:		return "Numpad Add"
			case vk_subtract:	return "Numpad Subtract"
			case vk_decimal:	return "Numpad Decimal"
			
			default:	return chr(keycode)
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
#endregion


fc_config_vol_master()
fc_config_vol_music()
fc_config_vol_sfx()
fc_config_windowsize()

var controlnames = struct_get_names(global.controls)
for (var i = 0; i < array_length(controlnames); i++) {
	fc_config_controls(controlnames[i])
}