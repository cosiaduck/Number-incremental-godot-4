extends Control
var manager = ResourceManager.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	manager.numbers_changed.connect(_on_numbers_changed)
	var label = $"Top Bar/NumbersLabel"
	$"Top Bar/NumbersLabel".text = "Numbers: " + str(manager.numbers)

func _on_numbers_changed(new_value: float) -> void:
	$"Top Bar/NumbersLabel".text = "Numbers: " + str(int(new_value))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	manager.numbers += manager.production_rate*delta
	manager.numbers_changed.emit(manager.numbers)
	pass
