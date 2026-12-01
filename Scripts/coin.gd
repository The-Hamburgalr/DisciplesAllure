extends StaticBody2D 
var coin_ammount: int = Globals.coin_ammount
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var dissable_coin: bool = true


func _ready() -> void:
	dissable_coin = true
	animated_sprite_2d.hide()

func coin_collected():
	Globals.coin_ammount += 1
	animated_sprite_2d.hide()
	dissable_coin = true
	
	
	
func _process(delta: float) -> void:
	Globals.spawn_coin
	if Input.is_action_just_pressed("add coins(remove later)"):
		coin_collected()
	if Globals.spawn_coin == true:
		set_global_position(Globals.coin_cords)
		print('position',"",position)
		dissable_coin = false
		animated_sprite_2d.show()
		#print('help', 'coin_ammount', coin_ammount)
	

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name == "CharacterBody2D" and dissable_coin == false:
		coin_collected()
