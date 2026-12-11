extends Node
var coin_ammount: int 
var health: float
var player_direction: int
var staff_position_cords
var screen_size_x
var screen_size_y
var player_direction_fireball
var mana
var spell_id
var fireball_cooldown
var double_jump_cooldown: bool = false
var player_hurt: bool = false
var spawn_coin: bool
var coin_cords: Vector2
var player_dead: bool = false
var in_casino:bool = false

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
	#correct syntax for the wait function "await Globals.wait(seconds_go_here)"
