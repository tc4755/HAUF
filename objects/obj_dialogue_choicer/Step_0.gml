if (obj_input.pressleft) {
	if (choice == 1)
		choice = 0
	else if (choice == 3)
		choice = 2
}
if (obj_input.pressright) {
	if (choice == 0 and choices > 1)
		choice = 1
	else if (choice == 2 and choices > 3)
		choice = 3
}
if (obj_input.pressup) {
	if (choice == 2)
		choice = 0
	else if (choice == 3)
		choice = 1
}
if (obj_input.pressdown and choices > 2) {
	if (choice == 0)
		choice = 2
	else if (choice == 1 and choices > 3)
		choice = 3
	else if (choice == 1)
		choice = 2
}

if (obj_input.confirm) {
	obj_input.confirm = false
	global.choice = choice
	instance_destroy()
	instance_destroy(obj_dialogue_writerneo)
	instance_destroy(obj_dialogue_writerneo)
}