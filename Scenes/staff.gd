extends Control

@onready var staff: AnimatedSprite2D = $staff
@onready var gpu_particles_2d: GPUParticles2D = $GPUParticles2D
@onready var gpu_particles_2d_3: GPUParticles2D = $GPUParticles2D3
var direction := Input.get_axis("left", "right")

func _process(delta: float) -> void:
	
	if direction == 1.0:
		staff.rotate(0)
		
	elif direction == -1.0:
		staff.rotate(180)
		staff.flip_v = true
		
#"Alright, I've been thinking. When life gives you lemons, don't make lemonade - make life take the lemons back! Get mad! I don't want your damn lemons, what am I supposed to do with these? Demand to see life's manager. Make life rue the day it thought it could give Cave Johnson lemons. Do you know who I am? I'm the man who's gonna burn your house down! With the lemons. I'm going to to get my engineers to invent a combustible lemon that burns your house down!" -cave johnson
		
