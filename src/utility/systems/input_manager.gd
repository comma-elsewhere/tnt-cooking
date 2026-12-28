extends Node

# Connect to buttons in pause menu
@export var _resume_button: Button
@export var _quit_button: Button

@onready var pause_root: Control = %PauseRoot

func _ready() -> void:
	# Connect resume and quit buttons
	_resume_button.button_up.connect(_toggle_pause.bind(false))
	_quit_button.button_up.connect( func(): get_tree().quit() )
	pause_root.hide()
	
func _input(event: InputEvent) -> void:
	# Pause game on escape pressed 
	if event.is_action_pressed("escape"): # add "escape" to game key inputs
		if pause_root.visible or get_tree().paused:
			_toggle_pause(false)
		else:
			_toggle_pause(true)
	
func _toggle_pause(pause: bool) -> void:
	get_tree().paused = pause
	pause_root.visible = pause
