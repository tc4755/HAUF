// Inherit the parent event

gravity = 1
vspeed += -10 + lengthdir_y(5, point_direction(other.x, other.y, x, y))
hspeed += lengthdir_x(10, point_direction(other.x, other.y, x, y))

type = BulletType.Gray
image_alpha = 0.75

audio_play_sound(snd_heal, 1, false)
stats_heal(3)