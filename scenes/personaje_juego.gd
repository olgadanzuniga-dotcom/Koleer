extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D
@onready var fondo = get_node_or_null("/root/Mexico/FondoLayer/FondoImagen")

var tiempo = 0.0

func _process(delta):
	tiempo += delta
	var dir = Vector2.ZERO

	if Input.is_key_pressed(KEY_RIGHT):
		dir.x += 1
		sprite.flip_h = false
	if Input.is_key_pressed(KEY_LEFT):
		dir.x -= 1
		sprite.flip_h = true
	if Input.is_key_pressed(KEY_DOWN):
		dir.y += 1
	if Input.is_key_pressed(KEY_UP):
		dir.y -= 1

	position += dir.normalized() * 150 * delta

	if dir != Vector2.ZERO:
		if sprite.animation != "Walk":
			sprite.play("Walk")
		sprite.scale = Vector2(1.0, 1.0)
	else:
		if sprite.animation != "Idle":
			sprite.play("Idle")
		var respira = 1.0 + sin(tiempo * 2.0) * 0.03
		sprite.scale = Vector2(1.0, respira)

	if fondo:
		fondo.position = Vector2(-4000 + position.x * 0.2, -4000 + position.y * 0.2)
