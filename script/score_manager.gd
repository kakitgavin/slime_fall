extends Node2D

@onready var score_label: Label = $"../gamePlay/Camera2D/score"

var score: int = 0
var base_score: int = 0
var game_start_time: float = 0.0
var last_milestone: float = 0.0 #track the last 10-seconds interval

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.updateScore.connect(update_score)
	game_start_time = Time.get_ticks_msec()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	base_score = (Time.get_ticks_msec() - game_start_time) / 1000
	score_label.text = str(base_score + score)
	
	var current_milestone = base_score / 10
	
	if current_milestone > last_milestone:
		SignalBus.increaseCameraSpeed.emit()
		last_milestone = current_milestone

func update_score(scoreToAdd) -> void:
	score += scoreToAdd
