extends CharacterBody2D

const VELOCIDAD = 150
const GRAVEDAD = 600
const FUERZA_SALTO = -300

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta):
	# Gravedad
	if not is_on_floor():
		velocity.y += GRAVEDAD * delta

	# Saltar
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = FUERZA_SALTO

	# Moverse izquierda o derecha
	if Input.is_action_pressed("ui_right"):
		velocity.x = VELOCIDAD
		sprite.play("walk")
		sprite.flip_h = false
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -VELOCIDAD
		sprite.play("walk")
		sprite.flip_h = true
	else:
		velocity.x = 0
		sprite.play("idle")

	move_and_slide()
