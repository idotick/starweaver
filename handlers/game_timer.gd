extends Node2D

signal tutorial_start
signal timer_running(state: bool)

@export var time_running := false:
	set(value):
		time_running = value
		timer_running.emit(time_running)
	get():
		return time_running

@onready var time_start : float = Time.get_unix_time_from_system()
@onready var UI : Label = get_tree().current_scene.get_node('UI/Time')

func _ready() -> void:
	if Globals.tutorial_completed:
		time_running = true
		return
	
	UI.text = '00:00'
	tutorial_start.emit()

func _physics_process(delta: float) -> void:
	if not time_running:
		return
	
	UI.text = '%02d:%02d' % [get_minutes(), get_seconds()]

func get_minutes() -> int:
	var curr_time : float = Time.get_unix_time_from_system()
	return int((curr_time - time_start) / 60)
	
func get_seconds() -> int:
	var curr_time : float = Time.get_unix_time_from_system()
	return int(fmod((curr_time - time_start), 60.0))


func _on_card_selector_spell_granted() -> void:
	time_running = true
	time_start = Time.get_unix_time_from_system()
