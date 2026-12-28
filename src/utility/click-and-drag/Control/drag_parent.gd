class_name DragParent extends Control

var drag_child: Control
var draggable : Draggable = null

func _ready() -> void:
	gui_input.connect(_on_gui_input)
	
func set_drag_child(new_child: Control) -> void:
	add_child(new_child)
	drag_child = new_child
	drag_child.mouse_filter = Control.MOUSE_FILTER_PASS
	
func _on_gui_input(event) -> void:
	if event is InputEventMouseButton:
		if draggable == null:
			draggable = Draggable.new()
			draggable.set_drag_item(drag_child)
			add_child(draggable)
		else:
			remove_child(draggable)
			draggable.queue_free()
