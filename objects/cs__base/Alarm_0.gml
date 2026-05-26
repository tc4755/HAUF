if (stage > array_length(data) - 1) exit

data[stage].action()

var dialogue = variable_struct_exists(data[stage], "dialogue")
if (dialogue)
	dialogue = data[stage].dialogue

if (!dialogue) {
	if (variable_struct_exists(data[stage], "delay"))
		alarm[0] = data[stage].delay
} else {
	awaitdialogue = true
	dialoguebox = fc_dialogue_create()
}

stage++