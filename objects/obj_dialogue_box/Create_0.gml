x = 16
y = 5

if (instance_exists(obj_mainchara))
	if (obj_mainchara.y - 30 - camera_get_view_y(view_camera[0]) < 130)
		y = 160

writer = instance_create_depth(x + 14, y + 10, depth - 1, obj_dialogue_writerneo)

writing = true