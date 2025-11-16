extends Node

@onready var main_menu = $MainMenuUI
@onready var lobby_menu = $LobbyMenuUi
@onready var client_menu = $ClientMenuUi
@onready var settings_menu = $SettingsMenuUi

var current_panel: Control

func _ready() -> void:
	show_panel(main_menu)
	main_menu.host.connect(to_lobby_host)
	main_menu.join.connect(to_lobby_client)
	GameStateManager.game_started.connect(on_game_started)

func on_game_started() -> void:
	queue_free()

func to_lobby_host() -> void:
	lobby_menu.host()
	show_panel(lobby_menu)
	
func to_lobby_client() -> void:
	lobby_menu.join()
	show_panel(lobby_menu)

		
func show_panel(target: Control):
	for child in [main_menu, lobby_menu, client_menu, settings_menu]:
		child.visible = false
		
	target.visible = true
	current_panel = target
