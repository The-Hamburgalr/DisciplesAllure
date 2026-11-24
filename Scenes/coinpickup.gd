class_name HealthPickup extends CharacterBody2D


const COIN_PICKUP_AUDIO = preload("uid://qssmo6vofiqm")
var coin_amount = Globals.coin_ammount

var bounce_count

@onready var area_2d: Area2D = $Area2D

func _ready() -> void:
	area_2d.body_entered.connect( _on_player_entered )
	pass

func _physics_process(delta: float) -> void:
	pass
func _on_player_entered( n : Node2D ) -> void:
	if n is Node2D:
		n.coin_amount += 1
		area_2d.body_entered.disconnect( _on_player_entered )
		AudioStreamWAV.load_from_file("res://Sounds/160503__timmy_h123__item_05.wav" )
		queue_free()
		
	pass
