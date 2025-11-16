extends Control

signal host
signal join

func _on_client_pressed() -> void:
	NetworkHandler.start_client()
	emit_signal("join")

func _on_server_pressed() -> void:
	NetworkHandler.start_server()
	emit_signal("host")

func _on_settings_pressed() -> void:
	get_parent().show_panel(get_parent().settings_menu)
