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

@onready var time : Label = get_tree().current_scene.get_node('UI/HUD/Time')
@onready var tutorial : Control = get_tree().current_scene.get_node('UI/Tutorial')
@onready var guide : Node2D = tutorial.get_node('Positioner/Guide')

@onready var pause : Control = get_tree().current_scene.get_node('UI/Pause')
@onready var death : Control = get_tree().current_scene.get_node('UI/Defeat')
@onready var win : Control = get_tree().current_scene.get_node('UI/Victory')
@onready var kudos : Control = get_tree().current_scene.get_node('UI/Kudos')

@onready var allow_unlocks := true
@onready var runtime : float
@onready var elapsed : float

@onready var on_endless := false
@onready var listening_for_spell := true
@onready var spell : String

func _ready() -> void:
	elapsed = runtime
	time.text = '00:00'
	tutorial_start.emit()

func _physics_process(delta: float) -> void:
	if runtime >= 600 and elapsed == runtime:
		time_running = false
		win.show()
	
	if Input.is_action_just_pressed('pause') and not listening_for_spell:
		time_running = !time_running
		pause.visible = !time_running
	
	if not time_running:
		return
		
	elapsed += delta
	runtime += delta
	time.text = '%02d:%02d' % [get_minutes(), get_seconds()]

func get_runtime() -> float:
	return runtime

func get_minutes() -> int:
	return int(elapsed / 60)
	
func get_seconds() -> int:
	return int(fmod(elapsed, 60.0))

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

func _on_pause_resume() -> void:
	time_running = true

func _on_player_killed() -> void:
	time_running = false
	
	if on_endless:
		SoundManager.fade_out('hp_low', 1.0)
		kudos.show()
	else:
		SoundManager.stop_all()
		Globals.unlocked_skills.clear()
		death.show()

func _on_victory_recycle() -> void:
	runtime = 0
	time_running = true
	on_endless = true
