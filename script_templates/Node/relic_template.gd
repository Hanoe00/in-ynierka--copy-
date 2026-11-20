#meta-name : Relic
# meta- description: Create a relic taht can be aquired by player
extends Relic

var member_var := 0 

#happens when gaining relic
func initialize_relic(_owner: RelicUI) ->void:
	pass
# happens when relic is used at specific times 
func activate_relic(_owner :RelicUI) ->void:
	pass
# happens when event based relic is disconnected from event bus and is deleted
func deactivate_relic(_owner :RelicUI) ->void:
	pass

# in case of macking dynamic tooltips
func get_tooltip()->String:
	return tooltip
