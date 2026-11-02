extends Control
@onready var pausemenu_2: Control = $"."

var pause = false
func _process(delta):
	if Input.is_action_just_pressed("pause"):
		pass
func pauseMenu():
	if pause:
		pausemenu_2.hide()
		Engine.time_scale =1
	else:
		pausemenu_2.show()
		Engine.time_scale = 0
	pause = !pause
