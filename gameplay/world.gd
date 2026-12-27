extends Node2D

func _ready() -> void:
	SoundManager.play('game_music')

func _on_game_timer_running(running: bool) -> void:
	if running:
		process_mode = Node.PROCESS_MODE_INHERIT
	else:
		process_mode = Node.PROCESS_MODE_DISABLED
