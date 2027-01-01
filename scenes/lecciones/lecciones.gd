extends Control


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/lecciones/Numeros_nahuat.tscn")


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://_colores.tscn")



func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/lecciones/pronombres_1.tscn")


func _on_button_4_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/home/Home.tscn")


func _on_buttonpronom_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/lecciones/pronombres_1.tscn")
