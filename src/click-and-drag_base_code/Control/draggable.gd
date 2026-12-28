class_name Draggable extends Control

var drag_item: Control = null

func _ready() -> void:
	drag_item.mouse_filter = Control.MOUSE_FILTER_IGNORE
	drag_item.modulate = Color(0.75, 0.75, 0.75, 0.75)
	drag_item.size = drag_item.get_rect().size * 1.25
	
func set_drag_item(new_item: Control) -> void:
	drag_item = new_item
	
func _process(_delta: float) -> void:
	drag_item.global_position = get_global_mouse_position() - (drag_item.get_rect().size / 2)

func _exit_tree() -> void:
	drag_item.mouse_filter = Control.MOUSE_FILTER_PASS
	drag_item.modulate = Color(1.0, 1.0, 1.0, 1.0)
	drag_item.size = drag_item.get_rect().size / 1.25
