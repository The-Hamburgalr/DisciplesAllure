extends Node
var coin_ammount: int 
var health: float
var player_direction: int
var staff_position_cords
var screen_size_x
var screen_size_y
var player_direction_fireball
var mana

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
