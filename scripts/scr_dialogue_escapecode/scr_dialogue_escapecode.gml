global.textcolor = {
	W : c_white,		// W - white
	X : c_black,		// X - black
	R : c_red,			// R - red
	O : c_orange,		// O - orange
	Y : c_yellow,		// Y - yellow
	G : c_lime,			// G - green
	L : c_lightblue,	// L - light blue
	B : c_blue,			// B - blue
	P : c_fuchsia,		// P - purple
	p : c_pink			// p - pink
}

global.typercode = {
	BT : TyperID.BattleFlavor,
	OW : TyperID.Overworld
}

// sounds that can be played by writer
global.textsfx = {
	SV : snd_save
}

function dialogue_drawicon(icon, myx, myy) {
	switch(icon) {
		case "[Z]":
			draw_text(myx - 1, myy, $"[{input_controlname("confirm")}]")
		break
		case "[X]":
			draw_text(myx - 1, myy, $"[{input_controlname("cancel")}]")
		break
		case "[C]":
			draw_text(myx - 1, myy, $"[{input_controlname("menu")}]")
		break
		
		case "inf":
			draw_sprite(spr_dlicon_inf, 1, myx - 2, myy + 5)
		break
		
	}
}