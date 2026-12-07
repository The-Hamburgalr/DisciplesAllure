extends StaticBody2D 
var coin_ammount: int = Globals.coin_ammount
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func orb_collected():
	Globals.mana = 100


	

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name == "CharacterBody2D":
		orb_collected()
