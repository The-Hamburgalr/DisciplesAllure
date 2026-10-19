extends Node2D
@onready var nate_dev_scene: Node2D = $"NateDevScene"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup_level()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _setup_level() -> void:
	# connect Enemies
	var Enemies = $nate_dev_scene.get_node_or_null("Enemies")
	if Enemies:
		for EnemyMario in Enemies.get_children():
			EnemyMario.play_died.connect(_on_player_died)







#---------------
#SIGNAL HANDLERS
#---------------
func _on_player_died(body):
	print(body)
	print("Player killed")
