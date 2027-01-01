extends Control

@onready var input_usuario: LineEdit = $Tarjeta/VBox/InputUsuario
@onready var input_password: LineEdit = $Tarjeta/VBox/InputPassword
@onready var btn_entrar: Button = $Tarjeta/VBox/BtnEntrar
@onready var lbl_error: Label = $Tarjeta/VBox/LblError

func _ready() -> void:
	btn_entrar.pressed.connect(_intentar_login)
	lbl_error.add_theme_color_override("font_color", Color.RED)

func _intentar_login() -> void:
	lbl_error.text = ""
	var nombre = input_usuario.text.strip_edges()
	var password = input_password.text

	if nombre.is_empty() or password.is_empty():
		lbl_error.text = "Por favor, completa todos los campos."
		return

	if Global.login(nombre, password):
		get_tree().change_scene_to_file("res://scenes/personaje.tscn")
	else:
		lbl_error.text = "Usuario no encontrado o contrasena incorrecta."


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Inicio_koleer.tscn")
