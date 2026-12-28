extends Node2D

@onready var LowIndicator : TextureRect = get_tree().current_scene.get_node('ScreenFX/HPLowIndicator')
@onready var HUD : TextureProgressBar = get_tree().current_scene.get_node('UI/HUD/HP')

func _on_player_hp_changed(hp: int) -> void:
	HUD.value = hp
	
	if HUD.ratio <= 0.25:
		if !(SoundManager.verify_playing('hp_low')):
			SoundManager.play('hp_low')
		LowIndicator.show()
		LowIndicator.get_node('AnimationPlayer').play('default')
