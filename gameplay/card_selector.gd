extends Control

signal spell_granted(spell: String)
signal last_card

const CARD = preload("res://gameplay/card_region.tscn")
const MAX_SELECTION := 3
const SPELL_ORGANIZATION : Dictionary[String, int] = {
	'Aries': 0,
	'Cancer': 2,
	'Leo': 1,
	'Virgo': 3,
	'Libra': 4,
	'Aquarius': 5,
}

@onready var spell_weaver : Node2D = get_tree().current_scene.get_node('World/SpellWeaver')

@onready var available_spells : Array[String]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for spell in spell_weaver.constellations:
		available_spells.append(spell.name)

func make_selection():
	var to_select : Array[String]
	var n_to_unlock : int
	
	for spell in available_spells:
		if spell in Globals.unlocked_skills:
			continue
		
		to_select.append(spell)
		n_to_unlock += 1
	
	if n_to_unlock == 1:
		last_card.emit()
	
	var selection: Array[String]
	for i in MAX_SELECTION:
		if to_select.size() <= 0:
			break
		var spell = to_select.pick_random()
		selection.append(spell)
		to_select.erase(spell)
	
	set_selection(selection)

func set_selection(choices: Array[String]):
	for choice in choices:
		var card := CARD.instantiate()
		
		card.set_id(SPELL_ORGANIZATION[choice])
		card.card_chosen.connect(grant_spell)
		
		$MarginContainer/HBoxContainer.add_child(card)
	
	show()

func grant_spell(id: int):
	Globals.unlocked_skills.append(SPELL_ORGANIZATION.find_key(id))
	spell_granted.emit(SPELL_ORGANIZATION.find_key(id))
	
	for child in $MarginContainer/HBoxContainer.get_children():
		child.queue_free()
	
	hide()

func _on_game_timer_tutorial_start() -> void:
	set_selection(['Aries'])

func _on_game_timer_ability_select() -> void:
	make_selection()
