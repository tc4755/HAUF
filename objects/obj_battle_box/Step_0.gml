if (instant)
	boxsize = variable_clone(global.boxsize)
else
	for (var i = 0; i < 4; i++) {
		nm = stn[i]
		if (!mewmewmode) {
			// normal transition mode
			
			if (boxsize[$ nm] != global.boxsize[$ nm]) {
				if (abs(boxsize[$ nm] - global.boxsize[$ nm]) <= 15)
					boxsize[$ nm] = global.boxsize[$ nm]
				else
					boxsize[$ nm] += sign(global.boxsize[$ nm] - boxsize[$ nm]) * 15
			}
		} else {
			// weird smooth transition used for mad mew mew
			
			if (boxsize[$ nm] != global.boxsize[$ nm])
				boxsize[$ nm] += (global.boxsize[$ nm] - boxsize[$ nm]) / 3
		}
	}

event_user(0)