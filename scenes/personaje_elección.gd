extends Node2D


func _on_button_niño_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/mexico.tscn")


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/login/Login.tscn")
