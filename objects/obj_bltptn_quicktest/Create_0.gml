var amount = 5

for (var i = 0; i < amount; i++) {
	var myx = global.boxsize.x1 + (i * (global.boxsize.x2 / amount))
	instance_create_depth(myx, y, depth - 2, obj_blt_supertest)
}

alarm[0] = 180