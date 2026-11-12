extends Sprite2D
var sprite_size_x = texture.get_size().x #get_rect().size.x
var sprite_size_y = texture.get_size().y #get_rect().size.y
var test
var x

# Called when the node enters the scene tree for the first time.
func get_gcf_of_screen():
	x = get_viewport().get_visible_rect().size.x


func _ready() -> void:
<<<<<<< Updated upstream
	test = get_viewport().get_visible_rect().size
	Globals.screen_size_x = get_window().size.x
	Globals.screen_size_y = get_window().size.y
	#scale_upto_x = Globals.screen_size_x / test.x
	#scale_upto_y = Globals.screen_size_y / test.y
	#print(scale_upto_x)
	#print(scale_upto_y)
	#scale.x = scale_upto_x
	#scale.y = scale_upto_y
=======
	
	scale = get_viewport().get_visible_rect().size / Vector2(365, 648)
>>>>>>> Stashed changes
