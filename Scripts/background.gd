extends Sprite2D
var sprite_size_x = texture.get_size().x #get_rect().size.x
var sprite_size_y = texture.get_size().y #get_rect().size.y




func _ready() -> void:
	scale = get_viewport().get_visible_rect().size/Vector2(  682,384)
	position = get_viewport_rect().size / 2.0
