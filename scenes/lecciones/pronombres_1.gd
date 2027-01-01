extends Node2D

@onready var lbl           = $LblNombre
@onready var img           = $ImgColor
@onready var btn_audio     = $BtnAudio
@onready var btn_siguiente = $BtnSiguiente
@onready var audio         = $Audio

var lecciones = []
var idx = 0
var tiempo = 0.0
var img_pos_inicial: Vector2

const IMAGEN_ANCHO = 400
const IMAGEN_ALTO  = 400

func _ready():
	_configurar_tamano_imagen()
	lecciones = Global.lecciones_pronombres_nahuatl
	if lecciones.is_empty():
		print("ERROR: lecciones vacías")
		return
	_mostrar(0)
	btn_audio.pressed.connect(_escuchar)
	btn_siguiente.pressed.connect(_siguiente)
	await get_tree().process_frame
	img_pos_inicial = img.position

func _configurar_tamano_imagen():
	if img:
		img.custom_minimum_size = Vector2(IMAGEN_ANCHO, IMAGEN_ALTO)
		img.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		img.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED

func _process(delta):
	tiempo += delta
	if img and img_pos_inicial != Vector2.ZERO:
		img.position.y = img_pos_inicial.y + sin(tiempo * 2.0) * 6.0

func _mostrar(i: int):
	var leccion = lecciones[i]
	lbl.text = leccion["texto"]
	var tex = load(leccion["imagen"])
	if tex:
		img.texture = tex
	if i == lecciones.size() - 1:
		btn_siguiente.text = "¡Jugar!"
	else:
		btn_siguiente.text = "Siguiente →"

func _escuchar():
	var stream = load(lecciones[idx]["audio"])
	if stream:
		audio.stream = stream
		audio.play()

func _siguiente():
	if idx < lecciones.size() - 1:
		idx += 1
		_mostrar(idx)
	else:
		Global.tema_leccion = "pronombres"
		get_tree().change_scene_to_file("res://scenes/lecciones/JuegoEscritura.tscn")


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/lecciones/Lecciones.tscn")
