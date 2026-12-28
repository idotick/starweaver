extends Control

func _ready() -> void:
	SoundManager.play('title_music')

func _on_play_button_pressed() -> void:
	SoundManager.play('click')
	get_tree().change_scene_to_file("res://main.tscn")
