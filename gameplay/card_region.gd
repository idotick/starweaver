extends Panel

signal card_chosen(id: int)

@export var sprite_id : int = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func set_id(id: int):
	sprite_id = id
	$CardPositioner/Sprite2D.frame = id

func _on_button_mouse_entered() -> void:
	$AnimationPlayer.play("hover")

func _on_button_mouse_exited() -> void:
	$HoverDelay.start()

func _on_hover_delay_timeout() -> void:
	$AnimationPlayer.play_backwards("hover")

func _on_button_pressed() -> void:
	card_chosen.emit(sprite_id)
