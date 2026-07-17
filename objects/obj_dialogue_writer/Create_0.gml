// basic
msg_txt = variable_clone(global.msg) // array of message text
msg_no = 0	// current message number

// typing behavior
instant = global.instawrite // instantly show the first message?
confirmable = true
skippable = true

global.instawrite = false

// typer basics
typer = global.typer
face = noone // faceplate. if noone, don't show one

offset_x = 0 // text offset, on top of x and y
offset_y = 0

// typer styling
spacing_x = 8	// monospace spacing
spacing_y = 18

dialogue_typersetup(typer) // get other variables

// other
skips = 1 // how many letters to type over in one alarm
frame = 0 // frame timer for waving animation, etc

// prepare
progress = 0			// how many characters have been typed so far
done = false			// is the message finished typing?
msg = msg_txt[msg_no]	// current message text
alarm[0] = typespeed	// now, start typing

alarm[1] = global.autoconfirm
global.autoconfirm = 0

if (instant) {
	progress = string_length(msg)
	done = true
}