extends CharacterBody2D

# ==================== CONFIGURACIÓN ====================
const VELOCIDAD = 120.0
const LIMITES = Rect2(20, 20, 580, 330)

# ==================== NODOS ====================
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sombra: ColorRect = $Sombra

# ==================== VARIABLES ====================
var mapa: Node = null

# ==================== INICIALIZACIÓN ====================
func _ready():
	mapa = get_parent()

# ==================== MOVIMIENTO ====================
func _physics_process(delta):
	var direccion = Vector2.ZERO

	# Flechas del teclado
	if Input.is_action_pressed("ui_right"):
		direccion.x += 1
	if Input.is_action_pressed("ui_left"):
		direccion.x -= 1
	if Input.is_action_pressed("ui_down"):
		direccion.y += 1
	if Input.is_action_pressed("ui_up"):
		direccion.y -= 1

	# Joystick virtual
	if mapa and mapa.has_method("get_joystick_input"):
		var joy = mapa.get_joystick_input()
		if joy.length() > 0.1:
			direccion += joy

	# Normalizar para evitar movimiento diagonal rápido
	if direccion.length() > 1.0:
		direccion = direccion.normalized()

	velocity = direccion * VELOCIDAD
	move_and_slide()

	# Limitar dentro del mapa
	position.x = clamp(position.x, LIMITES.position.x, LIMITES.end.x)
	position.y = clamp(position.y, LIMITES.position.y, LIMITES.end.y)

	# Animaciones
	_actualizar_animacion(direccion)

	# Sombra sigue al personaje
	if sombra:
		sombra.position = Vector2(-8, 16)

func _actualizar_animacion(direccion: Vector2):
	if direccion.length() > 0.1:
		sprite.play("walk")
		if direccion.x > 0:
			sprite.flip_h = false
		elif direccion.x < 0:
			sprite.flip_h = true
	else:
		sprite.play("idle")
