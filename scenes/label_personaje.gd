extends Label

var textos = [
	"Por favor escoge un personaje",
	"Xijtlapejpeni se tlajtoli",
	"Ts'ib u péejenil"
]

var idx = 0
var timer = 0.0

func _process(delta):
	timer += delta
	if timer >= 5.0:
		timer = 0.0
		idx = (idx + 1) % textos.size()
		text = textos[idx]
