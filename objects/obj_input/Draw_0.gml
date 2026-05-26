depth = -999999
x = 0
y = 0

var vx = camera_get_view_x(view_camera[0])
var vy = camera_get_view_y(view_camera[0])

var sc = camera_get_view_width(view_camera[0]) / 640

var quit = quittimer / 10
draw_sprite_ext(spr_quitting, quit, vx, vy, sc, sc, 0, c_white, quit)

var scrshotoffs = (quittimer != 0) * 16 * sc
draw_sprite_ext(spr_screenshot, 0, vx, vy + scrshotoffs, sc, sc, 0, c_white, screenshot / 10)