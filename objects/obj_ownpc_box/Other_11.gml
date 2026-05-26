/// @desc dialogue end

if (global.choice == 0 and dialoguei++ == 0) {
	global.msg = [
		"* You have items,^1 but I'm too&  lazy.^1",
		$"* Instead,^1 you put a little&  {choose("time", "effort", "feeling")} into the box."
	]
	//dialoguebox = fc_dialogue_create()
	dialoguebox = instance_create_depth(0, 0, -999999, obj_ow_boxmenu)
	dialoguebox.boxid = boxid
} else {
	global.interacting = false
	interacting = false
}