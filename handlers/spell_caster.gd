extends Node2D

signal liberate
signal cooldown_done(spell: String)
signal released_spells(spells: Array[String])
signal spell_cast(spell: String)
signal spell_complete

@export var cancer_casting : Curve

@onready var world : Node2D = get_tree().current_scene.get_node('World')
@onready var player : CharacterBody2D = world.get_node('Player')

@onready var _on_cooldown : Array[bool]
@onready var body_in_aoe : Array[RigidBody2D]

func _ready() -> void:
	for child in get_children():
		if child is Node2D:
			child.hide()
	
	for spell in Globals.SPELL_ORGANIZATION:
		print(spell)
		_on_cooldown.append(false)

func _physics_process(delta: float) -> void:
	#print(_on_cooldown)
	pass

func _on_spell_weaver_casted_spell(spells: Array[Line2D]) -> void:
	var true_casts : Array[String]
	for spell in spells:
		spell_cast.emit(spell.name)
		await get_tree().create_timer(0.1).timeout
		
		var was_casted = await get(spell.name.to_lower()).call()
		if was_casted:
			_on_cooldown[Globals.SPELL_ORGANIZATION[spell.name]] = true
			true_casts.append(spell.name)
	
	released_spells.emit(true_casts)

func aries():
	if _on_cooldown[Globals.SPELL_ORGANIZATION.Aries]:
		return false
	
	var rams : Array[TrackingProjectile]
	for i in range(0, 360, 90):
		var spell = $Aries.duplicate()
			
		spell.original = false
		spell.freeze = false
		spell.get_node('CollisionShape2D').disabled = false
		
		spell.global_position = player.global_position
		spell.travel_direction = global_position.direction_to(get_global_mouse_position()).rotated(i * PI/180)
		
		rams.append(spell)
	
	SoundManager.play('aries')
	for ram in rams:
		world.add_child(ram)
		ram.show()
	
	await get_tree().create_timer(0.1).timeout
	$AriesCooldown.start()
	spell_complete.emit()
	
	return true

func cancer():
	if _on_cooldown[Globals.SPELL_ORGANIZATION.Cancer]:
		return false
	
	SoundManager.play('cancer')
	for i in range(0, 1080, 20):
		var r_spell = $Cancer.duplicate()
		var l_spell = $Cancer.duplicate()
		
		r_spell.original = false
		r_spell.freeze = false
		r_spell.get_node('CollisionShape2D').disabled = false
		
		r_spell.global_position = player.global_position
		r_spell.speed *= cancer_casting.sample(i/360.0)
		
		l_spell.original = false
		l_spell.freeze = false
		l_spell.get_node('CollisionShape2D').disabled = false
		
		l_spell.global_position = player.global_position
		l_spell.speed *= cancer_casting.sample(i/360.0)
		
		r_spell.travel_direction = Vector2(1, 0).rotated(i * PI/180)
		l_spell.travel_direction = -r_spell.travel_direction
		
		world.add_child(r_spell)
		world.add_child(l_spell)
		r_spell.show()
		l_spell.show()
		await get_tree().create_timer(0.1).timeout
	
	$CancerCooldown.start()
	spell_complete.emit()
	
	return true

func libra():
	if _on_cooldown[Globals.SPELL_ORGANIZATION.Libra]:
		return false
	
	for body in body_in_aoe:
		body.reduce_hp()
	
	SoundManager.play('libra')
	$Libra.show()
	spell_complete.emit()
	await get_tree().create_timer(5).timeout
	
	$LibraCooldown.start()
	$Libra.hide()
	
	return true

func _on_libra_body_entered(body: Node2D) -> void:
	if !body.has_method('reduce_hp'):
		return
	
	if $Libra.is_visible_in_tree():
		body.reduce_hp()
	else:
		body_in_aoe.append(body)

func _on_libra_body_exited(body: Node2D) -> void:
	body_in_aoe.erase(body)

func _on_aries_cooldown_timeout() -> void:
	_on_cooldown[Globals.SPELL_ORGANIZATION.Aries] = false
	await get_tree().create_timer(0.1).timeout
	cooldown_done.emit('Aries')

func _on_libra_cooldown_timeout() -> void:
	_on_cooldown[Globals.SPELL_ORGANIZATION.Libra] = false
	await get_tree().create_timer(0.1).timeout
	cooldown_done.emit('Libra')

func _on_cancer_cooldown_timeout() -> void:
	_on_cooldown[Globals.SPELL_ORGANIZATION.Cancer] = false
	await get_tree().create_timer(0.1).timeout
	cooldown_done.emit('Cancer')
