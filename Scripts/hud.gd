extends Control


@onready var health: ProgressBar = $health
@onready var mana: ProgressBar = $mana
var damage = 14.0
var alive = true
@onready var hud: Control = $"."
@onready var coin_counter: Label = $"coin counter"
var coin_ammount = Globals.coin_ammount




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.health = 100.0
	health.value = Globals.health
	mana.value = 0.0
	hud.show()
	print('your mom.com')
	print("HUD created at: ", get_path())
	
func _damage(damage: int):
	Globals.health -= damage
	health.value = Globals.health
	if health.value <= 0.0:
		die()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	coin_ammount = Globals.coin_ammount
	if Input.is_action_just_pressed("hurt (remove later)"):
		#damage = 14 will use when ai has different damage values
		_damage(damage)
	coin_counter.text = str(coin_ammount)
	if Input.is_action_just_pressed("add coins(remove later)"):
		#coin_ammount += 1
		#print(coin_ammount)
		pass
		
func die() -> void:
	#animated_sprite_2d.animation = "dying" have play a dying animation
	alive = false
	hud.hide()
	get_tree().change_scene_to_file("res://Scenes/you died menu.tscn")
	Globals.health = 100.0

		
