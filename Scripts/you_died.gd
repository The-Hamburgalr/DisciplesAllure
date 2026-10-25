extends Control
@onready var go_to_main_menu: Button = $"go to main menu"
@onready var control: Control = $"."



	
func _ready() -> void:
	#control.set_focus()
	pass

func _on_go_to_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
