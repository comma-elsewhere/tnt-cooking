class_name DragBody extends RigidBody2D

const DRAG_WEIGHT := 500.0
const CLICK = preload("uid://dtyj2v15sdmx0")

@export var _front_visible: bool = true

@onready var audio := AudioStreamPlayer2D.new()

var allow_lerp: bool = false
var body_data: BodyData = null

func _ready() -> void:
	add_to_group("VisibleSquad")
	_set_mask_layer_collision()
	add_child(audio)
	audio.stream = CLICK
	input_pickable = true
	input_event.connect(_mouse_event)
	
func _mouse_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("click"):
		audio.stop()
		audio.play(0.01)
		allow_lerp = true
		
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_released("click"):
		if allow_lerp:
			audio.stop()
			audio.play(0.01)
		allow_lerp = false
	if !allow_lerp:
		return
	_normalize_velocity(0.7)
	apply_central_force((get_global_mouse_position() - global_position) * DRAG_WEIGHT)
	
func _normalize_velocity(angular: float) -> void:
	linear_velocity = Vector2.ZERO
	angular_velocity *= angular
	
func set_body_data(new_data: BodyData) -> void:
	body_data = new_data

func load_sprite_collider() -> void:
	var sprite := Sprite2D.new()
	sprite.set_texture(body_data.get_texture())
	add_child(sprite)
	sprite.apply_scale(body_data.get_scale())
	
	var bitmap := BitMap.new()
	bitmap.create_from_image_alpha(sprite.texture.get_image())
	var polygons := bitmap.opaque_to_polygons(Rect2(Vector2.ZERO, sprite.texture.get_size()), 10)
	
	for polygon in polygons:
		var collider := CollisionPolygon2D.new()
		collider.polygon = polygon
		add_child(collider)
		collider.apply_scale(body_data.get_scale())
		collider.position -= Vector2(bitmap.get_size()) /2 *body_data.get_scale()
		
		#var light_occluder := LightOccluder2D.new()
		#var occluder_polygon := OccluderPolygon2D.new()
		#add_child(light_occluder)
		#occluder_polygon.polygon = polygon
		#light_occluder.occluder = occluder_polygon

func set_bg(bg_is_front: bool = true) -> void:
	_front_visible = bg_is_front

func toggle_visible(front_bg: bool) -> void:
	if _front_visible == front_bg:
		show()
	else:
		hide()
		
func _set_mask_layer_collision() -> void:
	set_collision_layer_value(1, false)
	if _front_visible:
		set_collision_layer_value(2, true)
		set_collision_mask_value(2, true)
	else:
		set_collision_layer_value(3, true)
		set_collision_mask_value(3, true)
		
