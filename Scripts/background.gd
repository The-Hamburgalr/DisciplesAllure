extends Sprite2D
var sprite_size_x = texture.get_size().x #get_rect().size.x
var sprite_size_y = texture.get_size().y #get_rect().size.y
var test

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scale.x = get_viewport().size.x / 648
	scale.y =get_viewport().size.y / 448
	print(scale.y, ' ',get_viewport().size.y)
	print(scale.x, " ",get_viewport().size.x)
