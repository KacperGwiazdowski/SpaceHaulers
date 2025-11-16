extends Node2D

@onready var spawner = $PlayerSpawner
var asteroid


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawner.spawn_players()

func _enter_tree() -> void:
	pass
