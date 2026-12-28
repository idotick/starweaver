class_name Enemy

extends RigidBody2D

@export var collision_shape : Shape2D
@export var max_hp : int = 8
@export var damage : int = 2
@export var speed : float = 50

@export var spawnable := true
@export var start_spawn: float = 0
@export var end_spawn: float = 300.0

@export var death_sound : AudioStreamPlayer2D

@onready var world : Node2D = get_tree().current_scene.get_node('World')
@onready var player : CharacterBody2D = world.get_node('Player')

var reference := true
@onready var liberated := false
@onready var health : int = max_hp:
	set(value):
		health = clampi(value, 0, max_hp)
		$ProgressBar.value = health
	get():
		return health

func on_game_time_state_change(running: bool):
	set_deferred('sleeping', !running)
	set_deferred('freeze', !running)
	
	set_collision_state(!running)

func set_collision_state(state: bool):
	$CollisionShape2D.set_deferred('disabled', state)
	$Hurtbox/CollisionShape2D.set_deferred('disabled', state)

func _ready() -> void:
	$Hurtbox/CollisionShape2D.shape = collision_shape
	$CollisionShape2D.shape = collision_shape
	$ProgressBar.max_value = max_hp
	$ProgressBar.value = health
	
	$RemoteTransform2D.remote_path = death_sound.get_path()
	
	$AnimationPlayer.animation_finished.connect(_on_animation_player_animation_finished)
	
	for i in get_children():
		if i is AudioStreamPlayer2D and not reference:
			i.play()

func _physics_process(delta: float) -> void:
	var target = global_position.direction_to(player.global_position)
	$Sprite2D.flip_h = target.x > 0
	linear_velocity = target * speed

func reduce_hp():
	if liberated:
		return
	
	modulate = Color('fffe58')
	$ProgressBar.max_value = 2
	health = 2 * health/max_hp
	$ProgressBar.value = health
	liberated = true

func handle_death():
	death_sound.play()
	queue_free()

func _on_hurtbox_body_entered(body: Node2D) -> void:
	health -= body.damage
	$AnimationPlayer.play("hurt")
	
	body.queue_free()
	
	if health <= 0:
		handle_death()

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == 'hurt':
		$AnimationPlayer.play("default")
