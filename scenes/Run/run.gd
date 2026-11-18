class_name Run
extends Node

const BATTLE_SCENE := preload("res://scenes/battle/battle.tscn")
const MAP_SCENE := preload("res://scenes/map/map_test.tscn")
const BATTLE_REWARD_SCENE := preload("res://scenes/battle_reward/battle_reward.tscn")
const RESTING_GROUNDS_SCENE := preload("res://scenes/resting_grounds/resting_grounds.tscn")
const SHOP_SCENE := preload("res://scenes/shop/shop.tscn")
const BLACKSMITH_SCENE := preload("res://scenes/blacksmith/blacksmith.tscn")
const TRESURE_SCENE := preload("res://scenes/tresure_room/tresure_room.tscn")

@export var run_startup : RunStartup

@onready var current_view: Node = $CurrentView
@onready var tresure: Button = %Tresure
@onready var shop: Button = %Shop
@onready var blacksmith: Button = %blacksmith
@onready var resting_grounds: Button = %restingGrounds
@onready var battle_reward: Button = %battleReward
@onready var battle: Button = %battle
@onready var map_button: Button = %MapButton

var character : CharacterStats

func _ready() -> void:
	if not run_startup:
		return
	match run_startup.type:
		RunStartup.Type.NEW_RUN:
			character = run_startup.picked_character.create_instance()
			_start_run()
		RunStartup.Type.CONTINUED_RUN:
			#loading run 
			pass

func _start_run() ->void:
	_setup_event_conections()
	#generate map

func _change_view(scene:PackedScene) ->void:
	if current_view.get_child_count() >0:
		current_view.get_child(0).queue_free()
	get_tree().paused = false
	var new_view := scene.instantiate()
	current_view.add_child(new_view)

func _setup_event_conections() ->void:
	Events.battle_won.connect(_change_view.bind(BATTLE_REWARD_SCENE))
	Events.battle_reward_exited.connect(_change_view.bind(MAP_SCENE))
	Events.resting_grounds_exited.connect(_change_view.bind(MAP_SCENE))
	Events.map_exited.connect(_on_map_exited)
	Events.shop_exited.connect(_change_view.bind(MAP_SCENE))
	Events.tresure_room_exited.connect(_change_view.bind(MAP_SCENE))
	Events.blacksmith_exited.connect(_change_view.bind(MAP_SCENE))
	
	battle.pressed.connect(_change_view.bind(BATTLE_SCENE))
	battle_reward.pressed.connect(_change_view.bind(BATTLE_REWARD_SCENE))
	map_button.pressed.connect(_change_view.bind(MAP_SCENE))
	resting_grounds.pressed.connect(_change_view.bind(RESTING_GROUNDS_SCENE))
	map_button.pressed.connect(_change_view.bind(MAP_SCENE))
	blacksmith.pressed.connect(_change_view.bind(BLACKSMITH_SCENE))
	shop.pressed.connect(_change_view.bind(SHOP_SCENE))
	tresure.pressed.connect(_change_view.bind(TRESURE_SCENE))

func _on_map_exited() ->void:
	pass
