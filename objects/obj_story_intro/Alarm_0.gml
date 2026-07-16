/// @desc init

// feather ignore GM1005
music = audio_play_sound(mus_onceuponatime, 2, false, , , 0.91)

global.msg = [
	"Long ago,^1 two races\nruled over Earth:^1\nHUMANS and MONSTERS.^6 ",
	"One day,^1 war broke\nout between the two\nraces.^6 ",
	"After a long battle,^1\nthe humans were\nvictorious.^6 ",
	"They sealed the monsters\nunderground with a magic\nspell.^6 ",
	"Many years later.^2.^2.^4 ",
	"      MT. EBOTT&         201X^9 ",
	"Legends say that those\nwho climb the mountain\nnever return.^7 ",
	"^9^5 ", // look into hole
	"^9^8 ", // trip
	"^9^8 ", // fall
	"^9^9^9^9^9^9 " // moving
]
global.typer = TyperID.Story

writer = instance_create_depth(60, 160, depth - 1, obj_dialogue_writerneo)
with (writer) {
	confirmable = false
	skippable = false
}

visible = true