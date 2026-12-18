extends RefCounted
class_name Generator

var amount = 0
var production : float
var generator_data : GeneratorData

func _init(data : Resource) -> void:
	generator_data = data
	calculate_prduction()
	print(production)

func calculate_prduction():
	production = amount * generator_data.base_production
