extends Area2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D



var player_health := 100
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
	if body.name == "CharacterBody2D":
		Globals.health -= 30.0
		print(Globals.health)
		
