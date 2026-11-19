extends Area2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var enemy_health: float



var player_health := 100
signal player_died
const SPEED = 100.0
var direction = -1.0



func _ready() -> void:
	enemy_health = 100
	
	
func _process(delta: float) -> void:
	position.x += direction * SPEED * delta
	



func _on_timer_timeout() -> void:
	direction *= -1
	sprite_2d.flip_h = !sprite_2d.flip_h





func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		Globals.health -= 30.0
		print(Globals.health)


func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if area.name == "fireball":
		enemy_health -= 34
		if enemy_health <= 0:
			collision_shape_2d.disabled = true
			hide()
