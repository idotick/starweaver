extends Node2D

@onready var HUD : HBoxContainer = get_tree().current_scene.get_node('UI/HUD/Ability')

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for ability in HUD.get_children():
		ability.hide()

func _on_card_selector_spell_granted(spell: String) -> void:
	for ability in HUD.get_children():
		if ability.is_visible_in_tree():
			continue
		
		ability.get_node('Sprite2D').frame = Globals.SPELL_ORGANIZATION[spell]
		ability.show()
		break

func _on_spell_caster_released_spells(spells: Array[String]) -> void:
	var nodes : Array[Control]
	for ability in HUD.get_children():
		if Globals.SPELL_ORGANIZATION.find_key(ability.get_node('Sprite2D').frame) in spells:
			nodes.append(ability)
	
	for node in nodes:
		node.modulate = Color('5c5c5c')

func _on_spell_caster_cooldown_done(spell: String) -> void:
	for ability in HUD.get_children():
		if Globals.SPELL_ORGANIZATION.find_key(ability.get_node('Sprite2D').frame) == spell:
			ability.modulate = Color('ffffff')
