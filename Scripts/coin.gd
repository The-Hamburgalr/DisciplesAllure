extends StaticBody2D
@export var coin_ammount: int



func coin_collected(coin_ammount: int):
	coin_ammount = coin_ammount +1
	return coin_ammount
	
func _ready() -> void:
	pass
	#if coin_ammount:
		#pass
	

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	pass # Replace with function body.
