extends Control
@onready var health: ProgressBar = $Control/health
@onready var mana: ProgressBar = $Control/mana
@onready var main_player_health: CharacterBody2D = $"health"
@onready var main_player_mana: CharacterBody2D = $"mana"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	health.value = main_player_health.health
	mana.value = main_player_mana.mana 
