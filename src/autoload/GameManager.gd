extends Node

var player_party: Array = [] # Array[CharacterData]
var current_enemy_party: Array = [] # Array[CharacterData]
var current_map_path: String = "res://src/data/maps/map_01.json"

const MAIN_MENU_SCENE = "res://src/scenes/main_menu/MainMenu.tscn"
const OVERWORLD_SCENE = "res://src/scenes/overworld/Overworld.tscn"
const COMBAT_SCENE = "res://src/scenes/combat/Combat.tscn"

func _ready():
	pass

func start_new_game():
	player_party.clear()
	# Create default party
	var hero = CharacterData.new("Hero", 120, 15, 20, 10, false)
	var ally = CharacterData.new("Mage", 90, 12, 25, 5, false)
	player_party.append(hero)
	player_party.append(ally)

	TimeManager.set_time_scale(1.0)
	get_tree().change_scene_to_file(OVERWORLD_SCENE)

func start_combat(enemy_party: Array):
	current_enemy_party = enemy_party
	TimeManager.set_time_scale(0.5)
	get_tree().change_scene_to_file(COMBAT_SCENE)

func return_to_overworld():
	current_enemy_party.clear()
	TimeManager.set_time_scale(1.0)
	get_tree().change_scene_to_file(OVERWORLD_SCENE)

func load_game():
	# Mock load implementation
	print("Loading game...")
	start_new_game()
