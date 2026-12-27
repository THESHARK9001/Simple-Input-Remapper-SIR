extends Node2D

var read = true
var takeinput = false
var input : Array = []
var bind = 0

signal pressed

func _ready() -> void:
	for val in Globals.keys.values():
		input.append(val)

func _input(event: InputEvent) -> void:
	if event is InputEventKey and takeinput and event.pressed and !event.echo:
		if int(event.unicode) > 0:
			_key(char(event.unicode))
			pressed.emit()
		takeinput = false
	elif event is InputEventMouseButton and takeinput and event.pressed:
		_key(str(event.button_index))
		pressed.emit()
		takeinput = false

func _key(button_input: String):
	input[bind] = button_input.capitalize()
	Globals.keys[Globals.keys.keys()[bind]] = input[bind]
	
func _save():
	SaveLoad.keybinds = Globals.keys
	SaveLoad._save()
