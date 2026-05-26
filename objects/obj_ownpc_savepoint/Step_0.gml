if (interacting)
	if (!instance_exists(dialoguebox)) {
		//global.interacting = false
		interacting = false
		obj_ow_menu.state = MenuState.Save
	}