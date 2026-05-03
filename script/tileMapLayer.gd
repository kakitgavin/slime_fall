extends TileMapLayer

@export var enemy_scene: PackedScene

#tile size = 8x8
const TILE_SIZE: int = 8
const PATTERN_HEIGHT: int = 10 #in tiles

var fnl := FastNoiseLite.new()
var levelHeight: int = 10 #in tiles

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.generateChunks.connect(generateLevel)
	SignalBus.clearChunks.connect(clear_old_pattern)
	SignalBus.clearEnemy.connect(clear_offscreen_enemy)
	randomize()
	fnl.seed = randi()
	fnl.frequency = 0.4
	fnl.noise_type = fnl.TYPE_VALUE
	generateLevel(10)

func generateLevel(numberOfPatternToGenerate) -> void:
	var last_pattern: int = -1
	var new_pattern: int = 0
	var pattern_count: int = tile_set.get_patterns_count()
	
	if pattern_count == 0:
		return
	#generate level
	for y in range(levelHeight, levelHeight + numberOfPatternToGenerate * PATTERN_HEIGHT, PATTERN_HEIGHT):
		#avoid generating the same pattern consecutively
		new_pattern = randi_range(0, (pattern_count - 1))
		while (new_pattern == last_pattern and pattern_count > 1): #this line makes the first pattern always new_pattern
			new_pattern = randi_range(0, (pattern_count - 1))
		set_pattern(Vector2i(0, y), tile_set.get_pattern(new_pattern))
		last_pattern = new_pattern

	spawn_enemies(levelHeight, levelHeight + numberOfPatternToGenerate * PATTERN_HEIGHT)

	levelHeight += numberOfPatternToGenerate * PATTERN_HEIGHT
	print('pattern generated! current height: ' + str(levelHeight))
	SignalBus.chunksGenerated.emit(levelHeight)

func spawn_enemies(startY, endY) -> void:
	print('startY: ' + str(startY) + ', endY: ' + str(endY))
	for x in range(0, 12):
		for y in range(startY, endY):
			var tile_data: TileData = get_cell_tile_data(Vector2i(x, y))
			if tile_data != null:
				if (tile_data.get_custom_data("spawn enemy")):
					var pos = map_to_local(Vector2i(x, y))
					var enemy = enemy_scene.instantiate()
					add_child(enemy)
					enemy.position = pos

func clear_old_pattern(lastClearY, tilesToClear) -> void:
	for x in range(0, 12):
		for y in range(lastClearY, lastClearY + tilesToClear):
			erase_cell(Vector2i(x, y))
	print('clearing chunks!')

func clear_offscreen_enemy(lastClearY, tilesToClear) -> void:
	print('clearing offscreen enemies!')
	var enemies = get_tree().get_nodes_in_group("enemy")
	for enemy in enemies:
		if (enemy.position.y / TILE_SIZE) < (lastClearY + tilesToClear):
			enemy.queue_free()
	print('number of enemies: ' + str(enemies.size()))
