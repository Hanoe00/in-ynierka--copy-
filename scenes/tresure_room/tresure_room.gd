extends Control


func _on_button_pressed() -> void:
	Events.tresure_room_exited.emit()
