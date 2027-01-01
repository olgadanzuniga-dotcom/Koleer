extends Node2D

@onready var lbl_palabra     = $LblPalabra
@onready var lbl_instruccion = $LblInstruccion
@onready var btn_audio       = $BtnAudio
@onready var btn_siguiente   = $BtnSiguiente
@onready var btn_grabar      = $BtnGrabar
@onready var btn_si          = $BtnSi
@onready var btn_no          = $BtnNo
@onready var btn_escuchar    = $BtnEscuchar
@onready var lbl_evaluar     = $LblEvaluar
@onready var audio           = $Audio
@onready var area_dibujo     = $CanvasLayer/AreaDibujo

var lecciones = []
var idx = 0
var estrella_visible = false
var grabando := false
var efecto: AudioEffectCapture
var player_mic: AudioStreamPlayer
var player_grabacion: AudioStreamPlayer
var estrella: Sprite2D
var audio_grabado: AudioStreamWAV = null

func _ready():
	_cargar_leccion()
	if lecciones.is_empty():
		return
	_crear_estrella()
	_configurar_microfono()
	_mostrar(0)
	btn_audio.pressed.connect(_escuchar)
	btn_siguiente.pressed.connect(_siguiente)
	btn_grabar.pressed.connect(_toggle_grabar)
	btn_si.pressed.connect(_on_si)
	btn_no.pressed.connect(_on_no)
	btn_escuchar.pressed.connect(_escuchar_grabacion)
	area_dibujo.trazo_completado.connect(_on_trazo_completado)
	_ocultar_evaluacion()

func _configurar_microfono():
	var bus_idx = AudioServer.get_bus_index("Microfono")
	if bus_idx == -1:
		AudioServer.add_bus()
		bus_idx = AudioServer.bus_count - 1
		AudioServer.set_bus_name(bus_idx, "Microfono")
	AudioServer.set_bus_mute(bus_idx, false)
	AudioServer.set_bus_volume_db(bus_idx, -80.0)
	for i in range(AudioServer.get_bus_effect_count(bus_idx)):
		AudioServer.remove_bus_effect(bus_idx, 0)
	var capture = AudioEffectCapture.new()
	capture.buffer_length = 4.0
	AudioServer.add_bus_effect(bus_idx, capture)
	efecto = capture
	player_mic = AudioStreamPlayer.new()
	player_mic.stream = AudioStreamMicrophone.new()
	player_mic.bus = "Microfono"
	add_child(player_mic)
	await get_tree().create_timer(0.5).timeout

func _crear_estrella():
	estrella = Sprite2D.new()
	var tex = load("res://assets/imagenes/Fondos/estrella.png")
	if tex:
		estrella.texture = tex
	estrella.scale = Vector2(0.3, 0.3)
	estrella.position = Vector2(640, 300)
	estrella.z_index = 100
	estrella.visible = false
	add_child(estrella)
func _cargar_leccion():
	match Global.tema_leccion:
		"colores":
			lecciones = Global.lecciones_colores_nahuatl
		"numeros":
			lecciones = Global.lecciones_numeros_nahuatl
		"pronombres":
			lecciones = Global.lecciones_pronombres_nahuatl
		_:
			lecciones = Global.lecciones_colores_nahuatl

func _mostrar(i: int):
	var leccion = lecciones[i]
	var texto = leccion["texto"].split("(")[0].strip_edges()
	lbl_palabra.text = texto
	lbl_instruccion.text = "🔊 Escucha y repite la palabra"
	area_dibujo._limpiar()
	area_dibujo.palabra_completada = false
	btn_siguiente.text = "Siguiente →" if i < lecciones.size() - 1 else "¡Terminar!"
	_ocultar_evaluacion()
	audio_grabado = null
	# Solo reproducir audio una vez al inicio
	_escuchar()

func _escuchar():
	var stream = load(lecciones[idx]["audio"])
	if stream:
		audio.stream = stream
		audio.play()

func _toggle_grabar():
	if not grabando:
		grabando = true
		btn_grabar.text = "⏹ Detener"
		lbl_instruccion.text = "🎤 Grabando... di la palabra"
		if efecto:
			efecto.clear_buffer()
		player_mic.play()
	else:
		grabando = false
		player_mic.stop()
		await get_tree().create_timer(0.3).timeout
		var frames = efecto.get_frames_available()
		if frames == 0:
			lbl_instruccion.text = "❌ No se grabó nada, intenta de nuevo"
			btn_grabar.text = "🎤 Grabar"
			return
		audio_grabado = _construir_wav()
		if audio_grabado == null or audio_grabado.data.size() == 0:
			lbl_instruccion.text = "❌ Error al procesar grabación"
			return
		btn_grabar.text = "🎤 Grabar de nuevo"
		lbl_instruccion.text = "¿Lo dijiste bien?"
		lbl_evaluar.visible = true
		btn_escuchar.visible = true
		btn_si.visible = true
		btn_no.visible = true

func _construir_wav() -> AudioStreamWAV:
	var frames = efecto.get_frames_available()
	if frames == 0:
		return null
	var datos = efecto.get_buffer(frames)
	var bytes = PackedByteArray()
	bytes.resize(frames * 4)
	for i in range(frames):
		var sample = datos[i]
		var left  = int(clamp(sample.x * 4.0, -1.0, 1.0) * 32767)
		var right = int(clamp(sample.y * 4.0, -1.0, 1.0) * 32767)
		bytes[i * 4 + 0] = left & 0xFF
		bytes[i * 4 + 1] = (left >> 8) & 0xFF
		bytes[i * 4 + 2] = right & 0xFF
		bytes[i * 4 + 3] = (right >> 8) & 0xFF
	var wav = AudioStreamWAV.new()
	wav.data = bytes
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.stereo = true
	wav.mix_rate = 48000
	return wav

func _escuchar_grabacion():
	if audio_grabado == null:
		lbl_instruccion.text = "❌ No hay grabación"
		return
	lbl_instruccion.text = "▶️ Reproduciendo tu voz..."
	if player_grabacion and player_grabacion.playing:
		player_grabacion.stop()
	if not is_instance_valid(player_grabacion):
		player_grabacion = AudioStreamPlayer.new()
		add_child(player_grabacion)
	player_grabacion.stream = audio_grabado
	player_grabacion.volume_db = 20.0
	player_grabacion.bus = "Master"
	player_grabacion.play()
	await player_grabacion.finished
	lbl_instruccion.text = "¿Lo dijiste bien?"

func _on_si():
	_ocultar_evaluacion()
	# Estrella solo cuando dice que lo hizo bien
	_mostrar_estrella()

func _on_no():
	_ocultar_evaluacion()
	lbl_instruccion.text = "¡Inténtalo de nuevo! 💪"
	await get_tree().create_timer(1.0).timeout
	_escuchar()
	lbl_instruccion.text = "🔊 Escucha y repite la palabra"

func _ocultar_evaluacion():
	lbl_evaluar.visible = false
	btn_si.visible = false
	btn_no.visible = false
	btn_escuchar.visible = false

func _siguiente():
	if not area_dibujo.palabra_completada:
		lbl_instruccion.text = "✏️ Traza la palabra primero"
		return
	area_dibujo._limpiar()
	area_dibujo.palabra_completada = false
	_ocultar_evaluacion()
	audio_grabado = null
	if idx < lecciones.size() - 1:
		idx += 1
		_mostrar(idx)
	else:
		idx = 0
		_mostrar(0)

func _on_trazo_completado():
	# Solo marcar que se completó el trazo, sin mostrar estrella
	lbl_instruccion.text = "Graba la palabra"

func _mostrar_estrella():
	if estrella_visible:
		return
	estrella_visible = true
	estrella.visible = true
	await get_tree().create_timer(2.0).timeout
	estrella.visible = false
	estrella_visible = false


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/lecciones/Lecciones.tscn")
