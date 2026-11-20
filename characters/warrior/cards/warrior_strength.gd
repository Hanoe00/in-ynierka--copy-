#meta-name: Card Logic
#meta-description: What happens when a card is played

extends Card

const STREANGHT_STATUS := preload("res://Statuses/strength.tres")

func apply_effects(targets:Array[Node],_modifiers:ModifierHandler) ->void:
	var status_effect :=StatusEffect.new()
	var strenght := STREANGHT_STATUS.duplicate()
	status_effect.status = strenght
	status_effect.execute(targets)
