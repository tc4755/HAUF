# Encounters

Encounters are groups of monsters.  
You can have as many monsters as you would like in an encounter, but
one with more than 8 monsters will be super difficult to play...  
Slot numbers start at 0, so `mon[0]` is the first monster, not the "zeroth" one.

You can also make empty encounters.  
Unless the encounter is marked as quick, the player will instantly win.  
This functionality can be used for a "But nobody came" message.

## Creating them

First, you will want to create a new `EncounterId` at `/scripts/battle/scr_battle_enums`.  
Then you will want to define a new encounter case at
`/.../scr_battle_encountersetup`.  
For example:
```gml
case EncounterId.TwoFroggits:
	global.flavortext = "* A pair of Froggits hop& towards you."
	music = audio_play_sound(mus_enemyapproaching, 2, true) // priority 2 to avoid sudden silence
	global.mon\[0\] = instance_create_depth(166, 240, 10, obj_battlemon_froggit)
	global.mon\[1\] = instance_create_depth(368, 240, 10, obj_battlemon_froggit)
break
```
You can put any code you want in these cases. It will run when the encounter is initializing.

## Quick encounters

Quick encounters are single-turn encounters, usually with no monsters.

In Undertale, they are used by Undyne during the bridge escape, and the overworld lasers.

You can create one by setting `quickmode` to `true`, and setting the battle box size (if you want). For example:
```gml
case EncounterId.MyQuickEncounter:
	quickmode = true
				
	battle_boxsize_general(264, 180)
	battle_box_centersoul()
	instance_create_depth(0, 200, obj_battle_box.depth - 1, obj_bltptn_myquickencountercontroller)
break
```

The encounter won't end by itself.  
So use a bullet pattern as its controller,
with an alarm set to run `battle_end()`.