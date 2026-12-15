extends CharacterBody2D

var ground = 1
var alive = true
const SPEED = 300.0
const JUMP_VELOCITY = -850.0
var player_mana = 100
var konami = 0
var standing_direction
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var staff: AnimatedSprite2D = $staff_body/staff
@onready var gpu_particles_2d_3: GPUParticles2D = $staff_body/staff/GPUParticles2D3
@onready var gpu_particles_2d: GPUParticles2D = $staff_body/staff/GPUParticles2D
@onready var jump: AudioStreamPlayer2D = $Jump
@onready var camera_2d: Camera2D = $Camera2D
@onready var hud: Control = $CanvasLayer/Hud
var playing: bool = false





func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


#exits the game to the main menu
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("look down"):
		camera_2d.offset.y = 60
	elif Input.is_action_just_released("look down"):
		camera_2d.offset.y =-70
	Globals.staff_position_cords = Vector2(staff.global_position.x, staff.global_position.y)
	if is_on_floor():
		ground = 1



func _physics_process(delta: float) -> void:
	#stops evering when player dies
	if !alive:
		#I don't know what this does but I'm too scared to delete it
		pass
	if Globals.player_dead == true:
		pass
		#animated_sprite_2d.animation ="dead"
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		#animated_sprite_2d.animation = 'jumping' replace with jumping animation
		
	if velocity.x > 0 or velocity.x <0:
		animated_sprite_2d.animation = 'Walking'
		#replace will added running animation
		#animated_sprite_2d.animation = 'running'
	#elif 
		animated_sprite_2d.animation = 'standing'
		#replace with idle animation

	# Handle jump.
	if Input.is_action_just_pressed('jump') and is_on_floor() and ground == 1:
		ground = 0
		velocity.y = JUMP_VELOCITY
		jump.play()
		#print("ground")
		#print(ground)
	if Input.is_action_just_pressed("jump") and not is_on_floor() and Globals.spell_id == 2 and Globals.mana >= 6 and Globals.double_jump_cooldown == false and ground == 0:
		print(Globals.double_jump_cooldown)
		ground = 1
		velocity.y = JUMP_VELOCITY
		Globals.mana -= 6
		jump.play()
		Globals.double_jump_cooldown = true
		#print("air")
		#print(ground)
		#print(Globals.double_jump_cooldown)
	#if velocity.y >= 1 and playing == false:
		#playing=true
		#animated_sprite_2d.animation ="FREE_FALLING"
		#await animated_sprite_2d.animation_finished == true
		#playing = false
	if Input.is_action_just_pressed("jump"):
		animated_sprite_2d.animation ="Jump"
		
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
	
	if animated_sprite_2d.flip_h == false:
		standing_direction = 1
	else:
		standing_direction = -1
	Globals.player_direction = standing_direction
		
		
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
		
	if Globals.player_hurt == true:
		modulate = Color(0.984, 0.0, 0.0)
		Globals.wait(.5)
		modulate = Color(1.0, 1.0, 1.0)
		Globals.wait(.5)
		modulate = Color(0.984, 0.0, 0.0)
		Globals.wait(.5)
		modulate = Color(1.0, 1.0, 1.0)
		Globals.player_hurt = false
	 


	
func player_died():
	animated_sprite_2d.stop()
	await animated_sprite_2d.animation_finished
	print('dead')
	animated_sprite_2d.play('dead')
	await animated_sprite_2d.animation_finished
	if Globals.player_dead == true:
		set_process_input(false)
		hud.hide()
		player_died()
	elif Globals.player_dead == false:
		hud.show()   
	

func _on_menu_pressed() -> void:
	pass # Replace with function body.
