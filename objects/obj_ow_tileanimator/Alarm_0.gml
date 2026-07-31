layer_set_visible(frames[frame], false)

frame = (frame + 1) % framecount

layer_set_visible(frames[frame], true)

alarm[0] = framerate