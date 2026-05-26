var vx = camera_get_view_x(view_camera[0])
var vy = camera_get_view_y(view_camera[0])

draw_set_color(c_white)
draw_rectangle(vx + 204, vy + 82, vx + 304, vy + 135, false)
draw_set_color(c_black)
draw_rectangle(vx + 207, vy + 85, vx + 301, vy + 132, false)

draw_set_color(c_white)
draw_set_font(fnt_overworld)
draw_text(vx + 218, vy + 90, $"$ - {global.save.stat.gold}G")
draw_text(vx + 218, vy + 110, $"SPACE - {array_length(global.save.item)}/{global.maxitems}")