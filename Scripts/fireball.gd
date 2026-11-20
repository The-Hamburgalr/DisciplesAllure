extends Area2D
const SPEED = 250.0
@onready var fireball: Area2D = $"."
@onready var fireball_sprite: AnimatedSprite2D = $fireball_sprite
var hit_something: bool = false
var cooldown: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fireball.hide()

func cooldown_function():
	cooldown = true
	Globals.fireball_cooldown = cooldown
	await Globals.wait(2)
	cooldown = false
	Globals.fireball_cooldown = cooldown

func cast_fireball(delta: float):
	Globals.mana -= 15
	print(Globals.player_direction)
	fireball.global_position = Globals.staff_position_cords
	print(fireball.position.y)
	hit_something = false
	fireball.show()
	print("doesn't break")
	print("direction",Globals.player_direction)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("cast spell") and Globals.mana > 14 and Globals.spell_id == 0 and cooldown == false:
		hit_something = false
		cast_fireball(delta)
		cooldown_function()

func _physics_process(delta: float) -> void:
	if hit_something == false:
		fireball.position.x += SPEED * Globals.player_direction * delta
	elif hit_something == true:
		fireball.hide()
		global_position = Vector2(1000000, 1000000)
		

func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	hit_something = true
