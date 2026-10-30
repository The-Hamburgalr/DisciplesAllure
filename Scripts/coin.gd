extends StaticBody2D 
@export var coin_ammount: int




func coin_collected(coin_ammount: int):
	coin_ammount += 1
	print('coin_ammount ', coin_ammount)
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("add coins(remove later)"):
		coin_collected(coin_ammount)
		#print('help', 'coin_ammount', coin_ammount)
	

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	coin_collected(coin_ammount)
