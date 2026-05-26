var cut = progress * 2

draw_sprite_part(sprite_index, image_index, 0, cut, sprite_width, sprite_height,
					x - sprite_xoffset, (y - sprite_yoffset) + cut)

if (progress < sprite_height / 2) {
	for (var row = progress; row < progress + 2; row += 1)
		for (var i = 0; i < sprite_width / 2; i++)
			vapor[floor(row)][i] = [
                i, // offset
                i, // x
                row, // y
                random_range(-1, 1), // velocity x
                -random_range(1, 2), // velocity y
                1
            ]

	progress += 2
}

for (var row = 0; row < array_length(vapor); row++) {
	for (var i = 0; i < array_length(vapor[row]); i++) {
		vapor[row][i][1] += vapor[row][i][3]
		vapor[row][i][2] += vapor[row][i][4]
		vapor[row][i][5] -= 1 / 24
		var thisxoff = vapor[row][i][0] * 2
		var thisx = (vapor[row][i][1] * 2) + x - sprite_xoffset
		var thisy = (vapor[row][i][2] * 2) + y - sprite_yoffset
		var thisalpha = vapor[row][i][5]
		if (thisalpha < 0) or (thisx < 0) or (thisx > room_width) or (thisy < 0) {
			array_delete(vapor[row], i--, 1)
            whatthefuckamidoing++
			continue
		}
		draw_sprite_part_ext(sprite_index, image_index,
					thisxoff, row * 2, 1, 1, thisx, thisy, 2, 2, c_white, thisalpha)
	}
}

if (whatthefuckamidoing >= (sprite_width / 2) * (sprite_height / 2))
    instance_destroy()