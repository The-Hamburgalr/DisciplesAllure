extends Control

var pause_toggle: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false

func _physics_process(delta: float) -> void:
	if Globals.player_dead:
		#get_tree().paused = Globals.player_dead
		set_process_unhandled_key_input(false)
		await Globals.wait(3)
		Globals.player_dead= false
		death_screen()

func death_screen() -> void:
	pause_toggle = true
	get_tree().paused = pause_toggle
	visible = pause_toggle
	if pause_toggle:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	
