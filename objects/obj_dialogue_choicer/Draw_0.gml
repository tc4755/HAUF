var scale = (global.battlestate != BattleState.Outside) + 1

var cx = (global.choices[choice][0] * spacingx) + x + camera_get_view_x(view_camera[0])
var cy = (global.choices[choice][1] * spacingy) + y + camera_get_view_y(view_camera[0])

draw_sprite_ext(spr_ow_soul, 0, cx - (16 * scale), cy + (5 * scale), scale, scale, 0, c_red, 1)