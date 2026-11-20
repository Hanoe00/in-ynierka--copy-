#meta-name :Status
#meta-description : Create Status which can be applied to targets.
class_name  StrenghtStatus
extends Status

const MUSCLE_STATUS = preload("res://Statuses/muscle.tres")
var stacks_per_turn := 2

func apply_status(target: Node) ->void:
	var status_effect:= StatusEffect.new()
	var muscle := MUSCLE_STATUS.duplicate()
	muscle.stacks = stacks_per_turn
	status_effect.status = muscle
	status_effect.execute([target])
	status_applied.emit(self)
