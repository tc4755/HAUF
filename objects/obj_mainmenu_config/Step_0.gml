if (waitingforkey) {
	if (keyboard_check_pressed(vk_control))
		waitingforkey = false
		
	else if (keyboard_check_pressed(vk_anykey)) {
		
		switch (keyboard_key) {
			case vk_enter:
				if (current_key != vk_nokey) {
					var thismenu = current_menuarray[menui]
					
					var controls = struct_get_names(global.controls)
					for (var i = 0; i < array_length(controls); i++) {
						var control = controls[i]
						if (control == thismenu.key) continue
						
						if (global.controls[$ control] == current_key) {
							var newkey = config_controls(control, thismenu.value)
							
							for (var ii = 0; ii < array_length(current_menuarray); ii++) {
								var option = current_menuarray[ii]
								if (!struct_exists(option, "key"))
									continue
								if (option.key == control) {
									option.value = newkey
								}
							}
						}
					}
					
					thismenu.value = current_key
					config_controls(thismenu.key, current_key)
				}
				waitingforkey = false
			break
			
			case vk_control:
			case vk_shift:
			break
			
			default:
				var keyname = input_getkeyname(keyboard_key)
				if (keyname != "Invalid") {
					current_key = keyboard_key
					current_keystring = keyname
				}
			break
		}
	}
	
	exit
}

if (obj_input.pressup) {
	if (menui > -1)
		menui--
	else
		menui = array_length(current_menuarray) - 1
}

if (obj_input.pressdown) {
	if (menui + 1 < array_length(current_menuarray))
		menui++
	else
		menui = -1
}

if (menui == -1 and obj_input.confirm) or (obj_input.cancel) {
	if (current_menu == "") {
		obj_input.confirm = false
		instance_destroy()
		with (obj_mainmenu_start) active = true
		with (obj_mainmenu_naming) active = true
		with (obj_mainmenu_instruction) active = true
		
		mainmenu_music_main()
	} else {
		current_menu = ""
		current_menuarray = menu_root
		menui = -1
	}
} else if (menui != -1) {
	var thismenu = current_menuarray[menui]
    
    switch (thismenu[$ "type"] ?? "") {
        case "int":
            if (obj_input.pressleft)
    			thismenu.value--
    		if (obj_input.pressright)
    			thismenu.value++
            
    		thismenu.value = max(thismenu.value, 1)
        break
        
        case "percent":
            if (obj_input.left)
    			thismenu.value--
    		if (obj_input.right)
    			thismenu.value++
            
            thismenu.value = clamp(thismenu.value, 0, 100)
        break
    }
    
    if (obj_input.confirm)
		switch (thismenu[$ "type"] ?? "") {
			case "submenu":
				current_menu = thismenu.submenu
				current_menuarray = menu_submenu[$ current_menu]
				menui = -1
			break
			
			case "key":
				current_key = vk_nokey
				current_keystring = input_getkeyname(vk_nokey)
				waitingforkey = true
			break
			
			default:
				if (struct_exists(thismenu, "apply"))
        			thismenu.apply()
		}
}