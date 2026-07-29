extends Node2D

@export var dimensions : Vector2i = Vector2i(7, 5)
@export var start : Vector2i = Vector2i(3, 0)

@onready var tilemap : TileMapLayer = $TileMapLayer

var dungeon : Array

func _ready() -> void:
	init_dungeon()
	#generate_room()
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
			_dungeon_string += "[" + str(dungeon[x][y]) + "]"
		_dungeon_string += '\n'
	print(_dungeon_string)
