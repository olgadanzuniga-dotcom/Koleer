# Memorama.gd - Equivalente a Memorama.jsx
# Juego de memoria: une imagen con su nombre en la lengua indigena
extends Control

@onready var lbl_intentos: Label = $VBox/LblIntentos
@onready var grid: GridContainer = $VBox/GridTarjetas
@onready var lbl_felicidades: Label = $VBox/LblFelicidades
@onready var btn_reiniciar: Button = $VBox/BtnReiniciar
@onready var btn_volver: Button = $VBox/HBoxHeader/BtnVolver

var tarjetas: Array = []
var seleccionadas: Array = []
var encontradas: Array = []
var bloqueado: bool = false
var intentos: int = 0
var botones: Array = []

func _ready() -> void:
	btn_volver.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/juegos/Juegos.tscn"))
	btn_reiniciar.pressed.connect(_reiniciar)
	_reiniciar()

func _reiniciar() -> void:
	tarjetas = Global.get_memorama().duplicate()
	tarjetas.shuffle()
	seleccionadas = []
	encontradas = []
	intentos = 0
	bloqueado = false
	lbl_intentos.text = "Intentos: 0"
	lbl_felicidades.text = ""
	btn_reiniciar.visible = false
	_limpiar_grid()
	_generar_tarjetas()

func _limpiar_grid() -> void:
	for child in grid.get_children():
		child.queue_free()
	botones.clear()

func _generar_tarjetas() -> void:
	for i in range(tarjetas.size()):
		var t = tarjetas[i]
		var btn = Button.new()
		btn.custom_minimum_size = Vector2(110, 110)
		btn.text = "?"
		btn.pressed.connect(_seleccionar.bind(i))
		grid.add_child(btn)
		botones.append(btn)

func _seleccionar(idx: int) -> void:
	if bloqueado or seleccionadas.has(idx) or encontradas.has(idx):
		return
	seleccionadas.append(idx)
	_revelar(idx)
	if seleccionadas.size() == 2:
		bloqueado = true
		intentos += 1
		lbl_intentos.text = "Intentos: %d" % intentos
		var i1 = seleccionadas[0]
		var i2 = seleccionadas[1]
		if tarjetas[i1]["id"] == tarjetas[i2]["id"] and tarjetas[i1]["tipo"] != tarjetas[i2]["tipo"]:
			encontradas.append(i1)
			encontradas.append(i2)
			if encontradas.size() == tarjetas.size():
				lbl_felicidades.text = "Felicidades! Terminaste el juego en %d intentos!" % intentos
				btn_reiniciar.visible = true
			await get_tree().create_timer(0.5).timeout
			bloqueado = false
		else:
			await get_tree().create_timer(1.0).timeout
			_ocultar(i1)
			_ocultar(i2)
			bloqueado = false
		seleccionadas.clear()

func _revelar(idx: int) -> void:
	var t = tarjetas[idx]
	var btn = botones[idx]
	if t["tipo"] == "texto":
		btn.text = t["contenido"]
	else:
		var tex = load(t["contenido"])
		if tex:
			btn.icon = tex
			btn.text = ""
		else:
			btn.text = "[img]"

func _ocultar(idx: int) -> void:
	var btn = botones[idx]
	btn.text = "?"
	btn.icon = null
