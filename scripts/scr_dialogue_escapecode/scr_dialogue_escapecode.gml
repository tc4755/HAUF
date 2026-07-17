global.textcolor = {
	white:		c_white,
	black:		c_black,
	red:		c_red,
	orange:		c_orange,
	yellow:		c_yellow,
	green:		c_lime,
	lightblue:	c_lightblue,
	blue:		c_blue,
	purple:		c_fuchsia,
	pink:		c_pink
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

/**
 *  Check for a tag at this point of the string. If there is one, it will return contents, otherwise return false.
 */
function dialogue_tagcheck(str, pos) {
	if (string_char_at(str, pos) == "\\") {
		pos += 1
		var end_pos = string_pos_ext(";", str, pos)
		
		return string_copy(str, pos, end_pos - pos)
	} else {
		return false
	}
}