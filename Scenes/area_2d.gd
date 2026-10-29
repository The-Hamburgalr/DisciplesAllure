extends Area2D
@onready var area_2d: Area2D = $"."


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func die() -> void:
	#animated_sprite_2d.animation = "dying" have play a dying animation
	get_tree().change_scene_to_file("res://Scenes/you died menu.tscn")


func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	die()
