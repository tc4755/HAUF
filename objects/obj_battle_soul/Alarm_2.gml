/// @desc shatter

instance_destroy()

instance_create_depth(x - 6, y - 8, depth, obj_battle_soulshard)
instance_create_depth(x - 6, y - 4, depth, obj_battle_soulshard)
instance_create_depth(x - 6, y, depth, obj_battle_soulshard)
instance_create_depth(x + 4, y - 8, depth, obj_battle_soulshard)
instance_create_depth(x + 4, y - 4, depth, obj_battle_soulshard)
instance_create_depth(x + 4, y, depth, obj_battle_soulshard)

obj_battle_soulshard.image_blend = image_blend

audio_play_sound(snd_soulshatter, 2.1, false)

alarm[3] = 50