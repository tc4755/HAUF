/// @desc cursor reposition

var n = -1
for (var i = 0; i < array_length(choices[page]); i++)
	if (choices[page][i]) {
		n = i
		break
	}

if (n != -1)
	cursor = n
else
	cursor = 0