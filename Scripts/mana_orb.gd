extends StaticBody2D 
var coin_ammount: int = Globals.coin_ammount
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var dissable_coin = false

func coin_collected():
	Globals.mana = 100
	animated_sprite_2d.hide()
	dissable_coin = true
	

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name == "CharacterBody2D" and dissable_coin == false and Globals.mana <= 50:
		coin_collected()
