/// @desc shake

x = xstart + shake
shake = shake < 0 ? -(shake + 1) : -shake
alarm[3] = shake != 0 ? 2 : -1