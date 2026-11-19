class_name MapGenerator
extends Node

const X_DIST := 35 #distance between points in a grid on x axis
const Y_DIST := 30 #distance between points in a grid on y axis
const PLACEMENT_RANDOMNES := 5 # randomy move point by set amount of pixels from default position
const FLOORS := 20 #amount of rows in a map level
const MAP_WIDTH := 7 # max amount of points in a row
const PATHS:= 6 # max amount of paths in one row
#chances of spawning a certain rooms
const MONSTER_ROOM_WEIGHT := 10  
const SHOP_ROOM_WEIGHT := 2.5
const RESTING_GROUNDS_ROOM_WEIGHT := 4.0
const BLACKSMITH_ROOM_WEIGHT := 2
const TRESURE_ROOM_WEIGHT := 2
#const ELITE_ROOM_WEIGHT := 4

@export var battle_stats_pool: BattleStatsPool

# dictiornary for teh code for each room where const weights gonna be added
var random_room_type_weights ={
	Room.Type.MONSTER: 0.0,
	Room.Type.RESTING_GROUNDS: 0.0,
	#Room.Type.ELITE: 0.0,
	Room.Type.SHOP: 0.0,
	Room.Type.BLACKSMITH: 0.0,
	Room.Type.TRESURE: 0.0,
	
}
#total weight of randomised rooms
var random_room_type_total_weight := 0
# map data is a matrix, array with arrays inside, each row is array
var map_data: Array[Array]

#function generating the map
func generate_map() -> Array[Array]:
	map_data = generate_initial_grid()
	var starting_points := _get_random_starting_points()
	
	for j in starting_points:
		var current_j := j
		for i in FLOORS -1:
			current_j = _setup_connection(i,current_j) # updating current_j long with upword movement of generating the path
	
	battle_stats_pool.setup()
	
	_setup_boss_room()
	_setup_random_room_weights()
	_setup_room_types()
	
	return map_data

#function generating the grid 
func generate_initial_grid() -> Array[Array]:
	var result: Array[Array] = []
	# looping through floors
	for i in FLOORS:
		var adjacend_rooms: Array[Room]= [] #array of 7 rooms in one row
		
		#looping through rooms in each floor
		for j in MAP_WIDTH:
			var current_room := Room.new()
			#creating a random placement for choosen room 
			var offset := Vector2(randf(),randf())*PLACEMENT_RANDOMNES
			#setting values for current room
			current_room.position = Vector2(j*X_DIST,i* -Y_DIST) +offset #minus y axis makes other rooms go up from floor zero
			current_room.row = i
			current_room.column = j
			current_room.next_rooms = []
			
			#preventing randomising on the last floor, boss floor
			if i == FLOORS -1:
				current_room.position.y = (i+1) * -Y_DIST
			
			#filling up the array with all rooms on the floor 
			adjacend_rooms.append(current_room)
		
		#filling up the array with all the floors on the grid
		result.append(adjacend_rooms)
	# returning finished grid map
	return result

#function creating unique starting points
func _get_random_starting_points() -> Array[int]:
	var y_coordinates: Array[int] #location in witch column is a sarting point (all in row at the bottom)
	var unique_points: int =0 #amount of unique starting points
	
	# seting at least 2 starting points
	while unique_points < 2:
		#resteting the values before generating 
		unique_points =0
		y_coordinates =[]
		#going through all paths and randomising it in range of 0 to MAP_WIDTH -1
		for i in PATHS:
			var starting_point := randi_range(0,MAP_WIDTH-1)
			
			# checking for unique starting point
			if not y_coordinates.has(starting_point):
				unique_points += 1
			
			# putting the point into the array despite if there is 2 unique points
			y_coordinates.append(starting_point)
	
	return y_coordinates

#function responsible for connecting two points into a path
func _setup_connection(i: int, j:int) -> int:
	var next_room:Room
	var current_room := map_data[i][j] as Room
	
	#picking new room if there is no next room or if picked room is crossed with existing one
	while not next_room or _would_cross_existing_path(i,j, next_room):
		var random_j := clampi(randi_range(j-1,j+1),0, MAP_WIDTH-1) #picking a random column index (j) from set range 
		# along with cliping at both edges of grid , preventing going out of bounds of set grid in both directions
		next_room = map_data[i+1][random_j] # the row (i value) of next rooom is known as we go upwords
		
	current_room.next_rooms.append(next_room)
	
	return next_room.column

# function handling posible path crossing
func _would_cross_existing_path(i: int,j: int ,room: Room) -> bool:
	var left_neighbour: Room
	var right_neighbour: Room
	
	#if j equals 0 there is no neighbour on the left
	if j >0 :
		left_neighbour = map_data[i][j-1]
	# when MAP_WIDTH is equal to j -1 there is no right neighbour
	if j < MAP_WIDTH -1:
		right_neighbour = map_data[i][j+1]
	
	#can't go right if right neighbour goes left 
	if right_neighbour and room.column >j:
		# going through all right neighbour connections 
		for next_room :Room in right_neighbour.next_rooms:
			#checking if room column index is smaller then the room's we want to go to
			if next_room.column < room.column:
				return true
	
	#can't go left if left neighbour goes left
	if left_neighbour and room.column <j:
		for next_room:Room in left_neighbour.next_rooms:
			if next_room.column > room.column:
				return true
	# if nothing from above occurs 
	return false

func _setup_boss_room() -> void:
	var middle := floori(MAP_WIDTH*0.5) #choosing the middle of the grid for boss room
	var boss_room := map_data[FLOORS-1][middle] as Room
	
	#connecting all the rooms to boss room
	for j in MAP_WIDTH:
		var current_room := map_data[FLOORS-2][j] as Room
		#checking for existing connections
		if current_room.next_rooms:
			current_room.next_rooms = [] as Array[Room]
			current_room.next_rooms.append(boss_room) #creating the only way from other rooms to boss room
			
	boss_room.type = Room.Type.BOSS
	boss_room.battle_stats = battle_stats_pool.get_random_battle_for_tier(2)

func _setup_random_room_weights() -> void:
	random_room_type_weights[Room.Type.MONSTER] = MONSTER_ROOM_WEIGHT
	random_room_type_weights[Room.Type.RESTING_GROUNDS] = MONSTER_ROOM_WEIGHT + RESTING_GROUNDS_ROOM_WEIGHT
	#random_room_type_weights[Room.Type.ELITE] =  MONSTER_ROOM_WEIGHT + RESTING_GROUNDS_ROOM_WEIGHT + ELITE_ROOM_WEIGHT
	random_room_type_weights[Room.Type.SHOP] = MONSTER_ROOM_WEIGHT + RESTING_GROUNDS_ROOM_WEIGHT  + SHOP_ROOM_WEIGHT
	random_room_type_weights[Room.Type.BLACKSMITH] = MONSTER_ROOM_WEIGHT + RESTING_GROUNDS_ROOM_WEIGHT + SHOP_ROOM_WEIGHT + BLACKSMITH_ROOM_WEIGHT
	
	random_room_type_total_weight = random_room_type_weights[Room.Type.BLACKSMITH]

func _setup_room_types() -> void:
	#first floor
	for room:Room in map_data[0]:
		if room.next_rooms.size() >0:
			room.type = Room.Type.MONSTER
			room.battle_stats = battle_stats_pool.get_random_battle_for_tier(0)
	#10th floor is a tresure
	for room:Room in map_data[FLOORS/2]:
		if room.next_rooms.size()>0:
			room.type = Room.Type.TRESURE
	#floor before boss is resting
	for room:Room in map_data[FLOORS -2]:
		if room.next_rooms.size()>0:
			room.type = Room.Type.RESTING_GROUNDS
	#rest of floors
	for current_floor in map_data:
		for room:Room in current_floor: #going through all the floors and rooms 
			for next_room:Room in room.next_rooms: #choosing the rooms that has existing connections withount assigned types
				if next_room.type == Room.Type.NOT_ASSIGNED:
					_set_room_randomly(next_room)
					
func _set_room_randomly(room_to_set: Room) -> void:
	#set up flags for unwanted siutations
	var resting_ground_below_middle := true
	var consecutive_resting_ground := true
	var consecutive_shop := true
	var consecutive_blacksmith := true
	var resting_ground_below_boss_resting := true
	
	var type_candidate :Room.Type
	
	while resting_ground_below_middle or consecutive_resting_ground or consecutive_shop or consecutive_blacksmith or resting_ground_below_boss_resting:
		type_candidate = _get_random_room_type_by_weight()
		
		#checking the randomised type
		var is_resting := type_candidate == Room.Type.RESTING_GROUNDS
		var has_resting_parent := _room_has_parent_of_type(room_to_set,Room.Type.RESTING_GROUNDS)
		var is_shop := type_candidate == Room.Type.SHOP
		var has_shop_parent := _room_has_parent_of_type(room_to_set,Room.Type.SHOP)
		var is_blacksmith := type_candidate == Room.Type.BLACKSMITH
		var has_blacksmith_parent := _room_has_parent_of_type(room_to_set,Room.Type.BLACKSMITH)
		
		#checking the flags for randomised type
		resting_ground_below_middle = is_resting and room_to_set.row < (FLOORS/2)-1
		consecutive_resting_ground = is_resting and has_resting_parent
		consecutive_shop = is_shop and has_shop_parent
		consecutive_blacksmith = is_blacksmith and has_blacksmith_parent
		resting_ground_below_boss_resting = is_resting and room_to_set.row == (FLOORS-3)
	#assigning the randomised type to the  room 
	room_to_set.type = type_candidate
	
	if type_candidate == Room.Type.MONSTER:
		var tier_for_monster_rooms := 0
		
		if room_to_set.row >2:
			tier_for_monster_rooms = 1
		room_to_set.battle_stats = battle_stats_pool.get_random_battle_for_tier(tier_for_monster_rooms)

func _room_has_parent_of_type(room:Room, type: Room.Type) -> bool:
	var parents: Array[Room] = []
	#left parent, left edge going out of bounds prevention
	if room.column >0 and room.row >0:
		var parent_candidate := map_data[room.row -1][room.column -1] as Room
		if parent_candidate.next_rooms.has(room): # checking if parent has a connection
			parents.append(parent_candidate)
	#parent below room
	if room.row >0:
		var parent_candidate :=map_data[room.row -1][room.column] as Room
		if parent_candidate.next_rooms.has(room):
			parents.append(parent_candidate)
	#parent on the right
	if room.column < MAP_WIDTH -1 and room.row >0 :
		var parent_candidate := map_data[room.row -1][room.column +1] as Room
		if parent_candidate.next_rooms.has(room):
			parents.append(parent_candidate)
	#checking parents type
	for parent:Room in parents:
		if parent.type ==type:
			return true
	
	return false

func _get_random_room_type_by_weight() -> Room.Type:
	var roll := randf_range(0.0, random_room_type_total_weight)
	
	for type:Room.Type in random_room_type_weights:
		if random_room_type_weights[type] >roll:
			return type
	return Room.Type.MONSTER
