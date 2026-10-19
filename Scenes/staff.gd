extends AnimatedSprite2D

const SPEED = 300.0
@onready var main_player: CharacterBody2D = $".."
@onready var staff: AnimatedSprite2D = $"."

var direction := Input.get_axis("left", "right")

func _physics_process(delta: float) -> void:
	if direction:
		main_player.velocity.x = direction * SPEED
	else:
		main_player.velocity.x = move_toward(main_player.velocity.x, 0, SPEED)
		
	print(direction)
	

	
	
	
	
		
# "Alright, I've been thinking. When life gives you lemons, don't make lemonade - make life take the lemons back! Get mad! I don't want your damn lemons, what am I supposed to do with these? Demand to see life's manager. Make life rue the day it thought it could give Cave Johnson lemons. Do you know who I am? I'm the man who's gonna burn your house down! With the lemons. I'm going to to get my engineers to invent a combustible lemon that burns your house down!" -cave johnson
		
