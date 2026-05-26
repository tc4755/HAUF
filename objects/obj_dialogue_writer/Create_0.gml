msgid = 0
for (var i = 0; i < array_length(global.msg); i++)
	msgs[i] = global.msg[i]

instant = global.instawrite
confirmable = global.canconfirmtext
skippable = global.canskiptext
auto = 0

tx = 0
ty = 0

typer = global.typer

face = noone

shake = 0
wave = 0

typespeed = 1
skips = 1

spacingx = 8
spacingy = 18
sounds = []

frame = 0

fc_dialogue_typersetup(typer)
textcolor = basecolor

if (!instant) {
	progress = 0
	done = false
	msg = msgs[msgid]
	alarm[0] = typespeed
} else {
	msg = msgs[msgid]
	progress = string_length(msg)
	done = true
}

alarm[2] = 1