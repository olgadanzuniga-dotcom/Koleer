extends AnimatedSprite2D

var tiempo = 0.0

func _ready():
	play("idle")

func _process(delta):
	tiempo += delta
	position.y = sin(tiempo * 1.2) * 3.0
	modulate = Color(
		1.0,
		1.0 + sin(tiempo * 2.0) * 0.08,
		1.0,
		1.0
	
	)
