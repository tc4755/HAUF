targx = camera_get_view_x(view_camera[0]) + 20
targy = camera_get_view_y(view_camera[0]) + 224

image_blend = c_red

move_towards_point(targx, targy, distance_to_point(targx, targy) / 16)