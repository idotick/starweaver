extends Node2D

@export var node_sprite : AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		var constellation = child as Line2D
		for i in constellation.points:
			var star = node_sprite.duplicate()
			star.position = i
			child.add_child(star)
			star.show()
