extends ColorRect

var tiempo = 0.0

func _process(delta):
	tiempo += delta
	# Color azul que ondea entre dos tonos
	var r = 0.26
	var g = 0.52 + sin(tiempo * 1.5) * 0.05
	var b = 0.70 + sin(tiempo * 2.0) * 0.08
	color = Color(r, g, b, 1.0)
