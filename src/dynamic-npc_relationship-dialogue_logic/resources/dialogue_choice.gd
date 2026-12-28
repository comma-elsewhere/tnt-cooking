class_name PlayerChoice
extends Resource

@export var choice_text: String = ""
@export var npc_response: NpcScript = null
@export_group("Relationship Affects")
@export_range(-3,3,0.2) var attraction_change: float = 0
@export_range(-3,3,0.2) var trust_change: float = 0
@export_range(-3,3,0.2) var sympathy_change: float = 0

func get_choice_uid() -> String:
	return choice_text.to_snake_case()
	
func get_flags() -> Array[float]:
	return [attraction_change, trust_change, sympathy_change]

func get_choice_true() -> Dictionary:
	return {choice_text.to_snake_case() : true}

func get_choice_false() -> Dictionary:
	return {choice_text.to_snake_case() : false}
