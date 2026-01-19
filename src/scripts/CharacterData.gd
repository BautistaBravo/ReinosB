extends Resource
class_name CharacterData

@export var character_name: String = "Unnamed"
@export var max_hp: int = 100
@export var current_hp: int = 100
@export var agility: int = 10
@export var attack: int = 10
@export var defense: int = 5
@export var is_enemy: bool = false

# Simple constructor-like init if needed, but Resources are usually just new()
func _init(p_name = "Unnamed", p_hp = 100, p_agi = 10, p_atk = 10, p_def = 5, p_is_enemy = false):
	character_name = p_name
	max_hp = p_hp
	current_hp = p_hp
	agility = p_agi
	attack = p_atk
	defense = p_def
	is_enemy = p_is_enemy

func to_dictionary() -> Dictionary:
	return {
		"character_name": character_name,
		"max_hp": max_hp,
		"current_hp": current_hp,
		"agility": agility,
		"attack": attack,
		"defense": defense,
		"is_enemy": is_enemy
	}

static func from_dictionary(data: Dictionary) -> CharacterData:
	var char_data = CharacterData.new(
		data.get("character_name", "Unnamed"),
		data.get("max_hp", 100),
		data.get("agility", 10),
		data.get("attack", 10),
		data.get("defense", 5),
		data.get("is_enemy", false)
	)
	char_data.current_hp = data.get("current_hp", char_data.max_hp)
	return char_data
