extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D

var tiempo = 0.0

func _ready():
	sprite.play("idle")

func _process(delta):
	tiempo += delta
	var respira = 1.0 + sin(tiempo * 2.0) * 0.03
	sprite.scale = Vector2(1.0, respira)
