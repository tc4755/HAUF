if (stage == 0) {
	image_alpha += speed_fadein
	
	if (image_alpha >= 1) {
		stage = 1
		image_alpha = 1
		alarm[0] = delay
	}
}
else if (stage == 2) {
	image_alpha -= speed_fadeout
	
	if (image_alpha <= 0)
		instance_destroy()
}