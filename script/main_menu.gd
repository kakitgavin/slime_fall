extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed('ui_up'):
		get_tree().change_scene_to_file("res://scene/game.tscn")
	if Input.is_action_pressed('ui_down'):
		get_tree().quit()
