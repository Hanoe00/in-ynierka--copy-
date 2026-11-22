class_name WinScreen
extends Control

const MAIN_MENU_PATH ="res://scenes/ui/main_menu.tscn"
const MESSAGE := "THE  %s\n HAS  WON!"

@export var character :CharacterStats :set = set_character

@onready var title: Label = %Title
@onready var character_portrait: TextureRect = %CharacterPortrait

func set_character(new_character: CharacterStats) ->void:
	character = new_character
	title.text = MESSAGE % character.character_name
	character_portrait.texture = character.portrait

func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_PATH)
