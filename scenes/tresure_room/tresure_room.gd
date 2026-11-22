class_name TresureRoom
extends Control

@export var tresure_relic_pool :Array[Relic]
@export var relic_handler : RelicHandler
@export var char_stats: CharacterStats

@onready var animation_player: AnimationPlayer = %AnimationPlayer

var found_relic : Relic

func generate_relic()->void:
	var available_relics := tresure_relic_pool.filter(
		func(relic:Relic):
			var can_appear := relic.can_apper_as_reward(char_stats)
			var already_had_it := relic_handler.has_relic(relic.id)
			return can_appear and not already_had_it
	)
	found_relic = Rng.array_pick_random(available_relics)

#called at the end of "open" animation
func _on_tresure_opened()->void:
	Events.tresure_room_exited.emit(found_relic)


func _on_tresure_chest_gui_input(event: InputEvent) -> void:
	if animation_player.current_animation =="open" :
		return
	if event.is_action_pressed("left_mouse"):
		animation_player.play("open")
