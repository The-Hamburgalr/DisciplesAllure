extends Area2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var enemy_health: float
@onready var gpu_particles_2d: GPUParticles2D = $GPUParticles2D
var rand_num: int



var player_health := 100
signal player_died
const SPEED = 100.0
var direction = -1.0



func _ready() -> void:
	enemy_health = 100
	gpu_particles_2d.emitting = false
	
	
func _process(delta: float) -> void:
	position.x += direction * SPEED * delta
	



func _on_timer_timeout() -> void:
	direction *= -1
	sprite_2d.flip_h = !sprite_2d.flip_h



func died():
	print('died')
	rand_num = randf_range(0, 100)
	print(rand_num)
	if rand_num > 25:
		Globals.spawn_coin = true
	Globals.coin_cords = Vector2(global_position.x, global_position.y)
	await Globals.wait(0.016)
	Globals.spawn_coin = false

func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		Globals.health -= 30.0
		Globals.player_hurt = true
		print(Globals.health)


func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if area.name == "fireball":
		enemy_health -= 34
		if enemy_health <= 0:
			set_deferred("monitoring", false)
			gpu_particles_2d.emitting = true
			sprite_2d.modulate = Color('8e8e8e')
			await Globals.wait(.5)
			sprite_2d.modulate = Color('575757')
			await Globals.wait(.5)
			sprite_2d.modulate = Color('383838')
			await Globals.wait(.5)
			sprite_2d.modulate = Color('000000')
			hide()
			died()
		else:
			sprite_2d.modulate = Color('ff3316')
			await Globals.wait(.2)
			sprite_2d.modulate = Color('ffffff')
