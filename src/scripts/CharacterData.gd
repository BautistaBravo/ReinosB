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
