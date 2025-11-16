extends Node

signal game_started

var players = {}

func start_game() -> void:
	print("Game is started!")
	
	print(players)
	
	emit_signal("game_started")
