#meta-name : Relic
extends Relic

@export var block_bonus := 3

#happens when gaining relic
func initialize_relic(_owner: RelicUI) ->void:
	pass
# happens when relic is used at specific times 
func activate_relic(owner :RelicUI) ->void:
	var player := owner.get_tree().get_nodes_in_group("player")
	var block_effect := BlockEffect.new()
	block_effect.amount = block_bonus
	block_effect.execute(player)
	owner.flash()
