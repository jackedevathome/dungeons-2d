extends Node2D

@export var dimensions : Vector2i = Vector2i(7, 5)
@export var start : Vector2i = Vector2i(-1, 0)
@export var critical_path_length : int = 13

@onready var tilemap : TileMapLayer = $TileMapLayer

var dungeon : Array

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("generate"):
		dungeon.clear()
		init_dungeon()
		place_entrance()
		generate_critical_path(start, critical_path_length)
		printt("\n")
		print_dungeon()

func _ready() -> void:
	init_dungeon()
	#generate_room()
	place_entrance()
	generate_critical_path(start, critical_path_length)
	print_dungeon()

func init_dungeon() -> void:
	for x in dimensions.x:
		dungeon.append([])
		for y in dimensions.y:
			dungeon[x].append(0)

func place_entrance() -> void:
	if start.x < 0 or start.x >= dimensions.x:
		start.x = randi_range(0, dimensions.x - 1)
	if start.y < 0 or start.y >= dimensions.y:
		start.y = randi_range(0, dimensions.y - 1)
	dungeon[start.x][start.y] = "S"

func generate_critical_path(from : Vector2i, length : int):
	if length == 0:
		return true
	var current : Vector2i = from
	var direction : Vector2i
	match randi_range(0, 3):
		0:
			direction = Vector2i.UP
		1:
			direction = Vector2i.RIGHT
		2:
			direction = Vector2i.DOWN
		3:
			direction = Vector2i.LEFT
	for i in 4:
		if (current.x + direction.x >= 0 and current.x + direction.x < dimensions.x and 
			current.y + direction.y >= 0 and current.y + direction.y < dimensions.y and 
			not dungeon[current.x + direction.x][current.y + direction.y]):
				current += direction
				dungeon[current.x][current.y] = length
				if generate_critical_path(current, length -1):
					return true
				else:
					dungeon[current.x][current.y] = 0
					current -= direction
		direction = Vector2(direction.y, -direction.x)
	return false

func generate_room() -> void:
	var room : Array
	for x in range(5):
		x+=1
		for y in range(8):
			var cell = TileData.new()
			cell.terrain_set = 0
			tilemap.set_cell(Vector2i(x, y), 0, Util.textures.get("floor"))
			
			#x+=1
			y+=1
			var pos = Vector2i(x, y)
			room.append(pos)

func print_dungeon() -> void:
	var _dungeon_string : String = ""
	for y in range(dimensions.y -1, -1, -1):
		for x in dimensions.x:
			if dungeon[x][y]:
				_dungeon_string += "[" + str(dungeon[x][y]) + "]"
			else:
				_dungeon_string += "   "
		_dungeon_string += '\n'
	print(_dungeon_string)
