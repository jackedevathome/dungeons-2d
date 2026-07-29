extends Node2D

@export var size : int = 10

@onready var tilemap : TileMapLayer = $TileMapLayer

func _ready() -> void:
	generate_map()

func generate_map() -> void:
	for x in size:
		tilemap.set_cell(Vector2i(x, x), 0, Vector2i(0,0))
