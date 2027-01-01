extends Sprite2D

func _ready():
	var tex = load("res://animales/fondofinal.png")
	texture = tex
	centered = false
	position = Vector2(-4000, -4000)
	scale = Vector2(4.0, 4.0)
	region_enabled = true
	region_rect = Rect2(-4000, -4000, 9000, 9000)
