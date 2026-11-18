extends Control


func _on_button_pressed() -> void:
	Events.resting_grounds_exited.emit()
