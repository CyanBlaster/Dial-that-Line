extends Node2D

@export var ring : AudioStreamPlayer

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_scene.tscn")

func _on_area_2d_mouse_entered() -> void:
	ring.play()
