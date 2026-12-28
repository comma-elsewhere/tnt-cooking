class_name NpcScene
extends Resource

# Sort scripts from Most to Least positive
@export var npc_data: NpcData = null
@export var script_array: Array[NpcScript] = []

func get_npc_script() -> NpcScript:
	return script_array.get(npc_data.normalize_affection(script_array.size() -1))
