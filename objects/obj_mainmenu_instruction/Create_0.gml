origin_y = 20 - 5
tips_y = 50 - 10
tips = [
	$"[{input_controlname("confirm")} or ENTER] - Confirm",
	$"[{input_controlname("cancel")} or SHIFT] - Cancel",
	$"[{input_controlname("menu")} or CTRL] - Menu (In-game)",
	"[F4] - Fullscreen",
	"[F2] - Screenshot",
	"[Hold ESC] - Quit",
	"When HP is 0, you lose."
]

option = 0

active = true

mainmenu_music_main()