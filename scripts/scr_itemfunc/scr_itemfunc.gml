// i had to recover this script with undertalemodtool

function item_add(item) {
    if (array_length(global.save.item) < global.maxitems) {
        array_push(global.save.item, item)
        return true
    } else
        return false
}

function item_get_name(which) {
	return global.iteminfo[which].name
}
function item_get_nameshort(which) {
	return global.iteminfo[which].namesh
}
function item_get_info(which) {
	return global.iteminfo[which].info
}
function item_get_droppable(which) {
	return global.iteminfo[which].droppable
}


function item_use(slot) {
	var item = -1
	if (slot < array_length(global.save.item))
   		item = global.save.item[slot]
    var dialogue = true
    var heal = 0
    var remove = true
    
    switch (item) {
        case Item.MonsterCandy:
            flavor = irandom(15)
            global.msg = ["* You ate the Monster Candy."]
            if (flavor <= 2)
                global.msg[0] += " \n* Very un-licorice-like."
            else if (flavor == 3)
                global.msg[0] += " \n* ... tastes like licorice."
            
            heal = 10
		break
		
		case Item.Bandage:
			global.msg = ["* You re-applied the bandage.\n* Still kind of gooey."]
			heal = 10
		break
        
        case Item.Stick:
            remove = false
            global.msg = ["* You threw the stick away.&^1* Then picked it back up."]
		break
		
		case Item.FadedRibbon:
            remove = false
            global.save.item[slot] = global.save.stat.armor
            global.save.stat.armor = item
            audio_play_sound(snd_equip, 1, false)
            stats_atkdef()
		break
        
        case Item.ToyKnife:
            remove = false
            global.save.item[slot] = global.save.stat.weapon
            global.save.stat.weapon = item
            audio_play_sound(snd_equip, 1, false)
            stats_atkdef()
		break
        
        default:
            remove = false
            global.msg = ["* If you are reading this,\n  I messed up somehow."]
		break
    }
    
    if (heal != 0) {
        var info = stats_heal(heal)
        audio_play_sound(snd_heal, 1, false)
        
        if (!info.maxed)
            global.msg[0] += string("&* You recovered {0} HP!", info.diff)
        else
            global.msg[0] += "&* Your HP was maxed out."
    }
    
    if (dialogue) {
        switch (item) {
            case Item.ToyKnife:
                global.msg = ["* You equipped Toy Knife."]
			break
            
            case Item.FadedRibbon:
                global.msg = ["* You equipped the ribbon."]
			break
        }
        
        if (global.battlestate == BattleState.Outside) {
            mywriter = dialogue_create()
        } else {
            global.battlestate = BattleState.Dialogue
            nextstate = BattleState.MonTalking
            obj_battle_controller.statejustchanged = true
        }
    }
    
    if (remove)
        array_delete(global.save.item, slot, 1)
}