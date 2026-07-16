var delay = typespeed // how much to wait for next blip

while (skips > 0) {
	var char = string_char_at(msg, ++progress)
	
	var tag = dialogue_tagcheck(msg, progress)
	if (tag != false) {
		progress += string_length(tag) + 1
		var args = string_split(tag, " ")
	}
	if (char == "^") {
		char = string_char_at(msg, ++progress)
		if (char != "0") {
			delay = real(char) * 10
		}
		usetalksound = false
	}
	
	skips -= 1
}
skips = 1 // reset skips


// move on to next blip, or finish typing
if (progress >= string_length(msg))
	done = true
else
	alarm[0] = delay