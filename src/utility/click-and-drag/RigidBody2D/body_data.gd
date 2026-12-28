class_name BodyData extends Resource

@export_group("Visual")
@export var texture: Array[Texture2D]
@export var scale: float = 1.0

func get_scale() -> Vector2:
	return Vector2(scale, scale)

func get_texture() -> Texture2D:
	return texture.pick_random()
