# Juegos.gd - Menu de los 3 juegos (Memorama, Escucha, Arrastra)
extends Control

@onready var btn_volver: Button = $VBox/HBoxHeader/BtnVolver
@onready var btn_memorama: Button = $VBox/GridJuegos/BtnMemorma
@onready var btn_escucha: Button = $VBox/GridJuegos/BtnEscucha
@onready var btn_arrastra: Button = $VBox/GridJuegos/BtnArrastra

func _ready() -> void:
	btn_volver.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/home/Home.tscn"))
	btn_memorama.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/juegos/Memorama.tscn"))
	btn_escucha.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/juegos/EscuchaNumeros.tscn"))
	btn_arrastra.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/juegos/ArrastraNumeros.tscn"))
