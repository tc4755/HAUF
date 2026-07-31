frames = []
for (i = 0; i < framecount; i++) {
	array_push(frames, layer_get_id(layername + string(i)))
}

frame = 0

alarm[0] = framerate