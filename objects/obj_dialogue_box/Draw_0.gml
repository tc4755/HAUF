var vx = camera_get_view_x(view_camera[0])
var vy = camera_get_view_y(view_camera[0])

draw_set_color(c_white)
draw_rectangle(x + vx, y + vy, x + vx + 288, y + vy + 75, false)
draw_set_color(c_black)
draw_rectangle(x + vx + 3, y + vy + 3, x + vx + 285, y + vy + 72, false)