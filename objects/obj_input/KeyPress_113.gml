var filename = $"Screenshots\\{current_year}-{current_month}-{current_day}_{current_hour}-{current_minute}"
var filetype = ".png"

var finalname = filename + filetype
for (var i = 1; file_exists(finalname); i++)
	finalname = $"{filename}_{i}{filetype}"

screen_save(finalname)

screenshot = 20