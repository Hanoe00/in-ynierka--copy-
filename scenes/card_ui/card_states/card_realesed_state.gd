extends CardState

var played : bool

func enter() -> void:
	played = false
	
	if not card_ui.card.is_single_targeted():
		if card_ui.drop_point_detector.has_overlapping_areas():
			played = true
			card_ui.play()
	elif not card_ui.targets.is_empty():
		played = true
		card_ui.play()
	
	if not played:
		transition_requested.emit(self, CardState.State.BASE)

func on_input(_event: InputEvent) -> void:
	if played:
		return
	
	transition_requested.emit(self, CardState.State.BASE)
