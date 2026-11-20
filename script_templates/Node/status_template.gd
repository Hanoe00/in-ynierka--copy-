#meta-name :Status
#meta-description : Create Status which can be applied to targets.
class_name  MyStatus
extends Status

var member_var :=0

func initialize_status(target:Node) ->void:
	pass

func apply_status(target: Node) ->void:
	status_applied.emit(self)
