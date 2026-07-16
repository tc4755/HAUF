msg_no++
progress = 0

if (msg_no >= array_length(msg_txt))
	instance_destroy()
else {
	progress = 0
	done = false
	msg = msg_txt[msg_no]
	
	skips = 1
	frame = 0
	
	alarm[0] = typespeed
}