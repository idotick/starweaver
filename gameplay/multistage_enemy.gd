class_name MultistageEnemy

extends Enemy

@export var transformed_state : Enemy

func handle_death():
	set_deferred('sleeping', true)
	set_deferred('freeze', true)
	
	var transformation := transformed_state.duplicate()
	transformation.global_position = global_position
	
	transformation.reference = false
	transformation.set_collision_state(false)
	transformation.add_to_group('Enemy')
	transformation.sleeping = false
	transformation.freeze = false
	transformation.z_index = 5
	
	world.call_deferred('add_child', transformation)
	transformation.show()
	
	death_sound.play()
	queue_free()
