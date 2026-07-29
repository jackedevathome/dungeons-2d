extends Node2D

@export var size : int = 10

@onready var tilemap : TileMapLayer = $TileMapLayer

func _ready() -> void:
	#generate_map()
	generate_room()

func generate_map() -> void:
	for x in size:
		tilemap.set_cell(Vector2i(x, x), 0, Vector2i(0,0))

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
