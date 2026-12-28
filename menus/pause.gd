extends Control

signal resume

func _on_resume_pressed() -> void:
	resume.emit()
	hide()

func _on_main_menu_pressed() -> void:
	SoundManager.stop_all()
	get_tree().change_scene_to_file("res://menus/title_screen.tscn")

func _on_guide_pressed() -> void:
	$Guide.popup()
