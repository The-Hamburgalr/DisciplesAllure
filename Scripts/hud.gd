extends Control


@onready var health: ProgressBar = $health
@onready var mana: ProgressBar = $mana
var damage = 14.0
var alive = true
@onready var hud: Control = $"."
@onready var coin_counter: Label = $"coin counter"
@onready var coin_trigger: Area2D = get_tree().get_first_node_in_group("coin_stuffs")
var coin_ammount = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health.value = 100.0
	mana.value = 0.0
	hud.show()
	print('your mom.com')
	print("HUD created at: ", get_path())
	
func _damage(damage: int):
	health.value = health.value - damage
	print(damage)
	print(health.value)
	if health.value <= 0.0:
		die()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("hurt (remove later)"):
		#damage = 14 will use when ai has different damage values
		_damage(damage)
	if coin_trigger.body_shape_entered or Input.is_action_just_pressed("add coins(remove later)"):
		coin_stuff(coin_ammount)
		
func die() -> void:
	#animated_sprite_2d.animation = "dying" have play a dying animation
	alive = false
	hud.hide()
	get_tree().change_scene_to_file("res://Scenes/you died menu.tscn")
	health.value = 100.0
	
func coin_stuff(coin_amount: int):
	coin_amount = coin_amount + 1
	print(coin_amount)
	coin_counter.text = str(coin_amount)
		
