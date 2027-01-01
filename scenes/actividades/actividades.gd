extends Control

const TITULOS = {
	"label1": ["La lluvia y la milpa",  "Nopa atl huan nopa trigo mili"],
	"label2": ["El colibrí y la flor",  "Nopa colibrí uan nopa xochitl"],
	"label3": ["El venado sabio",        "Nopa tlalnamiki ciervo"]
}

@onready var label1 = $Buttonmaiz/Label
@onready var label2 = $Buttoncolibri/Label2
@onready var label3 = $Buttonvenado/Label3

var en_espanol = true
var timer = 0.0

func _ready():
	_actualizar_labels()

func _process(delta):
	timer += delta
	if timer >= 5.0:
		timer = 0.0
		en_espanol = !en_espanol
		_actualizar_labels()

func _actualizar_labels():
	var idx = 0 if en_espanol else 1
	label1.text = TITULOS["label1"][idx]
	label2.text = TITULOS["label2"][idx]
	label3.text = TITULOS["label3"][idx]

func _on_buttonmaiz_pressed() -> void:
	print("Lengua actual: ", Global.lengua)
	print("Cuentos: ", Global.get_cuentos())
	Global.cuento_actual = Global.get_cuentos()[0]
	print("Cuento asignado: ", Global.cuento_actual)
	get_tree().change_scene_to_file("res://scenes/actividades/ModalCuento.tscn")

func _on_buttoncolibri_pressed() -> void:
	Global.cuento_actual = Global.get_cuentos()[1]  # El colibrí y la flor
	get_tree().change_scene_to_file("res://scenes/actividades/ModalCuento.tscn")

func _on_buttonvenado_pressed() -> void:
	Global.cuento_actual = Global.get_cuentos()[2]  # El venado sabio
	get_tree().change_scene_to_file("res://scenes/actividades/ModalCuento.tscn")


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/home/Home.tscn")
