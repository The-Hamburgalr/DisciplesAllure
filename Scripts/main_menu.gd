extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".".grab_focus()
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("exit"):
		get_tree().quit()
	




func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/tutorial_level.tscn")
	



func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/setting.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
	
