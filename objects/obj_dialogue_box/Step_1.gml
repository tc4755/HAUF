if (instance_exists(writer)) {
	writing = !writer.done
	with (writer) {
		x = other.x + 14
		y = other.y + 10
	}
} else
	instance_destroy()