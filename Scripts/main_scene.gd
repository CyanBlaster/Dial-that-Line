extends Node2D

var timer = 0
@export var label : Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(!global.success):
		timer += delta
	label.text = "Timer:" + str(round(timer))
