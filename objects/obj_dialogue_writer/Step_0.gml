var cskip = global.feature.wristband and confirmable and obj_input.holdmenu

if (confirmable and done and ((obj_input.confirm) or cskip))
	event_user(0)

if (skippable and ((obj_input.cancel and !done) or cskip)) {
	skips = string_length(msg)
	alarm[0] = 1
}