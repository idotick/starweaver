extends Control

signal recycle

func _on_continue_pressed() -> void:
	recycle.emit()
	hide()

func _on_main_menu_pressed() -> void:
	SoundManager.stop_all()
	get_tree().change_scene_to_file("res://menus/title_screen.tscn")
