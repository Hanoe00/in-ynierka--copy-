extends Control


func _on_button_pressed() -> void:
	Events.blacksmith_exited.emit()
