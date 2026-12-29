extends Node2D

@onready var label = $text
@onready var button = $primary
@onready var button2 = $secondary

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	InputRemap.pressed.connect(_on_pressed)
	if InputRemap.input[0] <= 9:
		button.text = "Input: Mouse" + str(int(InputRemap.input[0]))
	else:
		button.text = "Input: " + OS.get_keycode_string(InputRemap.input[0])
	if InputRemap.input[1] <= 9:
		button2.text = "Input: Mouse" + str(int(InputRemap.input[1]))
	else:
		button2.text = "Input: " + OS.get_keycode_string(InputRemap.input[1])
	set_process_input(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !InputRemap.takeinput:
		set_process_input(false)
	elif InputRemap.takeinput:
		set_process_input(true)

func _input(event: InputEvent) -> void:
	if InputRemap.takeinput:
		InputRemap._input(event)

func _on_pressed() -> void:
	match InputRemap.bind:
		0:
			if InputRemap.input[InputRemap.bind] <= 9:
				button.text = "Input: Mouse" + str(int(InputRemap.input[InputRemap.bind]))
			else:
				button.text = "Input: " + OS.get_keycode_string(InputRemap.input[InputRemap.bind])
			button.disabled = false
		1:
			if InputRemap.input[InputRemap.bind] <= 9:
				button2.text = "Input: Mouse" + str(int(InputRemap.input[InputRemap.bind]))
			else:
				button2.text = "Input: " + OS.get_keycode_string(InputRemap.input[InputRemap.bind])
			button2.disabled = false
	Globals.keys.values()[InputRemap.bind] = InputRemap.input[InputRemap.bind]
	label.visible = false

func _on_primary_pressed() -> void:
	InputRemap.bind = 0
	button.disabled = true
	label.visible = true
	InputRemap.takeinput = true

func _on_secondary_pressed() -> void:
	InputRemap.bind = 1
	button2.disabled = true
	label.visible = true
	InputRemap.takeinput = true

func _on_save_pressed() -> void:
	InputRemap._save()
