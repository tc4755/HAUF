if (waitingforkey) exit

if (obj_input.pressup and menui > -1)
	menui--

if (obj_input.pressdown) {
	//var tmax = (current_menu == "") ? array_length(menu_root) : array_length(menu_submenu[$ current_menu])
	if (menui + 1 < array_length(current_menustruct))
		menui++
}

if (menui == -1) {
    if (obj_input.confirm) {
		if (current_menu == "") {
	        obj_input.confirm = false
	        instance_destroy()
	        with (obj_mainmenu_start) active = true
	        with (obj_mainmenu_naming) active = true
		} else {
			current_menu = ""
			current_menustruct = menu_root
			menui = -1
		}
    }
} else {
	var thismenu = current_menustruct[menui]
    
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
				current_menustruct = menu_submenu[$ current_menu]
				menui = -1
			break
			
			case "key":
				waitingforkey = true
			break
			
			default:
				if (struct_exists(thismenu, "apply"))
        			thismenu.apply()
		}
}