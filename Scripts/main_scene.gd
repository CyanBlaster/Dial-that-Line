extends Node2D

var timer = 0
@export var label : Label


func _process(delta: float) -> void:
	if(!global.success):
		timer += delta
	else:
		timer = 0
	label.text = "Timer:" + str(round(timer))
