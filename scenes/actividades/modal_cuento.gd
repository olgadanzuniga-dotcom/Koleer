extends Control

@onready var label_titulo = $LabelTitulo
@onready var label        = $ScrollContainer/Label
@onready var btn_espanol  = $Button
@onready var btn_nahuatl  = $Button2
@onready var btn_pausar   = $Button3
@onready var audio_player = $AudioStreamPlayer2D

var cuento: Dictionary = {}

func _ready():
	cuento = Global.cuento_actual
	label_titulo.text = cuento.get("titulo", "")
	label.text = cuento.get("es", "")
	btn_pausar.text = "Pausar"
	btn_espanol.pressed.connect(_mostrar_espanol)
	btn_nahuatl.pressed.connect(_mostrar_nahuatl)
	btn_pausar.pressed.connect(_pausar_audio)

func _mostrar_espanol():
	label_titulo.text = cuento.get("titulo", "")
	label.text = cuento.get("es", "")
	_reproducir_audio(cuento.get("audio_es", ""))

func _mostrar_nahuatl():
	label_titulo.text = cuento.get("titulo", "")
	label.text = cuento.get("lengua", "")
	var key = "audio_nahuatl" if Global.lengua == "nahuatl" else "audio_tenek"
	_reproducir_audio(cuento.get(key, ""))

func _reproducir_audio(ruta: String):
	if ruta == "":
		return
	if not ResourceLoader.exists(ruta):
		print("Audio no encontrado: ", ruta)
		return
	audio_player.stop()
	audio_player.stream = load(ruta)
	audio_player.play()
	btn_pausar.text = "Pausar"

func _pausar_audio():
	if audio_player.playing:
		audio_player.stream_paused = true
		btn_pausar.text = "Reanudar"
	else:
		audio_player.stream_paused = false
		btn_pausar.text = "Pausar"

func _on_button_4_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/actividades/Actividades.tscn")
