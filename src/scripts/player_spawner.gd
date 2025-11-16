extends MultiplayerSpawner

@export var network_player: PackedScene
	
func spawn_players() -> void:
	for playerId in GameStateManager.players:
		spawn_player(playerId)
		
func spawn_player(id: int) -> void:
	if !multiplayer.is_server(): return
	# server code
	var player: RigidBody2D = network_player.instantiate() as RigidBody2D
	player.name = str(id)
	
	get_node(spawn_path).call_deferred("add_child", player)
