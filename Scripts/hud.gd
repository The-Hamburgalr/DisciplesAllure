extends Control

@onready var health: ProgressBar = $health
@onready var mana: ProgressBar = $mana
var damage = 14
var alive = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health.value = 100.0
	mana.value = 0.0

func _damage(damage: int):
	if health.value <= 0:
		alive = false
	health.value = health.value - damage

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("hurt (remove later)"):
		print('no')
		#damage = 14 will use when ai has different damage values
		_damage(damage)
		
func die() -> void:
	#animated_sprite_2d.animation = "dying"
	#alive = false
	pass
