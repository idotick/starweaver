extends Node2D

func _ready() -> void:
	SoundManager.play(['game_music1', 'game_music2'].pick_random())
	process_mode = Node.PROCESS_MODE_DISABLED

func _set_state(running: bool) -> void:
	if running:
		process_mode = Node.PROCESS_MODE_INHERIT
	else:
		process_mode = Node.PROCESS_MODE_DISABLED

func _on_game_timer_activate_player() -> void:
	_set_state(true)
