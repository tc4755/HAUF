/**
 * Create a dialogue box in overworld.
 * @param {real} [typer]	Which typer to use. Defaults to TyperID.Overworld.
 */
function dialogue_create(_typer = TyperID.Overworld) {
	global.typer = _typer
	return instance_create_depth(0, 0, -99999, obj_dialogue_box)
}

/**
 * Prepare choicer for generic yes/no question. When using this, put 9 spaces before "Yes" and before "No". Choice 0 is yes, 1 is no
 * @param {real} [row]	Which row (from 0) the soul will be put on. Defaults to 2.
 */
function dialogue_choicerpreset_yesno(_row = 2) {
	global.choices = [
		[9, 2], // x, y
		[21, 2],
	]
}