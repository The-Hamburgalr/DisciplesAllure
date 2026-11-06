extends Control
@onready var sprite_2d: Sprite2D = $"../Sprite2D"



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".".grab_focus()
	Globals.screen_size_x = get_viewport().size.x
	Globals.screen_size_y = get_viewport().size.y
	#pause_menu.visible = false



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("exit"):
		get_tree().quit()
	if Input.is_action_just_pressed("ui_cancel"):
		toggle_pause()




func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/tutorial_level.tscn")
	



func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/setting.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()

func toggle_pause():
	pass #Im just trying to test coins
	#get_tree().paused = !get_tree().paused
	#pause_menu.visible = get_tree().paused
	
	
