extends RefCounted
class_name ResourceManager

var numbers: float = 100.0
var production_rate: float = 0.1
signal numbers_changed(new_value: float)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	numbers_changed.emit(numbers)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	numbers_changed.emit(numbers)
