/// @desc shake

shake = shake < 0 ? -(shake + 1) : -shake
x = xstart + shake
alarm[3] = shake != 0 ? 2 : -1