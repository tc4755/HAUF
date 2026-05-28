if (stage > array_length(data) - 1) {
	instance_destroy()
	exit
}

data[stage].action()

var dialogue = variable_struct_exists(data[stage], "dialogue")
if (dialogue)
	dialogue = data[stage].dialogue

if (!dialogue) {
	if (variable_struct_exists(data[stage], "delay"))
		alarm[0] = data[stage].delay
	else
		alarm[0] = 1
} else {
	awaitdialogue = true
	dialoguebox = dialogue_create()
}

stage++