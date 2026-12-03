extends Control

var pause_toggle: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false

func _process(delta: float) -> void:
	if Globals.player_dead == true:
		death_screen()

func death_screen() -> void:
	pause_toggle = !pause_toggle
	get_tree().paused = pause_toggle
	visible = pause_toggle
	if pause_toggle:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
