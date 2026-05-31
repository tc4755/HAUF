draw_set_halign(fa_left)
// box outline
draw_set_colour(c_white)
draw_rectangle(0, 240, 640, 480, false)
// box inner
draw_set_colour(c_black)
draw_rectangle(8, 248, 633, 473, false)
draw_set_colour(c_white)

if (state != ShopState.Dialogue and state != ShopState.Exiting) {
    // separator
    draw_rectangle(420, 248, 427, 473, false)
    
	draw_set_halign(fa_left)
	draw_text(460, 420, string("{0}G", global.save.stat.gold))
	draw_set_halign(fa_right)
	draw_text(602, 420, string("{0}/{1}", array_length(global.save.item), global.maxitems))
	draw_set_halign(fa_left)
}

switch (state) {
	case ShopState.Main:
		draw_set_font(fnt_large)
		draw_text(480, 260, "Buy")
		draw_text(480, 300, "Sell")
		draw_text(480, 340, "Talk")
		draw_text(480, 380, "Exit")
		
		draw_sprite_ext(spr_ow_soul, 0, 450, 268 + (cursor.main * 40), 2, 2, 0, c_red, 1)
	break
	
	case ShopState.Buy:
	case ShopState.BuyPrompt:
		if (cursor.buy < array_length(buydata)) {
			var infoy = shopinfo_pos * 162
			
			if (!surface_exists(shopinfo_surface))
				shopinfo_surface = surface_create(220, 240)
			surface_set_target(shopinfo_surface)
			draw_clear_alpha(c_black, 0)
			
			draw_set_colour(c_white)
			draw_rectangle(0, 240 - infoy, 220, 240, false)
			draw_set_colour(c_black)
			if (infoy > 7)
				draw_rectangle(8, 248 - infoy, 213, 240, false)
			
			draw_set_colour(c_white)
			draw_text(28, 268 - infoy, buydata[cursor.buy].info)
			
			surface_reset_target()
			draw_surface(shopinfo_surface, 420, 0)
		}
		
		for (var i = 0; i < min(array_length(buydata) + 1, 5); i++) {
			if (i < array_length(buydata)) {
				draw_set_colour(buydata[i][$ "labelcolor"] ?? c_white)
				draw_text(60, 260 + (i * 40), buydata[i].label)
			} else {
				draw_set_colour(c_white)
				draw_text(60, 260 + (array_length(buydata) * 40), "Exit")
			}
		}
		draw_set_colour(c_white)
		
		if (state = ShopState.Buy)
			draw_sprite_ext(spr_ow_soul, 0, 30, 268 + (cursor.buy * 40), 2, 2, 0, c_red, 1)
		else {
			draw_text(460, 260, "Buy it for")
			draw_text(460, 290, string("{0}G ?", buydata[cursor.buy].price))
			draw_text(480, 340, "Yes")
			draw_text(480, 370, "No")
			draw_sprite_ext(spr_ow_soul, 0, 450, 348 + (cursor.buyprompt * 30), 2, 2, 0, c_red, 1)
		}
	break
	
	case ShopState.Talk:
		for (var i = 0; i < min(array_length(talkdata) + 1, 5); i++) {
			if (i < array_length(talkdata)) {
				draw_set_colour(talkdata[i][$ "labelcolor"] ?? c_white)
				draw_text(60, 260 + (i * 40), talkdata[i].label)
			} else {
				draw_set_colour(c_white)
				draw_text(60, 260 + (array_length(talkdata) * 40), "Exit")
			}
		}
		draw_sprite_ext(spr_ow_soul, 0, 30, 268 + (cursor.talk * 40), 2, 2, 0, c_red, 1)
	break
}