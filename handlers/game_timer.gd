extends Node2D

signal tutorial_start
signal ability_select
signal timer_running(state: bool)

@export var time_running := false:
	set(value):
		time_running = value
		timer_running.emit(time_running)
	get():
		return time_running

@onready var allow_unlocks := true
@onready var UI : Label = get_tree().current_scene.get_node('UI/Time')
@onready var time_start : float = Time.get_unix_time_from_system()
@onready var runtime : float

func _ready() -> void:
	if Globals.tutorial_completed:
		time_running = true
		return
	
	UI.text = '00:00'
	tutorial_start.emit()

func _physics_process(delta: float) -> void:
	if not time_running:
		return
	
	runtime += delta
	UI.text = '%02d:%02d' % [get_minutes(), get_seconds()]

func get_runtime() -> float:
	return runtime

func get_minutes() -> int:
	return int(runtime / 60)
	
func get_seconds() -> int:
	return int(fmod(runtime, 60.0))

func _on_card_selector_spell_granted() -> void:
	Globals.tutorial_completed = true
	time_running = true
	
	$AbilityTimer.start()
	
	if not Globals.tutorial_completed:
		time_start = Time.get_unix_time_from_system()

func _on_ability_timer_timeout() -> void:
	if allow_unlocks:
		time_running = false
		ability_select.emit()


func _on_card_selector_last_card() -> void:
	allow_unlocks = false
