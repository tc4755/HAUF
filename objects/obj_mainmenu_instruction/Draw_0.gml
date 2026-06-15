if (!active) exit

draw_set_colour(c_ltgray)
draw_set_font(fnt_overworld)

draw_text(85, 20, " --- Instruction ---")

draw_text(85, 50, $"[{input_controlname("confirm")} or ENTER] - Confirm")
draw_text(85, 68, $"[{input_controlname("cancel")} or SHIFT] - Cancel")
draw_text(85, 86, $"[{input_controlname("menu")} or CTRL] - Menu (In-game)")
draw_text(85, 104, "[F4] - Fullscreen")
draw_text(85, 122, "[Hold ESC] - Quit")
draw_text(85, 140, "When HP is 0, you lose.")

draw_set_colour(option == 0 ? c_yellow : c_white)
draw_text(85, 172, "Begin Game")
draw_set_colour(option == 1 ? c_yellow : c_white)
draw_text(85, 192, "Settings")

draw_set_colour(c_gray)
draw_set_font(fnt_crypt)
draw_set_halign(fa_center)
draw_text(160, 229, $"HAUF v{GM_version} by tc4755 - UNDERTALE by Toby Fox")
draw_set_halign(fa_left)