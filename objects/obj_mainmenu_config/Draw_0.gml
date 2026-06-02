draw_set_color(c_black)
draw_set_font(fnt_overworld)
draw_rectangle(0, 0, room_width, room_height, false)

draw_set_color(c_white)
draw_set_halign(fa_center)
draw_text_transformed(160, 10, "~ SETTINGS ~", 2, 2, 0)
draw_set_halign(fa_left)

var optiony = 56

draw_set_color(menui == -1 ? c_yellow : c_white)
draw_text(50, optiony, current_menu == "" ? "EXIT" : "BACK")
optiony += 20

for (var i = 0; i < array_length(current_menuarray); i++) {
    var thismenu = current_menuarray[i]
    var selected = menui == i
    
    draw_set_color(selected ? c_yellow : c_white)
    draw_text(50, optiony, thismenu.name)
    
    switch (thismenu[$ "type"] ?? "") {
        case "int":
            draw_text(180 - (selected * 9), optiony, string(selected ? "< {0} >" : "{0}", thismenu.value))
        break
        
        case "percent":
            draw_text(180 - (selected * 9), optiony, string(selected ? "< {0}% >" : "{0}%", thismenu.value))
        break
		
		case "key":
			if (waitingforkey and selected)
				draw_text(180, optiony, $"[ New Key: {current_keystring} ]")
			else
				draw_text(180, optiony, $"[{input_getkeyname(thismenu.value)}]")
		break
    }
	
	if (thismenu[$ "br"] ?? false)
    	optiony += 20
	else
		optiony += 16
}

draw_set_halign(fa_center)
draw_set_colour(c_grey)

if (current_menu == "")
	draw_text_transformed(160, 216, $"(Press [{input_controlname("confirm")}] to apply option)", 1, 1, 0)

if (waitingforkey)
	draw_text_transformed(160, 216, "(Press [Enter] to apply / [Control] to cancel)", 1, 1, 0)

draw_set_halign(fa_left)