stage = 0
chars[0] = array_create(56, "")
choices[0] = array_create(56, false)
width = 7
cursor = [0, 0]
page = 0

for (var i = 0; i < 26; i++) {
	chars[i] = chr(65 + i)
	choices[0][i] = true
}
for (var i = 28; i < 28 + 26; i++) {
	chars[i] = chr(69 + i)
	choices[0][i] = true
}

choices[0][56] = true
choices[0][58] = true
choices[0][61] = true

name = ""
