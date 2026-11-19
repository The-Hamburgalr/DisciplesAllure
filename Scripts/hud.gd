extends Control


@onready var health: ProgressBar = $health
@onready var mana: ProgressBar = $mana
var damage = 14.0
var alive = true
@onready var hud: Control = $"."
@onready var coin_counter: Label = $"coin counter"
var coin_ammount = Globals.coin_ammount
@onready var control: Control = $Control
var spell_id
@onready var animated_sprite_2d: AnimatedSprite2D = $Control/AnimatedSprite2D
@onready var label: Label = $Control/Label
@onready var label_2: Label = $Control/Label2
@onready var label_3: Label = $Control/Label3


func mana_bar_flash():
	mana.self_modulate =Color(0.361, 0.737, 0.89)
	await Globals.wait(.5)
	mana.self_modulate =Color(1.0, 1.0, 1.0)
	await Globals.wait(.5)
	mana.self_modulate =Color(0.361, 0.737, 0.89)
	await Globals.wait(.5)
	mana.self_modulate =Color(1.0, 1.0, 1.0)
	await Globals.wait(.5)
	mana.self_modulate =Color(0.361, 0.737, 0.89)
	await Globals.wait(.5)
	mana.self_modulate =Color(1.0, 1.0, 1.0)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.mana = 100.0
	Globals.health = 100.0
	health.value = Globals.health
	mana.value = Globals.mana
	hud.show()
	
func _damage(damage: int):
	Globals.health -= damage
	health.value = Globals.health
	if health.value <= 0.0:
		die()

func check_health():
	if health.value == 0:
		die()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mana.value = Globals.mana
	health.value = Globals.health
	coin_ammount = Globals.coin_ammount
	check_health()
	if Input.is_action_just_pressed("hurt (remove later)"):
		#damage = 14 will use when ai has different damage values
		_damage(damage)
	coin_counter.text = str(coin_ammount)
	if mana.value == 0.0 and Input.is_action_just_pressed("cast spell"):
		mana_bar_flash()
		print("flash")
	if Input.is_action_just_pressed("change spell right"):
		spell_id += 1
		if spell_id == 0:
			animated_sprite_2d.show()
			label.hide()
			label_2.hide()
			label_3.hide()
		
		
	
		
func die() -> void:
	#animated_sprite_2d.animation = "dying" have play a dying animation
	alive = false
	hud.hide()
	get_tree().change_scene_to_file("res://Scenes/you died menu.tscn")
	Globals.health = 100.0
	
	


		
