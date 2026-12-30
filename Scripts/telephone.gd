extends StaticBody2D

@export var label : Label
@export var number_text : Label
@export var score : Label

var number
var wait = 0
func _ready() -> void:
	number = randi_range(1000000, 9999999)

func _process(delta: float) -> void:
	if(wait > 0):
		wait -= delta
		if(wait <= 0):
			number = randi_range(1000000, 9999999)
			label.text = ""
			global.success = false
	score.text = "Score: " + str(global.score)
	number_text.text = str(number)

func _on_button_1_pressed() -> void:
	label.text = label.text + "1"

func _on_button_2_pressed() -> void:
	label.text = label.text + "2"

func _on_button_3_pressed() -> void:
	label.text = label.text + "3"

func _on_button_4_pressed() -> void:
	label.text = label.text + "4"

func _on_button_5_pressed() -> void:
	label.text = label.text + "5"

func _on_button_6_pressed() -> void:
	label.text = label.text + "6"

func _on_button_7_pressed() -> void:
	label.text = label.text + "7"

func _on_button_8_pressed() -> void:
	label.text = label.text + "8"

func _on_button_9_pressed() -> void:
	label.text = label.text + "9"

func _on_button_0_pressed() -> void:
	label.text = label.text + "0"

func _on_call_button_pressed() -> void:
	if(int(label.text) == number):
		global.success = true
		global.score += 1
		print(":D")
		wait = 1
	else:
		label.text = ""


func _on_useless_button_pressed() -> void:
	label.text = ""
