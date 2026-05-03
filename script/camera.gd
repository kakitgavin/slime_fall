extends Camera2D

const TILE_SIZE: int = 8

var camera_speed: float = 30.0
var gameTime: float = 0.0
var levelHeight: int = 0
var numberOfPatternToGenerate: int = 10
var lastClearY: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.chunksGenerated.connect(updateLevelHeight)
	SignalBus.increaseCameraSpeed.connect(increase_camera_speed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction: Vector2 = Vector2(0, 1)
	position += direction * camera_speed * delta
	gameTime += delta
	#480 equals to 2 camera height
	if (levelHeight * TILE_SIZE - position.y) < 480:
		SignalBus.generateChunks.emit(numberOfPatternToGenerate)
	#print('levelHeight: ' + str(levelHeight * TILE_SIZE) + ', ' + 'position.y: ' + str(position.y))
	
	if position.y - lastClearY > 480:
		var tilesToClear: int = 30
		SignalBus.clearChunks.emit(lastClearY / TILE_SIZE, tilesToClear)
		SignalBus.clearEnemy.emit(lastClearY / TILE_SIZE, tilesToClear)
		lastClearY += 240
		#print('lastClearY: ' + str(lastClearY))

func _on_area_2d_body_exited(_body: Node2D) -> void:
	if _body.is_in_group('player'):
		SignalBus.gameOver.emit()

func updateLevelHeight(newLevelHeight):
	levelHeight = newLevelHeight

func increase_camera_speed():
	camera_speed += 5
