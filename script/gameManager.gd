extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	SignalBus.gameOver.connect(onGameOver)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().paused:
		if Input.is_action_pressed('ui_up'):
			get_tree().paused = false
			get_tree().reload_current_scene()
		if Input.is_action_pressed('ui_down'):
			get_tree().quit()
	

func onGameOver() -> void:
	get_tree().paused = true
