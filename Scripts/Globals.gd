extends Node
var coin_ammount: int 
var health: float
var player_direction: int
var staff_position_x: float
var staff_position_y: float
var screen_size_x
var screen_size_y
	

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
