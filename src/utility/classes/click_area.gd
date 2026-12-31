class_name ClickArea
extends Area3D

@export var particles: CPUParticles3D
@export var shaker: ShakerComponent3D

func _ready() -> void:
	input_event.connect(_mouse_event)
	
func _mouse_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event.is_action_pressed("click"):
		particles.emitting = true
		if shaker.is_playing == false:
			shaker.play_shake()
