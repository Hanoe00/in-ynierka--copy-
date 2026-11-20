class_name Room
extends Resource

#room types add later ELITE AND BLACKSMITH ROOM
enum Type {NOT_ASSIGNED, MONSTER, TRESURE, RESTING_GROUNDS, SHOP, BLACKSMITH , BOSS}

#varaibles for each room on a grid
@export var type: Type #type of room 
@export var row: int #row placement on grid
@export var column: int # colum placement on gird
@export var position: Vector2 #position on grid (in matrix)
@export var next_rooms: Array[Room] #rooms that are connected to current room 
@export var selected := false #tracker of if room was visited already 
@export var battle_stats: BattleStats

# temporal consol testing of map generation, display of rooms
func _to_string() -> String:
		return "%s (%s)" % [column, Type.keys()[type][0]] #using only first letter of type room
