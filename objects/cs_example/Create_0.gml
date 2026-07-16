// Inherit the parent event
event_inherited();

data = [
	{
		action : function() {	// var 0 (function): what it will run
			obj_camera.following = false
			obj_camera.vspeed = 4
		},
		delay : 10, // delay until the next keyframe
		dialogue : false // should i display a dialogue box? optional, defaults to false
	},
	{
		action : function() {
			obj_camera.vspeed = 0
			with (obj_mainchara) {
				image_speed = 3
				facing = Facing.Right
				hspeed = 3
			}
		},
		delay : 20
	},
	{
		action : function() {
			with (obj_mainchara) {
				facing = Facing.Down
				hspeed = 0
				vspeed = 3
				image_speed = 3
			}
		},
		delay : 20
	},
	{
		action : function() {
			with (obj_mainchara) {
				facing = Facing.Left
				vspeed = 0
				hspeed = -3
				image_speed = 3
			}
		},
		delay : 20
	},
	{
		action : function() {
			with (obj_mainchara) {
				facing = Facing.Up
				hspeed = 0
				vspeed = -3
				image_speed = 3
			}
		},
		delay : 20
	},
	{
		action : function() {
			with (obj_mainchara) {
				hspeed = 0
				vspeed = 0
			}
			obj_camera.start_shake()
			audio_play_sound(snd_screenshake, 1, false)
			global.msg = ["\\face T0;* I am very proud of your&  cutscene,^1 little one."]
		},
		delay : 1,
		dialogue : true
	},
	{
		action : function() {
			obj_camera.vspeed = -8
		},
		delay : 5
	},
	{
		action : function() {
			obj_camera.following = true
			with (obj_mainchara) {
				facing = Facing.Right
				global.interacting = false
			}
		}
		// since this is last action, no delay
	}
]