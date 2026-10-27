extends Control


@onready var health: ProgressBar = $health
@onready var mana: ProgressBar = $mana
var damage = 14
var alive = true
@onready var hud: Control = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health.value = 100
	mana.value = 0
	hud.show()
	health.value = 100

func _damage(damage: int):
	health.value = health.value - damage
	print(health.value)
	if health.value <= 0:
		die()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("hurt (remove later)"):
		#damage = 14 will use when ai has different damage values
		_damage(damage)
		
func die() -> void:
	#animated_sprite_2d.animation = "dying" have play a dying animation
	alive = false
	hud.hide()
	get_tree().change_scene_to_file("res://Scenes/you died menu.tscn")
