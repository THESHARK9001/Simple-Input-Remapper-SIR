extends Node

const settings_location = "user://keybinds.dat"

var keys: Dictionary = {
	"primary" = 1,
	"secondary" = 2
}

func _ready() -> void:
	_load()

func _save():
	var file = FileAccess.open(settings_location, FileAccess.WRITE)
	var stringify = JSON.stringify(keys, "\t")
	file.store_string(stringify)
	file.close()
	
func _load():
	if FileAccess.file_exists(settings_location):
		var file = FileAccess.open(settings_location, FileAccess.READ)
		var fileload = file.get_as_text()
		var data = JSON.parse_string(fileload)
		file.close()
		var save_data = data.duplicate()
		keys.primary = save_data.primary
		keys.secondary = save_data.secondary
		Globals.keys = SaveLoad.keys
		for val in Globals.keys.values():
			InputRemap.input.append(val)
