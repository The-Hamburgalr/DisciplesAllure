extends Area2D
const SPEED = 250.0
var direction = Globals.player_direction
@onready var fireball: Area2D = $"."
@onready var fireball_sprite: AnimatedSprite2D = $fireball_sprite
var hit_somthing: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fireball.position.x = Globals.staff_position_x
	fireball.position.y = Globals.staff_position_y
	fireball.hide()

func cast_fireball(delta: float):
	print(direction)
	fireball.position.x = Globals.staff_position_x
	print(fireball.position.x)
	fireball.position.y = Globals.staff_position_y
	print(fireball.position.y)
	fireball.show()
	print("doesn't break")
	while hit_somthing != true:
		if hit_somthing == false:
			fireball.position.x += SPEED * direction * delta
			print('moving')
		elif hit_somthing == true:
			fireball.hide()
			print("not moving")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("cast spell"):
		cast_fireball(delta)

	


func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name != "CharacterBody2D":
		hit_somthing = true
