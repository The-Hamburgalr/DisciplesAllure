extends CharacterBody2D

var alive = true
const SPEED = 300.0
const JUMP_VELOCITY = -850.0
var player_health = 100
var player_mana = 100
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var staff: AnimatedSprite2D = $staff
@onready var gpu_particles_2d_3: GPUParticles2D = $staff/GPUParticles2D3
@onready var gpu_particles_2d: GPUParticles2D = $staff/GPUParticles2D
@onready var jump: AudioStreamPlayer2D = $Jump
@onready var health: ProgressBar = $health
@onready var mana: ProgressBar = $mana

func _ready() -> void:
	pass

var damage = 14


func _damage(damage: int):
	player_health = player_health - damage
	health.value = player_health
	



#exits the game to the main menu
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("hurt (remove later)"):
		damage = 14
		_damage(damage)
	if Input.is_action_just_pressed('exit'):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	
	



func _physics_process(delta: float) -> void:
	#stops evering when player dies
	if !alive:
		return
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		#animated_sprite_2d.animation = 'jumping' replace with jumping animation
		
	if velocity.x > 0 or velocity.x <0:
		animated_sprite_2d.animation = 'Walking'
		#replace will added running animation
		#animated_sprite_2d.animation = 'running'
	else:
		animated_sprite_2d.animation = 'standing'
		#replace with idle animation

	# Handle jump.
	if Input.is_action_just_pressed('jump') and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if direction == 1.0:
		animated_sprite_2d.flip_h = false
		
	elif direction == -1.0:
		animated_sprite_2d.flip_h = true
		
	if direction == 1.0:
		staff.rotation_degrees =0
		staff.flip_v = false
		gpu_particles_2d.rotation_degrees = 0
		#gpu_particles_2d.flip_v = false
		gpu_particles_2d_3.rotation_degrees = 0
		#gpu_particles_2d_3.flip_v = false
		gpu_particles_2d.position.y = -19
		gpu_particles_2d_3.position.y = -19
	
		
	elif direction == -1.0:
		staff.rotation_degrees =180
		staff.flip_v = true
		gpu_particles_2d.rotation_degrees = 180
		gpu_particles_2d.position.y = 19
		gpu_particles_2d_3.position.y = 19
		#gpu_particles_2d.flip_v = true
		gpu_particles_2d_3.rotation_degrees = 180
		#gpu_particles_2d_3.flip_v = true
		
		
	
		
		
		
		
		
		
func die() -> void:
	animated_sprite_2d.animation = "dying"
	alive = false
