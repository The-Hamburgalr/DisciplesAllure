extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_level_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://level_select.tscn")
	
	



func _on_select_character_pressed() -> void:
	get_tree().change_scene_to_file("res://charactor_select.tscn")



func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
