extends Control

@onready var btn_lecciones: Button = $GridMenu/BtnLecciones
@onready var btn_actividades: Button = $GridMenu/BtnActividades
@onready var btn_juegos: Button = $GridMenu/BtnJuegos
@onready var btn_salir: Button = $Header/BtnSalir

func _ready() -> void:
	# if Global.usuario.is_empty():
	# 	get_tree().change_scene_to_file("res://scenes/login/Login.tscn")
	# 	return
	
	btn_actividades.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/actividades/Actividades.tscn"))
	
	btn_salir.pressed.connect(_salir)

func _salir() -> void:
	Global.logout()
	get_tree().change_scene_to_file("res://scenes/login/Login.tscn")

func _on_btn_lecciones_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/lecciones/Lecciones.tscn")

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/mexico.tscn")


func _on_btn_juegos_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MemораmaAnimales.tscn.tscn")
