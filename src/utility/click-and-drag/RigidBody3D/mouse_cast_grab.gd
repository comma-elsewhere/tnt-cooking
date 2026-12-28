class_name MouseCast extends Camera3D

var object: PhysicsBody3D = null

func _input(event):
	if event.is_action_released("click"):
		object = null
	
	if event.is_action_pressed("click"):
		var mouse_pos = _get_mouse_pos()
		var space_state := get_world_3d().get_direct_space_state()
		var params := PhysicsRayQueryParameters3D.new()
		params.from = mouse_pos[0]
		params.to = mouse_pos[1]
		
		var result := space_state.intersect_ray(params)
		if result:
			object = result.collider
		else: 
			object = null
			
			
func _physics_process(_delta: float) -> void:
	if object == null:
		return
	_lerp_object(_get_mouse_pos()[1])
		
func _lerp_object(new_position: Vector3) -> void:
	object.linear_velocity = Vector3.ZERO
	object.angular_velocity *= 0.7
	object.apply_central_force((new_position - object.global_position) * 500)

func _get_mouse_pos() -> Array:
	var mouse_pos := get_viewport().get_mouse_position()
	var ray_origin := project_ray_origin(mouse_pos)
	var ray_dir := project_ray_normal(mouse_pos)
	var ray_length := 2000
	return [ray_origin, ray_origin + ray_dir * ray_length]
