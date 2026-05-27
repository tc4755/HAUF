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

function fc_config_init() {
	fc_config_vol_master()
	fc_config_vol_music()
	fc_config_vol_sfx()
	fc_config_windowsize()
	
	var controlnames = struct_get_names(global.controls)
	for (var i = 0; i < array_length(controlnames); i++) {
		fc_config_controls(controlnames[i])
	}
}