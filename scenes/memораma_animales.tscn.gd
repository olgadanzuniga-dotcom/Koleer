extends Control

var imagenes_frontales = []
var nombres_animales = []
var datos_curiosos = {}
var botones = []
var cartas_seleccionadas = []
var pares_encontrados = 0
var bloqueado = false

var imagen_reverso = preload("res://animales/image.png")

var audios_animales = {
	"CHICHI":  preload("res://animales/chichi.mp3"),
	"TOTOCHI": preload("res://animales/totochi.mp3"),
	"MISTO":   preload("res://animales/misto.mp3"),
	"TENA":    preload("res://animales/tena.mp3"),
	"CUAPELE": preload("res://animales/cuapele.mp3"),
}

@onready var lbl_mensaje   = $LblMensaje
@onready var lbl_dato      = $LblDato
@onready var lbl_nombre    = $LblNombre
@onready var btn_reiniciar = $BtnReiniciar
@onready var audio_player  = $AudioStreamPlayer
@onready var grid          = $GridContainer

func _ready():
	grid.columns = 5
	grid.add_theme_constant_override("h_separation", 5)
	grid.add_theme_constant_override("v_separation", 5)

	botones = [
		$GridContainer/Carta1,  $GridContainer/Carta2,
		$GridContainer/Carta3,  $GridContainer/Carta4,
		$GridContainer/Carta5,  $GridContainer/Carta6,
		$GridContainer/Carta7,  $GridContainer/Carta8,
		$GridContainer/Carta9,  $GridContainer/Carta10
	]

	for btn in botones:
		btn.custom_minimum_size = Vector2(150, 150)
		btn.expand_icon = true

	datos_curiosos = {
		"CHICHI":  "El perro era guardián del inframundo y acompañaba a las personas al más allá.",
		"TOTOCHI": "El conejo está en la Luna. Si miras la luna llena puedes ver su silueta.",
		"MISTO":   "Misto viene de miztli que significa puma. El gato heredó ese nombre.",
		"TENA":    "La tortuga era símbolo de la tierra firme en la tradición náhuatl.",
		"CUAPELE": "Su nombre significa el que tiene escudo en la cabeza.",
	}

	lbl_nombre.hide()
	lbl_dato.hide()
	btn_reiniciar.pressed.connect(start_game)
	start_game()

func start_game():
	imagenes_frontales = [
		preload("res://animales/chichi.png"),
		preload("res://animales/totochi.png"),
		preload("res://animales/misto.png"),
		preload("res://animales/tena.png"),
		preload("res://animales/cuapele.png"),
	]

	nombres_animales = ["CHICHI", "TOTOCHI", "MISTO", "TENA", "CUAPELE"]

	imagenes_frontales = imagenes_frontales + imagenes_frontales
	nombres_animales   = nombres_animales + nombres_animales

	var indices = range(imagenes_frontales.size())
	indices.shuffle()
	var imagenes_mezcladas = []
	var nombres_mezclados  = []

	for i in indices:
		imagenes_mezcladas.append(imagenes_frontales[i])
		nombres_mezclados.append(nombres_animales[i])

	imagenes_frontales = imagenes_mezcladas
	nombres_animales   = nombres_mezclados

	pares_encontrados = 0
	bloqueado = false
	lbl_mensaje.text = ""
	cartas_seleccionadas.clear()
	lbl_nombre.hide()
	lbl_dato.hide()

	for i in range(botones.size()):
		var btn = botones[i]
		btn.icon = imagen_reverso
		btn.disabled = false
		btn.set_meta("imagen", imagenes_frontales[i])
		btn.set_meta("nombre", nombres_animales[i])
		btn.set_meta("encontrada", false)

		if btn.pressed.is_connected(_on_carta_presionada):
			btn.pressed.disconnect(_on_carta_presionada)
		btn.pressed.connect(_on_carta_presionada.bind(btn))

func _on_carta_presionada(boton):
	if bloqueado or cartas_seleccionadas.size() >= 2 or boton.disabled or boton.get_meta("encontrada"):
		return
	if cartas_seleccionadas.has(boton):
		return

	boton.icon = boton.get_meta("imagen")
	cartas_seleccionadas.append(boton)

	if cartas_seleccionadas.size() == 2:
		bloqueado = true
		await get_tree().create_timer(0.8).timeout
		verificar_cartas()

func verificar_cartas():
	if cartas_seleccionadas.size() != 2:
		bloqueado = false
		return

	var carta1 = cartas_seleccionadas[0]
	var carta2 = cartas_seleccionadas[1]

	if carta1 == carta2:
		carta1.icon = imagen_reverso
		cartas_seleccionadas.clear()
		bloqueado = false
		return

	if carta1.get_meta("imagen") == carta2.get_meta("imagen"):
		carta1.set_meta("encontrada", true)
		carta2.set_meta("encontrada", true)
		carta1.disabled = true
		carta2.disabled = true

		var nombre = carta1.get_meta("nombre")

		if audios_animales.has(nombre):
			audio_player.stream = audios_animales[nombre]
			audio_player.play()

		mostrar_nombre_animado(nombre)

		lbl_mensaje.text = "¡Correcto!"
		pares_encontrados += 1

		if pares_encontrados == 5:
			lbl_mensaje.text = "¡Ganaste! ¡Muy bien!"
			lbl_nombre.hide()
			lbl_dato.hide()
	else:
		carta1.icon = imagen_reverso
		carta2.icon = imagen_reverso
		lbl_mensaje.text = "Intenta de nuevo"
		lbl_nombre.hide()
		lbl_dato.hide()

	cartas_seleccionadas.clear()
	bloqueado = false

func mostrar_nombre_animado(nombre: String):
	lbl_nombre.text = nombre
	lbl_dato.text   = datos_curiosos.get(nombre, "")

	# Guardar posición original
	var pos_original = lbl_nombre.position

	lbl_nombre.scale = Vector2(0.5, 0.5)
	lbl_nombre.show()
	lbl_dato.show()

	# Animación de salto
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(lbl_nombre, "scale", Vector2(1.2, 1.2), 0.2)
	tween.tween_property(lbl_nombre, "position", pos_original + Vector2(0, -20), 0.2)

	await tween.finished

	var tween2 = create_tween()
	tween2.set_parallel(true)
	tween2.tween_property(lbl_nombre, "scale", Vector2(1.0, 1.0), 0.15)
	tween2.tween_property(lbl_nombre, "position", pos_original, 0.15)

	await get_tree().create_timer(3.0).timeout
	if is_instance_valid(lbl_nombre):
		lbl_nombre.hide()
		lbl_dato.hide()
		lbl_nombre.position = pos_original


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/home/Home.tscn")
