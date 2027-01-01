extends Node2D

var panel
var label
var label_dato
var btn
var personaje
var lengua_actual = ""
var dato_idx = 0
var dato_timer = 0.0

const ZONA_TENEK   = Vector2(164, -418)
const ZONA_NAHUATL = Vector2(164, -325)

const DATOS = {
	"Tének": [
		"El Tének se habla en San Luis Potosí y Tamaulipas",
		"Tiene más de 150,000 hablantes activos",
		"Pertenece a la familia lingüística Mayense",
		"También se llama Huasteco",
		"Tiene palabras únicas para describir la naturaleza"
	],
	"Náhuatl": [
		"El Náhuatl tiene 1.7 millones de hablantes",
		"Fue la lengua del Imperio Azteca",
		"Palabras que usamos hoy: chocolate, tomate, aguacate",
		"Se habla en Hidalgo, Veracruz, Puebla y Edo. Méx.",
		"Tiene más de 30 variantes dialectales"
	]
}

func _ready():
	personaje  = get_node_or_null("Personaje")
	panel      = get_node_or_null("CanvasLayer/PanelLengua")
	label      = get_node_or_null("CanvasLayer/PanelLengua/VBoxContainer/LabelNombre")
	label_dato = get_node_or_null("CanvasLayer/PanelLengua/VBoxContainer/LabelDato")
	btn        = get_node_or_null("CanvasLayer/PanelLengua/VBoxContainer/BtnEntrar")

	if panel:
		panel.visible = false
	if btn:
		if not btn.pressed.is_connected(_on_btn_entrar_pressed):
			btn.pressed.connect(_on_btn_entrar_pressed)

func _process(delta):
	if not personaje:
		return

	var pos          = personaje.position
	var dist_tenek   = pos.distance_to(ZONA_TENEK)
	var dist_nahuatl = pos.distance_to(ZONA_NAHUATL)

	if dist_tenek < 60:
		_mostrar_panel("Tének")
		_rotar_dato(delta)
	elif dist_nahuatl < 60:
		_mostrar_panel("Náhuatl")
		_rotar_dato(delta)
	else:
		if panel:
			panel.visible = false
		lengua_actual = ""
		dato_idx = 0
		dato_timer = 0.0

func _rotar_dato(delta):
	dato_timer += delta
	if dato_timer >= 4.0:
		dato_timer = 0.0
		dato_idx = (dato_idx + 1) % DATOS[lengua_actual].size()
		if label_dato:
			label_dato.text = DATOS[lengua_actual][dato_idx]

func _mostrar_panel(lengua: String):
	if lengua_actual == lengua:
		return
	lengua_actual = lengua
	dato_idx = 0
	dato_timer = 0.0
	if label:
		label.text = "¡Zona " + lengua + "!"
	if label_dato:
		label_dato.text = DATOS[lengua][0]
	if btn:
		btn.text = "Entrar a " + lengua
	if panel:
		panel.visible = true

func _on_btn_entrar_pressed() -> void:
	if lengua_actual == "Tének":
		Global.lengua = "tenek"
		if Global.usuario.is_empty():
			Global.usuario = "Invitado"
		get_tree().change_scene_to_file("res://scenes/LeccionTenek.tscn")
	elif lengua_actual == "Náhuatl":
		Global.lengua = "nahuatl"
		if Global.usuario.is_empty():
			Global.usuario = "Invitado"
		get_tree().change_scene_to_file("res://scenes/home/Home.tscn")




func _on_button_button_down() -> void:
	personaje.mover_izq = true
func _on_button_button_up() -> void:
	personaje.mover_izq = false

func _on_button_2_button_down() -> void:
	personaje.mover_der = true
func _on_button_2_button_up() -> void:
	personaje.mover_der = false

func _on_button_3_button_down() -> void:
	personaje.mover_arr = true
func _on_button_3_button_up() -> void:
	personaje.mover_arr = false

func _on_button_4_button_down() -> void:
	personaje.mover_aba = true
func _on_button_4_button_up() -> void:
	personaje.mover_aba = false


func _on_button_pressed() -> void:
	personaje.mover_aba = false
	get_tree().change_scene_to_file("res://scenes/personaje.tscn")
