# EscuchaNumeros.gd - Equivalente a EscuchaNumeros.jsx
# Reproduce audio de un numero y el alumno elige la imagen correcta
extends Control

@onready var btn_audio: Button = $VBox/BtnAudio
@onready var grid: GridContainer = $VBox/GridOpciones
@onready var lbl_resultado: Label = $VBox/LblResultado
@onready var btn_siguiente: Button = $VBox/BtnSiguiente
@onready var btn_volver: Button = $VBox/HBoxHeader/BtnVolver
@onready var audio_player: AudioStreamPlayer = $AudioPlayer

var preguntas: Array = []
var indice: int = 0
var botones_opciones: Array = []

func _ready() -> void:
	preguntas = Global.get_escucha()
	btn_volver.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/juegos/Juegos.tscn"))
	btn_audio.pressed.connect(_reproducir)
	btn_siguiente.pressed.connect(_siguiente)
	_cargar_pregunta()

func _cargar_pregunta() -> void:
	lbl_resultado.text = ""
	btn_siguiente.visible = false
	_limpiar_grid()
	var p = preguntas[indice]
	_reproducir()
	for i in range(p["opciones"].size()):
		var op = p["opciones"][i]
		var btn = Button.new()
		btn.custom_minimum_size = Vector2(150, 130)
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var tex = load(op)
		if tex:
			btn.icon = tex
			btn.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		btn.pressed.connect(_verificar.bind(op))
		grid.add_child(btn)
		botones_opciones.append(btn)

func _limpiar_grid() -> void:
	for c in grid.get_children():
		c.queue_free()
	botones_opciones.clear()

func _reproducir() -> void:
	var audio = load(preguntas[indice]["audio"])
	if audio:
		audio_player.stream = audio
		audio_player.play()

func _verificar(opcion: String) -> void:
	for btn in botones_opciones:
		btn.disabled = true
	if opcion == preguntas[indice]["respuesta"]:
		lbl_resultado.text = "Correcto!"
		lbl_resultado.add_theme_color_override("font_color", Color.GREEN)
		Global.puntaje += 10
	else:
		lbl_resultado.text = "Incorrecto, intenta la siguiente!"
		lbl_resultado.add_theme_color_override("font_color", Color.RED)
	btn_siguiente.visible = true

func _siguiente() -> void:
	indice = (indice + 1) % preguntas.size()
	_cargar_pregunta()
