if (window_get_fullscreen()) {
	window_set_fullscreen(false)
	config_windowsize()
} else {
	window_enable_borderless_fullscreen(true)
	window_set_fullscreen(true)
}