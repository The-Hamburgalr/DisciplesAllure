class_name DropData extends Resource
@export var item : ItemData
@export_range(0, 100, 1, "suffix:%" ) var probability : float = 100
@export_range(1, 10, "suffix:items" ) var min_amount : int = 1
@export_range(1, 10, "suffix:items" ) var amx_amount : int = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
