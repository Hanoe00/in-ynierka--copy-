class_name  CardStateMachine
extends Node

@export var initial_state: CardState

var current_state: CardState
var states:= {}

func init(card:CardUI) ->void:
	# iterating through all children of state machine checking if they are states and then we add to the dictonary of the states 
	for child in get_children():
		if child is CardState:
			states[child.state] = child
			child.transition_requested.connect(_on_transition_requested)
			child.card_ui = card
	
	if initial_state:
		initial_state.enter()
		current_state = initial_state

func on_input(event: InputEvent) ->void:
	if current_state:
		current_state.on_input(event)

func on_gui_input(event:InputEvent) ->void:
	if current_state:
		current_state.on_gui_input(event)

func on_muse_entered() -> void:
	if current_state:
		current_state.on_mouse_entered()

func on_muse_exited() -> void:
	if current_state:
		current_state.on_mouse_exited()

func _on_transition_requested(from: CardState, to:CardState.State) ->void:
	if from != current_state:
		return
	
	var new_state : CardState = states[to]
	if not new_state:
		return
	if from.has_method("exit"):
		from.exit()
	
	new_state.enter()
	current_state = new_state
