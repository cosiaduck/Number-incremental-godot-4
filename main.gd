extends Control
var manager = ResourceManager.new()
var data = GeneratorData.new()
var first_generator = preload("res://first_generator.tres")
var generator_one = Generator.new(first_generator)
var generator_two = Generator.new(first_generator)
var first_generators: Array[Generator] = [generator_one, generator_two]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	manager.numbers_changed.connect(_on_numbers_changed)
	var label = $"Top Bar/NumbersLabel"
	$"Top Bar/NumbersLabel".text = "Numbers: " + str(manager.numbers)
	generator_one.amount = 2
	generator_two.amount = 5
	generator_one.calculate_prduction()
	generator_two.calculate_prduction()
	print(generator_one.production)
	print(generator_two.production)

func _on_numbers_changed(new_value: float) -> void:
	$"Top Bar/NumbersLabel".text = "Numbers: " + str(int(new_value))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	manager.numbers += manager.production_rate*delta
	manager.numbers_changed.emit(manager.numbers)
	pass
