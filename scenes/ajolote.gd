extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D

var tiempo = 0.0
var tam = 0.5

func _ready():
	sprite.play("ide")
	sprite.scale = Vector2(tam, tam)

func _process(delta):
	tiempo += delta
	var respira = tam + sin(tiempo * 2.0) * 0.03
	sprite.scale = Vector2(tam, respira)
