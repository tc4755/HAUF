following = true
followtarget = obj_mainchara

shake = {
	shaking : false,
	diagonal : true,
	strength : 0,
	counter : 0
}

/**
 * @desc Shakes the screen. Does not require parameters as it has defaults.
 * @param {real} strength Intensity of shake. Also affects how long it will take to end.
 * @param {bool} diagonal If true, use Undertale-style screen shake. Otherwise use normal style.
*/
function start_shake(_strength = 2, _diag = false) {
	shake.shaking = true
	shake.strength = _strength
	shake.diagonal = _diag
}