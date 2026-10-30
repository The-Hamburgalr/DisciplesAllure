extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	testEcs()
func resume():
	get_tree().paused = false
func pause():
	get_tree().paused = true
	show()
	
func testEcs():
	if Input.is_action_just_pressed("esc") and !get_tree().paused:
		pause()
	elif Input.is_action_just_pressed("esc") and get_tree().paused:
		resume()
		

	

func _on_resume_pressed() -> void:
	resume()
	get_tree().reload_current_scene()

func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/setting.tscn")
	

func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
