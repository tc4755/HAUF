/// @desc text confirm

show_debug_message("confirmed")

msgid++
progress = 0

if (msgid >= array_length(msgs))
	instance_destroy()
else {
	frame = 0
	progress = 0
	done = false
	msg = msgs[msgid]
	skips = 1
	alarm[0] = typespeed
	alarm[1] = auto
}