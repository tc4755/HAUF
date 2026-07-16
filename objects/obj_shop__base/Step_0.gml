switch (state) {
    
    // main menu
	case ShopState.Main:
        
		if (statejustchanged) {
			instance_destroy(writer)
			global.msg = [justentered ? dialogue.intro : dialogue.flavor]
			global.typer = TyperID.Large
			writer = instance_create_depth(58, 260, depth - 1, obj_dialogue_writerneo)
			writer.skippable = false
			writer.confirmable = false
			statejustchanged = false
		}
        
        
		if (obj_input.pressup) {
            if (cursor.main > 0)
                cursor.main--
            else
                cursor.main = 3
        }
		if (obj_input.pressdown) {
            if (cursor.main < 3)
                cursor.main++
            else
                cursor.main = 0
        }
        
		if (obj_input.confirm) {
			var did = true
			switch (cursor.main) {
				case 0:
					buycurrentflavor = "buy_flavor"
					state = ShopState.Buy
                    cursor.buy = 0
				break
				case 1:
					//if (cansell)
					//	state = ShopState.Sell
					//else {
                        global.msg = dialogue.sell_reject
                        state = ShopState.Dialogue
                        nextstate = ShopState.Main
                    //}
				break
				case 2:
					state = ShopState.Talk
                    cursor.talk = 0
				break
				case 3:
                    global.msg = dialogue.exit_msg
					state = ShopState.Dialogue
                    nextstate = ShopState.Exiting
			}
			if (did)
				statejustchanged = true
		}
	break
    
    // buy menu
	case ShopState.Buy:
        
		if (statejustchanged) {
			instance_destroy(writer)
			global.msg = [dialogue[$ buycurrentflavor]]
			global.typer = TyperID.Large
			writer = instance_create_depth(460, 260, depth - 1, obj_dialogue_writerneo)
			writer.skippable = false
			writer.confirmable = false
			statejustchanged = false
		}
		
        
		if (obj_input.cancel) {
			state = ShopState.Main
			statejustchanged = true
		}
        
        
		if (obj_input.pressup) {
            if (cursor.buy > 0)
                cursor.buy--
            else
                cursor.buy = array_length(buydata)
        }
		if (obj_input.pressdown) {
            if (cursor.buy < array_length(buydata)) 
                cursor.buy++
            else
                cursor.buy = 0
        }
        
        if (cursor.buy >= array_length(buydata))
            shopinfo_progress = 0
        
		if (obj_input.confirm) {
			if (cursor.buy < array_length(buydata)) {
				state = ShopState.BuyPrompt
				cursor.buyprompt = 0
			} else
				state = ShopState.Main
			statejustchanged = true
		}
	break
	
    // buy menu > yes/no
	case ShopState.BuyPrompt:
        
		if (statejustchanged) {
			instance_destroy(writer)
			statejustchanged = false
		}
	
		var iwont = obj_input.cancel
        
        if ((obj_input.pressup or obj_input.pressdown) and !(obj_input.pressup and obj_input.pressdown))
            cursor.buyprompt = !cursor.buyprompt
        
		if (obj_input.confirm) {
			if (cursor.buyprompt == 0) {
                if (global.save.stat.gold >= buydata[cursor.buyprompt].price) {
                    if (array_length(global.save.item) < global.maxitems) {
                        array_push(global.save.item, buydata[cursor.buyprompt].item)
                        global.save.stat.gold -= buydata[cursor.buyprompt].price
                        buycurrentflavor = "buy_success"
                        audio_play_sound(snd_shop_buy, 1, false)
                    } else
                        buycurrentflavor = "buy_nospace"
                } else
                    buycurrentflavor = "buy_poor"
                
                state = ShopState.Buy
                statejustchanged = true
            } else
				iwont = true
		}
        
        
		if (iwont) {
			state = ShopState.Buy
			buycurrentflavor = "buy_didntbuy"
			statejustchanged = true
		}
	break
	
    // talk menu
	case ShopState.Talk:
		if (statejustchanged) {
			instance_destroy(writer)
			global.msg = [dialogue.talk_flavor]
			global.typer = TyperID.Large
			writer = instance_create_depth(460, 260, depth - 1, obj_dialogue_writerneo)
			writer.skippable = false
			writer.confirmable = false
			statejustchanged = false
		}
        
		
		if (obj_input.cancel) {
			state = ShopState.Main
			statejustchanged = true
		}
        
        
		if (obj_input.pressup) {
            if (cursor.talk > 0)
                cursor.talk--
            else
                cursor.talk = array_length(talkdata)
        }
		if (obj_input.pressdown) {
            if (cursor.talk < array_length(talkdata)) 
                cursor.talk++
            else
                cursor.talk = 0
        }
        
		if (obj_input.confirm) {
			if (cursor.talk < array_length(talkdata)) {
                nextstate = ShopState.Talk
				state = ShopState.Dialogue
                global.msg = talkdata[cursor.talk].msg
			} else {
				state = ShopState.Main
			}
            cursor.talk = 0
			statejustchanged = true
		}
	break
    
    case ShopState.Dialogue:
        if (statejustchanged) {
            instance_destroy(writer)
            global.typer = TyperID.Large
            writer = instance_create_depth(58, 260, depth - 1, obj_dialogue_writerneo)
            statejustchanged = false
        }
        if (!instance_exists(writer)) {
			state = nextstate
			statejustchanged = true
		}
    break
	
    case ShopState.Exiting:
        if (statejustchanged) {
			with (instance_create_depth(0, 0, -99999, obj_roomfade)) {
				targetroom = global.owroom
				speed_fadein = 0.08
				speed_fadeout = 0.08
				delay = 30
			}
			statejustchanged = false
		}
		music_volume -= 0.04
    break

}

audio_sound_gain(music, music_volume)