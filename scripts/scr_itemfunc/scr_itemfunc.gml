function item_add(item) {
    if (array_length(global.save.item) < global.maxitems) {
        array_push(global.save.item, item)
        return true
    } else
        return false
}

function item_get_name(which) {
	return global.items[$ which][$ "name"] ?? which
}
function item_get_nameshort(which) {
	return which
}
function item_get_info(which) {
	return global.items[$ which].desc
}
function item_get_droppable(which) {
	return global.items[$ which][$ "droppable"] ?? true
}


function item_use(slot) {
	if (slot < array_length(global.save.item) and variable_struct_exists(global.items, global.save.item[slot])) {
		var itemid = global.save.item[slot]
		var item = global.items[$ itemid]
		
		if (variable_struct_exists(item, "use"))
			item.use()
		
		if (variable_struct_exists(item, "heal")) {
			var info = stats_heal(item.heal)
	        audio_play_sound(snd_heal, 1, false)
	        
	        if (!info.maxed)
	            global.msg[0] += $"\n* You recovered {info.diff} HP!"
	        else
	            global.msg[0] += "\n* Your HP was maxed out."
		}
		
		var equippable = variable_struct_exists(item, "equippable") and item.equippable != false
		if (equippable) {
			global.save.item[slot] = global.save.stat[$ item.equippable]
            global.save.stat[$ item.equippable] = itemid
			
            audio_play_sound(snd_equip, 1, false)
            stats_atkdef()
		}
		if (item[$ "consumable"] ?? !equippable) {
			array_delete(global.save.item, slot, 1)
		}
		
		if (global.battlestate == BattleState.Outside) {
            mywriter = dialogue_create()
        } else {
            global.battlestate = BattleState.Dialogue
            nextstate = BattleState.MonTalking
            obj_battle_controller.statejustchanged = true
        }
	}
	else {
		global.msg = ["* If you are reading this,\n  I messed up somehow."]
		mywriter = dialogue_create()
	}
}