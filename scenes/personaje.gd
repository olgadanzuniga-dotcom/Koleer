extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D
@onready var fondo = get_node_or_null("/root/Mexico/FondoLayer/FondoImagen")

var tiempo = 0.0
var dir = Vector2.ZERO

# Estas variables las controlan los botones
var mover_izq = false
var mover_der = false
var mover_arr = false
var mover_aba = false

func _process(delta):
	tiempo += delta
	dir = Vector2.ZERO

	if mover_izq:
		dir.x -= 1
		sprite.flip_h = true
	if mover_der:
		dir.x += 1
		sprite.flip_h = false
	if mover_arr:
		dir.y -= 1
	if mover_aba:
		dir.y += 1

	position += dir.normalized() * 150 * delta

	if dir != Vector2.ZERO:
		if sprite.animation != "walk":
			sprite.play("walk")
		sprite.offset = Vector2(0, 0)
	else:
		if sprite.animation != "idle":
			sprite.play("idle")
		sprite.offset = Vector2(0, sin(tiempo * 3.0) * 2.0)

	if fondo:
		fondo.position = Vector2(-4000 + position.x * 0.2, -4000 + position.y * 0.2)
