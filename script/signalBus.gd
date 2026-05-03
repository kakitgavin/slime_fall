extends Node

signal gameOver
signal generateChunks(numberOfPatternToGenerate)
signal chunksGenerated(levelHeight)
signal clearChunks(lastClearY, tilesToClear)
signal clearEnemy(lastClearY, tilesToClear)
signal playerBounce

signal updateScore(scoreToAdd)

signal increaseCameraSpeed()
