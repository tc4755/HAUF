/**
 * Reset the box size.
 */
function battle_boxsize_reset() {
	global.boxsize = {
		x1 : 37,
		y1 : 255,
		x2 : 601,
		y2 : 384
	}
}

/**
 * Resize the box with raw parameters.
 * @param {real} x1		Top left X.
 * @param {real} y1		Top left Y.
 * @param {real} x2		Bottom right X.
 * @param {real} y2		Bottom right Y.
 */
function battle_boxsize(_x1, _y1, _x2, _y2) {
	global.boxsize = {
		x1 : _x1,
		y1 : _y1,
		x2 : _x2,
		y2 : _y2
	}
}

/**
 * Resize the box with width and height parameters.
 * @param {real} x			Box X position.
 * @param {real} y			Box Y position.
 * @param {real} width		Box width.
 * @param {real} height		Box height.
 */
function battle_boxsize_wh(_x, _y, _width, _height) {
	global.boxsize = {
		x1 : _x,
		y1 : _y,
		x2 : _x + _width,
		y2 : _y + _height
	}
}

/**
 * Resize the box, centered, and aligned to the bottom.
 * @param {real} width		The box's width.
 * @param {real} height		The box's height.
 * @param {real} [x]		The box's center X position. Defaults to room center.
 * @param {real} [y]		The box's Y position from bottom. Defaults to 384 (just above HP bar and stats)
 */
function battle_boxsize_general(_width, _height, _x = (room_width / 2), _y = 384) {
	global.boxsize = {
		x1 : _x - (_width / 2),
		y1 : _y - _height,
		x2 : _x + (_width / 2),
		y2 : _y
	}
}

/**
 * Make the box fill the screen.
 */
function battle_boxsize_fill() {
	global.boxsize = {
		x1 : 0,
		y1 : 0,
		x2 : room_width - 1,
		y2 : room_height - 1
	}
}

/**
 * Put the SOUL in the center of the box.
 */
function battle_box_centersoul() {
	with (obj_battle_soul) {
		visible = true
		x = (global.boxsize.x1 + global.boxsize.x2) / 2
		y = (global.boxsize.y1 + global.boxsize.y2) / 2
	}
}