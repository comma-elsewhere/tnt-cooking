class_name NpcData
extends Resource

@export var first_letter: String
@export var remaining_name: String
@export_group("Heuristics")
@export_range(-10, 10, 0.1) var attraction: float = 0
@export_range(-10, 10, 0.1) var trust: float = 0
@export_range(-10, 10, 0.1) var sympathy: float = 0

func normalize_affection(script_count: int) -> int:
	var _array : Array[float] = [clampf(attraction, -10, 10), clampf(trust, -10, 10), clampf(sympathy, -10, 10)]
	var _multiplier: float = 0
	for i in _array:
		i += 10
		i /= 20
		_multiplier += i
	return int(script_count * _multiplier)
