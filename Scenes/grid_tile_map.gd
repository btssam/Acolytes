#Used to draw the grid across the whole map, dynamically, based on tilemap size/shape
extends TileMapLayer

#Attach the BaseTileMapLayer here
@export var base_layer: TileMapLayer

func _ready() -> void:
	clear()
	for cell in base_layer.get_used_cells():
		#set_cell(map_position, atlas ID/source, atlas_coord)
		#the last 2 args can be attained by highlighting any tile in TileSet menu at the bottom
		set_cell(cell, 2, Vector2i(0,0))
