extends Node

const SPELL_ORGANIZATION : Dictionary[String, int] = {
	'Aries': 0,
	'Cancer': 2,
	'Leo': 1,
	'Virgo': 3,
	'Libra': 4,
	'Aquarius': 5,
}

@export var tutorial_completed := false
@export var unlocked_skills : Array[String] = []
