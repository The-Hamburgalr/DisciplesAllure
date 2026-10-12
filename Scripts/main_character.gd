
var SPEED = 300.0
var gravity = 10
var velocity = Vector2(0, 0)

func _physics_process(delta: float) -> void:
	move_character()

func move_character():
	velocity.x = -SPEED
	velocity.y += gravity

	velocity = move_and_slide(velocity, Vector2.UP)
