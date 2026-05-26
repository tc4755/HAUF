

if (global.battlestate != BattleState.FightQte) {
	instance_destroy(bar)
	event_perform(global.mon[global.selectedmon], ev_user3)
	
	image_alpha -= 0.08
	image_xscale -= 0.06
	x += sprite_get_width(sprite_index) * 0.03
	if (image_xscale <= 0)
		instance_destroy()
}