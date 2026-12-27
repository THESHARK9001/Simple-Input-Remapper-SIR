extends Node2D

@onready var label = $text
@onready var button = $primary
@onready var button2 = $secondary

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	InputRemap.pressed.connect(_on_pressed)
	match InputRemap.input[0]:
		"1":button.text = "Input: M1"
		"2":button.text = "Input: M2"
		"3":button.text = "Input: MWheel"
		"4":button.text = "Input: MWheelUp"
		"5":button.text = "Input: MWheelDown"
		"6":button.text = "Input: MWheelLeft"
		"7":button.text = "Input: MWheelRight"
		"8":button.text = "Input: MBack"
		"9":button.text = "Input: MForward"
		_:button.text = "Input: " + InputRemap.input[InputRemap.bind]
	match InputRemap.input[1]:
		"1":button2.text = "Input: M1"
		"2":button2.text = "Input: M2"
		"3":button2.text = "Input: MWheel"
		"4":button2.text = "Input: MWheelUp"
		"5":button2.text = "Input: MWheelDown"
		"6":button2.text = "Input: MWheelLeft"
		"7":button2.text = "Input: MWheelRight"
		"8":button2.text = "Input: MBack"
		"9":button2.text = "Input: MForward"
		_:button2.text = "Input: " + InputRemap.input[InputRemap.bind]
	set_process_input(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !InputRemap.takeinput:
		set_process_input(false)
	elif InputRemap.takeinput:
		set_process_input(true)
	
func _on_primary_pressed() -> void:
	InputRemap.bind = 0
	button.disabled = true
	label.visible = true
	InputRemap.takeinput = true

func _input(event: InputEvent) -> void:
	if InputRemap.takeinput:
		InputRemap._input(event)

func _on_pressed() -> void:
	match InputRemap.bind:
		0:
			match InputRemap.input[InputRemap.bind]:
				"1":button.text = "Input: M1"
				"2":button.text = "Input: M2"
				"3":button.text = "Input: MWheel"
				"4":button.text = "Input: MWheelUp"
				"5":button.text = "Input: MWheelDown"
				"6":button.text = "Input: MWheelLeft"
				"7":button.text = "Input: MWheelRight"
				"8":button.text = "Input: MBack"
				"9":button.text = "Input: MForward"
				_:button.text = "Input: " + InputRemap.input[InputRemap.bind]
			button.disabled = false
		1:
			match InputRemap.input[InputRemap.bind]:
				"1":button2.text = "Input: M1"
				"2":button2.text = "Input: M2"
				"3":button2.text = "Input: MWheel"
				"4":button2.text = "Input: MWheelUp"
				"5":button2.text = "Input: MWheelDown"
				"6":button2.text = "Input: MWheelLeft"
				"7":button2.text = "Input: MWheelRight"
				"8":button2.text = "Input: MBack"
				"9":button2.text = "Input: MForward"
				_:button2.text = "Input: " + InputRemap.input[InputRemap.bind]
			button2.disabled = false
	label.visible = false

func _on_secondary_pressed() -> void:
	InputRemap.bind = 1
	button2.disabled = true
	label.visible = true
	InputRemap.takeinput = true

func _on_save_pressed() -> void:
	InputRemap._save()
