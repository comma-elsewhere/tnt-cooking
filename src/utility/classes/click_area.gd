class_name ClickArea
extends Area3D

const BOOP_NOISE := preload("uid://bfrmo83urf6g8")

@export var particles: CPUParticles3D
@export var shaker: ShakerComponent3D

@onready var _audio_boop := AudioStreamPlayer3D.new()

func _ready() -> void:
	input_event.connect(_mouse_event)
	_audio_boop.stream = BOOP_NOISE
	add_child(_audio_boop)
	
func _mouse_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event.is_action_pressed("click"):
		_audio_boop.play()
		particles.emitting = true
		if shaker.is_playing == false:
			shaker.play_shake()
