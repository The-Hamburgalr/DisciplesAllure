extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	#sorry I messed up this is when the start button is pressed
	get_tree().change_scene_to_file("res://Scenes/tutorial_level.tscn")
	#if more levels get added we could change that to a save screen
	



func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/setting.tscn")



func _on_quit_pressed() -> void:
	get_tree().quit()
