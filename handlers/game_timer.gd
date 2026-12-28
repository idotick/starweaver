extends Node2D

signal tutorial_start
signal ability_select
signal activate_player
signal timer_running(state: bool)

@export var time_running := false:
	set(value):
		time_running = value
		timer_running.emit(time_running)
	get():
		return time_running

@onready var allow_unlocks := true
@onready var time : Label = get_tree().current_scene.get_node('UI/HUD/Time')
@onready var tutorial : Control = get_tree().current_scene.get_node('UI/Tutorial')
@onready var guide : Node2D = tutorial.get_node('Positioner/Guide')
@onready var runtime : float

@onready var listening_for_spell := false
@onready var spell : String

func _ready() -> void:
	if Globals.tutorial_completed:
		time_running = true
		return
	
	time.text = '00:00'
	tutorial_start.emit()

func _physics_process(delta: float) -> void:
	if not time_running:
		return
	
	runtime += delta
	time.text = '%02d:%02d' % [get_minutes(), get_seconds()]

func get_runtime() -> float:
	return runtime

func get_minutes() -> int:
	return int(runtime / 60)
	
func get_seconds() -> int:
	return int(fmod(runtime, 60.0))

func _on_card_selector_spell_granted(new_spell: String) -> void:
	listening_for_spell = true
	spell = new_spell
	
	var spell_guide_node = guide.get_node(new_spell)
	spell_guide_node.show()
	tutorial.show()
	
	activate_player.emit()

func _on_ability_timer_timeout() -> void:
	if allow_unlocks:
		time_running = false
		ability_select.emit()

func _on_card_selector_last_card() -> void:
	allow_unlocks = false

func _on_spell_caster_spell_cast(casted_spell: String) -> void:
	if not listening_for_spell or spell != casted_spell:
		return
	
	var spell_guide_node = guide.get_node(casted_spell)
	spell_guide_node.hide()
	tutorial.hide()
	
	listening_for_spell = false
	time_running = true
	$AbilityTimer.start()
	
	if not Globals.tutorial_completed:
		Globals.tutorial_completed = true
