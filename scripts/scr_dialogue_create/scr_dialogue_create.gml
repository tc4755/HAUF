/**
 * Create a dialogue box in overworld.
 * @param {real} [typer]	Which typer to use. Defaults to TyperID.Overworld.
 */
function fc_dialogue_create(_typer = TyperID.Overworld) {
	global.typer = _typer
	return instance_create_depth(0, 0, -99999, obj_dialogue_box)
}