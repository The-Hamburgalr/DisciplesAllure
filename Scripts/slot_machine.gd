extends Sprite2D
@onready var area_2d: Area2D = $Area2D
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
var on_slotmachine:bool
var rand_num: int
@onready var mana_orb: StaticBody2D = $"../mana_orb"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	on_slotmachine = 0
	mana_orb.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("accept") and on_slotmachine == true:
		rand_num = randf_range(0, 100)
		if Globals.coin_ammount <= 0:
			Globals.health -= 25
			if rand_num <= 2.5:
				mana_orb.show()
		else:
			Globals.coin_ammount -= 1
			if rand_num <= 2.5:
				mana_orb.show()


func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	on_slotmachine = 1


func _on_area_2d_body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	on_slotmachine = 0
