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

global.facecode = {
	T0 : spr_face_tor0,
	F0 : spr_floweynice
}

global.typercode = {
	BT : TyperID.BattleFlavor,
	OW : TyperID.Overworld
}

function fc_dialogue_drawicon(icon, myx, myy) {
	switch(icon) {
		case "[Z]":
			draw_text(myx - 1, myy, "[Z]")
		break
		case "[X]":
			draw_text(myx - 1, myy, "[X]")
		break
		case "[C]":
			draw_text(myx - 1, myy, "[C]")
		break
		
		case "inf":
			draw_sprite(spr_dlicon_inf, 1, myx - 2, myy + 5)
		break
		
	}
}