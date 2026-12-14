extends Control


@onready var health: ProgressBar = $health
@onready var mana: ProgressBar = $mana
var damage = 14.0
var alive = true
@onready var hud: Control = $"."
@onready var coin_counter: Label = $"coin counter"
var coin_ammount = Globals.coin_ammount
@onready var control: Control = $Control
var spell_id: int = 0
@onready var animated_sprite_2d: AnimatedSprite2D = $Control/AnimatedSprite2D
@onready var label: Label = $Control/Label
@onready var label_2: Label = $Control/Label2
var konami: int = 1
@onready var cooldown: Label = $Control/Control/cooldown
var time_left: float = 0.0
@onready var timer: Timer = $Control/Control/Timer
var jump_repeat: bool = false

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
	animated_sprite_2d.show()
	label.hide()
	label_2.hide()
	cooldown.hide()
	
func countdown(seconds: int):
	mana.value = Globals.mana
	cooldown.show()
	timer.start(seconds)
	while timer.time_left != 0:
		cooldown.text = str(snapped(timer.time_left, 0.01))
		await Globals.wait(0.01)
	await timer
	cooldown.hide()
	
func _damage(damage: int):
	Globals.health -= damage
	health.value = Globals.health
	if health.value <= 0.0:
		Globals.player_dead = true

func check_health():
	if health.value == 0:
		Globals.player_dead = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Globals.spell_id = spell_id
	mana.value = Globals.mana
	Globals.mana= mana.value
	health.value = Globals.health
	coin_ammount = Globals.coin_ammount
	if Globals.fireball_cooldown == true:
		countdown(2)
		await timer
		Globals.fireball_cooldown = false
	if Globals.double_jump_cooldown == true and jump_repeat == false:
		jump_repeat = true
		countdown(2)
		await timer.timeout
		jump_repeat = false
		Globals.double_jump_cooldown = false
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
		if spell_id >= 3:
			spell_id = 0
		if spell_id == 0:
			animated_sprite_2d.show()
			label.hide()
			label_2.hide()
		elif  spell_id == 1:
			animated_sprite_2d.hide()
			label.show()
			label_2.hide()
		elif  spell_id == 2:
			animated_sprite_2d.hide()
			label.hide()
			label_2.show()
			
	if Input.is_action_just_pressed("change spell left"):
		spell_id -= 1
		print(spell_id)
		if spell_id < 0:
			spell_id = 2
		if spell_id == 0:
			animated_sprite_2d.show()
			label.hide()
			label_2.hide()
		elif  spell_id == 1:
			animated_sprite_2d.hide()
			label.show()
			label_2.hide()
		elif  spell_id == 2:
			animated_sprite_2d.hide()
			label.hide()
			label_2.show()
		
	if Input.is_action_just_pressed("cast spell") and spell_id == 1 and Globals.mana == 100 and Globals.in_casino == false:
		Globals.mana = 0
		print("casino")
		get_tree().change_scene_to_file("res://Scenes/casino.tscn")
	elif Input.is_action_just_pressed("cast spell") and spell_id == 1 and Globals.mana == 100 and Globals.in_casino:
		Globals.mana -= 25
		get_tree().change_scene_to_file("res://Scenes/tutorial_level.tscn")
	#konami code I will get it to work later -steven
	#if Input.is_action_just_pressed("konami code up"):
		#konami += 1
		#print("konami 1")
	#elif Input.is_action_just_pressed("konami code up") and konami == 1:
		#konami += 1
		#print("konami 2")
	#elif Input.is_action_just_pressed("konami code down") and konami == 2:
		#konami += 1
		#print("konami 3")
	#elif Input.is_action_just_pressed("konami code down") and konami == 3:
		#konami += 1
		#print("konami 4")
	#elif Input.is_action_just_pressed("konami code left") and konami == 4:
		#konami += 1
		#print("konami 5")
	#elif Input.is_action_just_pressed("konami code right") and konami == 5:
		#konami += 1
		#print("konami 6")
	#elif Input.is_action_just_pressed("konami code left") and konami == 6:
		#konami += 1
		#print("konami 7")
	#elif Input.is_action_just_pressed("konami code right") and konami == 7:
		#konami += 1
		#print("konami 8")
	#elif Input.is_action_just_pressed("konami code b") and konami == 8:
		#konami += 1
		#print("konami 9")
	#elif Input.is_action_just_pressed("konami code a") and konami == 9:
		#konami += 1
		#print("konami 10")
	#elif konami == 10:
		#Globals.coin_ammount = 100000000
	#else:
		#konami = 0

func die() -> void:
	alive = false
	hud.hide()
	get_tree().change_scene_to_file("res://Scenes/you died menu.tscn")
	Globals.health = 100.0
