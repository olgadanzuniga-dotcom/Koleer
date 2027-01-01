# SliderLeccion.gd - Equivalente a SliderLeccion.jsx
# Muestra imagen + texto + audio de cada palabra de la leccion
extends Control

@onready var lbl_titulo: Label = $VBox/HBoxHeader/LblTitulo
@onready var lbl_progreso: Label = $VBox/LblProgreso
@onready var imagen: TextureRect = $VBox/Imagen
@onready var lbl_palabra: Label = $VBox/LblPalabra
@onready var btn_audio: Button = $VBox/BtnAudio
@onready var btn_anterior: Button = $VBox/HBoxNav/BtnAnterior
@onready var btn_siguiente: Button = $VBox/HBoxNav/BtnSiguiente
@onready var btn_volver: Button = $VBox/HBoxHeader/BtnVolver
@onready var audio_player: AudioStreamPlayer = $AudioPlayer

var lecciones: Array = []
var indice: int = 0

func _ready() -> void:
	lecciones = Global.get_lecciones_activas()
	lbl_titulo.text = Global.tema_leccion.capitalize() + " - " + Global.nombre_lengua()
	btn_audio.pressed.connect(_reproducir_audio)
	btn_anterior.pressed.connect(_anterior)
	btn_siguiente.pressed.connect(_siguiente)
	btn_volver.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/lecciones/Lecciones.tscn"))
	_mostrar()

func _mostrar() -> void:
	if lecciones.is_empty():
		return
	var l = lecciones[indice]
	lbl_progreso.text = "%d / %d" % [indice + 1, lecciones.size()]
	lbl_palabra.text = l["texto"]
	btn_anterior.disabled = (indice == 0)
	btn_siguiente.text = "Siguiente >" if indice < lecciones.size() - 1 else "Terminar"
	var tex = load(l["imagen"])
	if tex:
		imagen.texture = tex

func _reproducir_audio() -> void:
	var l = lecciones[indice]
	var audio = load(l["audio"])
	if audio:
		audio_player.stream = audio
		audio_player.play()

func _anterior() -> void:
	if indice > 0:
		indice -= 1
		_mostrar()

func _siguiente() -> void:
	if indice < lecciones.size() - 1:
		indice += 1
		_mostrar()
	else:
		get_tree().change_scene_to_file("res://scenes/lecciones/Lecciones.tscn")
