extends Control


func _on_return_pressed() -> void:
	get_parent().show_panel(get_parent().main_menu)
