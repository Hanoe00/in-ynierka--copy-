class_name Hand
extends HBoxContainer

@export var char_stats:CharacterStats
@export var player: Player

@onready var card_ui := preload("res://scenes/card_ui/card_ui.tscn")

func add_card(card:Card) ->void:
	var new_card_ui := card_ui.instantiate()
	add_child(new_card_ui)
	new_card_ui.reparent_requested.connect(_on_card_ui_reparent_requested)
	new_card_ui.card = card
	new_card_ui.parent = self
	new_card_ui.char_stats = char_stats
	new_card_ui.player_modifiers = player.modifier_handler

func discard_card(card_ui:CardUI) ->void:
	card_ui.queue_free()

func disabled_hand() ->void:
	for card :CardUI in get_children():
		card.disabled = true

func _on_card_ui_reparent_requested (child:CardUI) ->void:
	child.disabled = true
	child.reparent(self)
	var new_index := clampi(child.original_index ,0,get_child_count())
	move_child.call_deferred(child,new_index)
