#meta-name :Status
#meta-description : Create Status which can be applied to targets.
class_name  MuscleStatus
extends Status

const MODIFIER := 0.25

func initialize_status(target:Node) ->void:
	status_changed.connect(_on_status_changed)
	_on_status_changed()

func _on_status_changed() ->void:
	pass
