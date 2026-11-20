#meta-name : Relic
extends Relic

@export var heal_amount := 6

# happens when relic is used at specific times 
func activate_relic(owner :RelicUI) ->void:
	var player := owner.get_tree().get_first_node_in_group("player") as Player
	if player:
		player.stats.heal(heal_amount)
		owner.flash()
