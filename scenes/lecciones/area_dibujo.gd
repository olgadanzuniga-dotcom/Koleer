extends ColorRect

@onready var boton_borrar = $BotonBorrar

var brush_size := 15.0
var brush_color := Color(1.0, 0.5, 0.0)
var all_strokes := []
var current_stroke := []
var puntos_trazo := 0
var minimo_puntos := 50
var palabra_completada := false
var tiempo_dibujando := 0.0
var esta_dibujando := false

signal trazo_completado

func _ready():
	color = Color(0, 0, 0, 0)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	call_deferred("configurar_tamano")
	if boton_borrar:
		if not boton_borrar.pressed.is_connected(_limpiar):
			boton_borrar.pressed.connect(_limpiar)

func configurar_tamano():
	position = Vector2.ZERO
	size = get_viewport_rect().size
	z_index = 0

func _process(delta):
	if esta_dibujando and not palabra_completada:
		tiempo_dibujando += delta
		if tiempo_dibujando >= 10.0:
			palabra_completada = true
			esta_dibujando = false
			emit_signal("trazo_completado")

func _limpiar():
	all_strokes.clear()
	current_stroke.clear()
	puntos_trazo = 0
	tiempo_dibujando = 0.0
	esta_dibujando = false
	palabra_completada = false
	queue_redraw()

func _draw():
	for stroke in all_strokes:
		if stroke.size() > 1:
			draw_polyline(PackedVector2Array(stroke), brush_color, brush_size, true)
	if current_stroke.size() > 1:
		draw_polyline(PackedVector2Array(current_stroke), brush_color, brush_size, true)

func _input(event):
	var pos: Vector2
	if event is InputEventMouseButton or event is InputEventScreenTouch:
		pos = event.position
		if event.pressed:
			current_stroke = [pos]
			esta_dibujando = true
		else:
			if current_stroke.size() > 1:
				all_strokes.append(current_stroke.duplicate())
			current_stroke = []
		queue_redraw()
	elif (event is InputEventMouseMotion or event is InputEventScreenDrag) and current_stroke.size() > 0:
		pos = event.position
		current_stroke.append(pos)
		queue_redraw()
