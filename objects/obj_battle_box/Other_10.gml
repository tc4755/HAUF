/// @desc check if boxsizes match

matching = true

for (var i = 0; i < 4; i++) {
	nm = stn[i]
	if (boxsize[$ nm] != global.boxsize[$ nm])
		matching = false
}