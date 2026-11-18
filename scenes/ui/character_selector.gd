extends Control

const RUN_SCENE := preload("res://scenes/Run/run.tscn")
const WARRIOR_STATS:= preload("res://characters/warrior/warrior.tres")
const CHARACTER_STATS := preload("res://characters/character1/character1.tres")
const CHARACTER2_STATS := preload("res://characters/character2/character2.tres")

@export var run_startup :RunStartup

@onready var title: Label = %Title
@onready var description_label: RichTextLabel = %DescriptionLabel
@onready var character_portrait: TextureRect = %CharacterPortrait

var current_character: CharacterStats : set = set_current_character

func _ready() -> void:
	set_current_character(WARRIOR_STATS)

func set_current_character(new_character:CharacterStats) ->void:
	current_character = new_character
	title.text = current_character.character_name
	description_label.text = current_character.description
	character_portrait.texture = current_character.portrait

func _on_start_button_pressed() -> void:
	run_startup.type = RunStartup.Type.NEW_RUN
	run_startup.picked_character = current_character
	get_tree().change_scene_to_packed(RUN_SCENE)

func _on_warrior_button_pressed() -> void:
	current_character = WARRIOR_STATS

func _on_character_button_pressed() -> void:
	current_character = CHARACTER_STATS

func _on_character_button_2_pressed() -> void:
	current_character = CHARACTER2_STATS
