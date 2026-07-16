/* 
 * this is where you put all the data for the CELL menu
 * 		if you're looking to change what appears in CELL menu by default,
 * 		go to scr_save
*/

global.celldata = {
	say_hi : {
		name : "Say Hi to Terrel",
		event : function() {
			global.msg = [ "\\face T0;* Hello" ]
			with (obj_ow_menu) {
				state = MenuState.Inactive
				mywriter = dialogue_create()
			}
		}
	},
	dimensional_box : {
		name : "Regular Box",
		event : function() {
			instance_create_depth(0, 0, -999999, obj_ow_boxmenu)
			audio_play_sound(snd_dimbox_open, 1, false)
			with (obj_ow_menu)
				state = MenuState.None
		}
	}
}