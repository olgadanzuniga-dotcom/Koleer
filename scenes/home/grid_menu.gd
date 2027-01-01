extends GridContainer



var tiempo = 0.0
var offset_inicial: Vector2

func _ready():
	offset_inicial = position

func _process(delta):
	tiempo += delta
	position.y = offset_inicial.y + sin(tiempo * 2.0) * 5.0
