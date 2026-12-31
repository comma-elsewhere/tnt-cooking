@abstract
class_name ClickArea
extends Area3D

func _ready() -> void:
	input_event.connect(_mouse_event)
	
func _mouse_event(_camera: Node, _event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	return
