var talking = false

if (instance_exists(myshop) and instance_exists(myshop.writer))
	if (!myshop.writer.done)
		talking = true

if (!talking) {
	image_index = 0
	image_speed = 0
} else
	image_speed = 1