extends Control

func _on_retry_pressed() -> void:
	SoundManager.stop_all()
	get_tree().reload_current_scene()

func _on_main_menu_pressed() -> void:
	SoundManager.stop_all()
	get_tree().change_scene_to_file("res://menus/title_screen.tscn")
