extends CharacterBody2D

var alive = true
const SPEED = 300.0
const JUMP_VELOCITY = -850.0
var player_health = 100
var player_mana = 100
var konami = 0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var staff: AnimatedSprite2D = $staff_body/staff
@onready var gpu_particles_2d_3: GPUParticles2D = $staff_body/staff/GPUParticles2D3
@onready var gpu_particles_2d: GPUParticles2D = $staff_body/staff/GPUParticles2D
@onready var jump: AudioStreamPlayer2D = $Jump
@onready var camera_2d: Camera2D = $Camera2D




func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


#exits the game to the main menu
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("look down"):
		camera_2d.offset.y = 60
	elif Input.is_action_just_released("look down"):
		camera_2d.offset.y =-70
#<<<<<<< HEAD
#=======
	if Input.is_action_just_pressed('exit'):
		get_tree().change_scene_to_file("res://Scenes/pause_menu.tscn")
	Globals.staff_position_x = staff.global_position.x
	Globals.staff_position_y = staff.global_position.y
	
#>>>>>>> f4abb3e552b21741225b9daad35b61982f897baf
	#if Input.is_action_just_pressed("up"):
		#konami += 1
		#print(konami)
	#if Input.is_action_just_pressed("up"):
		#konami += 1
		#print(konami)
	#if Input.is_action_just_pressed("look down"):
		#konami += 1
		#print(konami)
	#if Input.is_action_just_pressed("look down"):
		#konami += 1
		#print(konami)
	#if Input.is_action_just_pressed("left"):
		#konami += 1
		#print(konami)
	#if Input.is_action_just_pressed("right"):
		#konami += 1
		#print(konami)
	#if Input.is_action_just_pressed("left"):
		#konami += 1
		#print(konami)
	#if Input.is_action_just_pressed("right"):
		#konami += 1
		#print(konami)
	#if Input.is_action_just_pressed("b button"):
		#konami += 1
		#print(konami)
	#if Input.is_action_just_pressed("jump"):
		#konami += 1
		#print(konami)
	#if konami == 10:
#<<<<<<< HEAD
		#coin.coin_ammount = 10000000
		#print(coin.coin_ammount)
#=======
		#Globals.coin_ammount = 10000000
		
#>>>>>>> f4abb3e552b21741225b9daad35b61982f897baf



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
	Globals.player_direction = direction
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
		staff.position.y = 1.0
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
		staff.position.y = 7
		gpu_particles_2d.rotation_degrees = 180
		gpu_particles_2d.position.y = 19
		gpu_particles_2d_3.position.y = 19
		#gpu_particles_2d.flip_v = true
		gpu_particles_2d_3.rotation_degrees = 180
		#gpu_particles_2d_3.flip_v = true
