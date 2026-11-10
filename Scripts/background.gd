extends Sprite2D
var sprite_size_x = texture.get_size().x #get_rect().size.x
var sprite_size_y = texture.get_size().y #get_rect().size.y
var scale_upto_x
var scale_upto_y
var test

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#get_viewport().size = Vector2(Globals.screen_size_x, Globals.screen_size_y)
	test = get_viewport().get_visible_rect().size
	Globals.screen_size_x = get_window().size.x
	Globals.screen_size_y = get_window().size.y
	scale_upto_x = Globals.screen_size_x/test.x
	scale_upto_y = Globals.screen_size_y/test.y
	print(scale_upto_x)
	print(scale_upto_y)
	centered
	scale.x = scale_upto_x
	scale.y = scale_upto_y
