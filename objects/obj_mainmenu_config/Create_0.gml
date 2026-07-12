menu_root = [
    {
        name : "MASTER VOLUME",
        type : "percent",
        value : config_vol_master(),
        
        apply : method(other, function() {
            ini_open("config.ini")
			ini_write_real("Config", "MasterVolume", menu_root[menui].value)
            config_vol_master()
			audio_play_sound(snd_click, 1, false, global.vol_master)
        })
    },
    {
        name : "MUSIC VOLUME",
        type : "percent",
        value : config_vol_music(),
        
        apply : method(other, function() {
            ini_open("config.ini")
			ini_write_real("Config", "MusicVolume", menu_root[menui].value)
            config_vol_music()
			audio_play_sound(snd_click, 1, false, global.vol_music)
        })
    },
    {
        name : "SFX VOLUME",
        type : "percent",
        value : config_vol_sfx(),
        
        apply : method(other, function() {
            ini_open("config.ini")
			ini_write_real("Config", "SfxVolume", menu_root[menui].value)
            config_vol_sfx()
			audio_play_sound(snd_click, 1, false, global.vol_sfx)
        }),
		
		br : true
    },
    {
        name : "WINDOW SCALE",
        type : "int",
        value : config_windowsize(false),
        
        apply : method(other, function() {
            ini_open("config.ini")
			ini_write_real("Config", "WindowScale", menu_root[menui].value)
			config_windowsize()
        }),
		
		br : true
    },
	{
		name : "CONTROLS",
		type : "submenu",
		submenu : "controls"
	}
]

menu_submenu = {
	controls : [
		{
			name : "CONFIRM",
			type : "key",
			
			key : "confirm",
			value : config_controls("confirm"),
		},
		{
			name : "CANCEL",
			type : "key",
			
			key : "cancel",
			value : config_controls("cancel"),
		},
		{
			name : "MENU",
			type : "key",
			
			key : "menu",
			value : config_controls("menu"),
			
			br : true
		},
		{
			name : "DOWN",
			type : "key",
			
			key : "down",
			value : config_controls("down"),
		},
		{
			name : "RIGHT",
			type : "key",
			
			key : "right",
			value : config_controls("right"),
		},
		{
			name : "UP",
			type : "key",
			
			key : "up",
			value : config_controls("up"),
		},
		{
			name : "LEFT",
			type : "key",
			
			key : "left",
			value : config_controls("left"),
			
			br : true
		},
		{
			name : "RESET TO DEFAULT",
			
			apply : method(other, function() {
				config_controls_reset()
				for (var i = 0; i < array_length(current_menuarray); i++) {
					var thismenu = current_menuarray[i]
					
					if (struct_exists(thismenu, "type") and thismenu.type == "key")
						thismenu.value = global.controls[$ thismenu.key]
				}
			})
		}
	]
}

menui = -1

current_menu = "" // "" for root. if anything else then submenu
current_menuarray = menu_root

waitingforkey = false
current_key = vk_nokey
current_keystring = input_getkeyname(vk_nokey)

with (obj_music) {
	if (audio_exists(mus)) audio_stop_sound(mus)
	mus = audio_play_sound(mus_config, 2, true)
}