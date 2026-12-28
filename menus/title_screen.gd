extends Control

func _ready() -> void:
	SoundManager.play('title_music')

func _on_play_button_pressed() -> void:
	SoundManager.play('click')
	SoundManager.fade_out('title_music', 2.0)
	get_tree().change_scene_to_file("res://main.tscn")
