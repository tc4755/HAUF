if (awaitdialogue and !instance_exists(dialoguebox)) {
	awaitdialogue = false
	if (variable_struct_exists(data[stage], "delay"))
		alarm[0] = data[stage].delay
	else
		alarm[0] = 1
}