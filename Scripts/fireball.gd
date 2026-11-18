extends Area2D
const SPEED = 250.0
@onready var fireball: Area2D = $"."
@onready var fireball_sprite: AnimatedSprite2D = $fireball_sprite
var hit_somthing: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fireball.hide()

func cast_fireball(delta: float):
	Globals.mana -= 15
	print(Globals.player_direction)
	fireball.position = Globals.staff_position_cords
	print(fireball.position.y)
	fireball.show()
	print("doesn't break")
	while  hit_somthing != hit_somthing:
		if hit_somthing == false:
			fireball.position.x += SPEED * Globals.player_direction * delta
			Globals.wait(.5)
			print(fireball.position.x)
		elif hit_somthing == true:
			fireball.hide()
			hit_somthing = false
			print("not moving")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("cast spell") and Globals.mana > 0 and hit_somthing != true:
		hit_somthing = false
		cast_fireball(delta)

	


func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	print(body.name)
	hit_somthing = false
	if body.name != "staff_body" or body.name != "CharacterBody2D":
		hit_somthing = true
