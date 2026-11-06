extends Sprite2D
@onready var background_sprite: Sprite2D = $"."
var sprite_size_x = get_rect().size.x
var sprite_size_y = get_rect().size.y
var scale_upto_x
var scale_upto_y

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.screen_size_x = get_viewport().size.x
	Globals.screen_size_y = get_viewport().size.y
	scale_upto_x = Globals.screen_size_x/sprite_size_x
	scale_upto_y = Globals.screen_size_y/sprite_size_y
	
	scale.x = scale_upto_x
	scale.y = scale_upto_y
