class_name ClickAreaAnimated
extends ClickArea

@export var anim_string: StringName = ""
@export var animation_player: AnimationPlayer
@export var reversible: bool = false

var _backwards: bool = true

func _mouse_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event.is_action_pressed("click"):
		if animation_player.is_playing():
			return
		if reversible:
			_backwards = !_backwards
			if _backwards:
				animation_player.play_backwards(anim_string)
				return
		animation_player.play(anim_string)
