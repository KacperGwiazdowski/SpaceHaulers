extends Control

@onready var playerListContainer = $VBoxContainer/PlayersVBoxContainer
@onready var startGameButton: Button = $VBoxContainer/NavigationHBoxContainer/StartGame
var playerList = {}

func host() -> void:
	print("Joined as host!"+str(multiplayer.get_unique_id()))
	upsert_player(1, "PlayerName")
	
func join() -> void:
	var id = multiplayer.get_unique_id()
	print("Joined as client!"+str(id))
	multiplayer.connected_to_server.connect(on_connected_to_server)
	
func on_connected_to_server() -> void:
	var id = multiplayer.get_unique_id()
	rpc_id(1, "upsert_player", id, "PlayerName")
	
@rpc("any_peer", "call_local")
func upsert_player(id: int, playerName: String) -> void:
	print("Upserting player" + str(id))
	playerList[id] = playerName
	rpc("synchronize_player_list", playerList)

@rpc("authority", "call_local")
func synchronize_player_list(updatedPlayerList: Dictionary) -> void:
	print("updatedPlayerList:")
	print(updatedPlayerList)
	playerList = updatedPlayerList
	# clear player list container
	for child in playerListContainer.get_children():
		child.queue_free()
		
	# force list redraw
	for playerId in playerList:
		var playerLabel = Label.new()
		playerLabel.text = playerList[playerId]
		playerListContainer.add_child(playerLabel)

@rpc("authority", "call_local")
func server_starts_game(finalPlayerList: Dictionary) -> void:
	GameStateManager.players = finalPlayerList
	GameStateManager.start_game()
	print("Game starts for peer: " + str(multiplayer.get_unique_id()))

func _on_name_line_edit_text_changed(new_text: String) -> void:
	var id = multiplayer.get_unique_id()
	# send new name to server
	rpc_id(1, "upsert_player", id, new_text)

func _on_return_pressed() -> void:
	get_parent().show_panel(get_parent().main_menu)

func _on_start_game_pressed() -> void:
	if !multiplayer.is_server(): return
	print("game start pressed")
	rpc("server_starts_game", playerList)
	
