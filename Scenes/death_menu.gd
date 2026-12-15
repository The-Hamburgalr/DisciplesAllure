extends Control

var pause_toggle: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false

func _physics_process(delta: float) -> void:
	if Globals.player_dead:
		set_physics_process(false) 
		Globals.player_dead = false
		await Globals.wait(3)
		death_screen()
		
		Globals.health = 100
		

func pause_and_unpause() -> void:
	pause_toggle = !pause_toggle
	get_tree().paused = pause_toggle
	visible = pause_toggle
	if pause_toggle:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
func death_screen() -> void:
	pause_and_unpause()


func _on_menu_pressed() -> void:
	pause_and_unpause()
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	
	
	
	
