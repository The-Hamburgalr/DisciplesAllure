extends Area2D
@onready var sprite_2d: Sprite2D = $Sprite2D


signal player_died
const SPEED = 100.0
var direction = -1.0



func _ready() -> void:
	pass
	
	
func _process(delta: float) -> void:
	position.x += direction * SPEED * delta
	



func _on_timer_timeout() -> void:
	direction *= -1
	sprite_2d.flip_h = !sprite_2d.flip_h


func _on_body_entered(body: Node2D) -> void:
	print(body)
	if body.name == "CharacterBody2D":
		Globals.health -= 30
