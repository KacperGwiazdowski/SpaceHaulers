extends Node2D

var mapScene = preload("res://src/scenes/map.tscn")

func _ready() -> void:
	GameStateManager.game_started.connect(start_game)


func start_game() -> void:
	var map = mapScene.instantiate()
	add_child(map)
