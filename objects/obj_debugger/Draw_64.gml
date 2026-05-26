if (open) {
	draw_set_alpha(0.7)
	draw_set_colour(c_black)
	draw_rectangle(0, 0, 640, 480, false)
	
	var all_x = 80
	var input_y = 440
	
	draw_set_colour(c_white)
	draw_set_font(fnt_dotumche)
	draw_set_alpha(1)
	
	draw_text_transformed(all_x, input_y, "> " + input, 1, 1, 0)
	draw_set_alpha(0.5)
	draw_text_transformed(all_x + string_width("> " + input), input_y, "_", 1, 1, 0)
	draw_set_alpha(1)
	
	var output_y = input_y - 20
	draw_text(all_x, output_y - string_height(output), output)
}