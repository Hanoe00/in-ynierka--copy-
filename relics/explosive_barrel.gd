#meta-name : Relic
extends Relic

@export var damage := 2

#happens when gaining relic
func initialize_relic(_owner: RelicUI) ->void:
	pass
# happens when relic is used at specific times 
func activate_relic(owner :RelicUI) ->void:
	var enemies := owner.get_tree().get_nodes_in_group("enemies")
	var damage_effect := DamageEffect.new()
	damage_effect.amount = damage
	damage_effect.reciver_modifier_type = Modifier.Type.NONE
	damage_effect.execute(enemies)
	owner.flash()
