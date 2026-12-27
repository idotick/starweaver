extends Node2D

@onready var LowIndicator : TextureRect = get_tree().current_scene.get_node('ScreenFX/HPLowIndicator')
@onready var UI : TextureProgressBar = get_tree().current_scene.get_node('UI/HP')

func _on_player_hp_changed(hp: int) -> void:
	UI.value = hp
	
	if UI.ratio <= 0.25:
		if !(SoundManager.verify_playing('hp_low')):
			SoundManager.play('hp_low')
		LowIndicator.show()
		LowIndicator.get_node('AnimationPlayer').play('default')
