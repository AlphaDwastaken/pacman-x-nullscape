extends Node

@export var orb_scene: PackedScene
@export var cell_size: int = 16 #pixels between orbs

@onready var arena_map: Sprite2D = $ArenaMap
@onready var orbs_container: Node2D = $Orbs

var astar_grid := AStarGrid2D.new()
var score: int = 0
var escape_active: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().physics_frame
	_auto_spawn_orbs()

func _auto_spawn_orbs() -> void:
	# Auto-grabs the corner positions of the ArenaMap
	var sprite_rect := arena_map.get_rect()
	var top_left := arena_map.to_global(sprite_rect.position)
	var bottom_right := arena_map.to_global(sprite_rect.end)
	var map_size := bottom_right - top_left
	# Setup AstarGrid2d over ArenaMap
	astar_grid.region = Rect2i(0, 0, int(map_size.x / cell_size), int(map_size.y / cell_size))
	astar_grid.cell_size = Vector2(cell_size, cell_size)
	astar_grid.offset = top_left + Vector2(cell_size / 2.0, cell_size / 2.0)
	astar_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar_grid.update()
	# Setup scan cell (account for CollisionShape2D)
	var space_state := get_viewport().get_world_2d().direct_space_state
	var query := PhysicsShapeQueryParameters2D.new()
	var check_circle := CircleShape2D.new()
	check_circle.radius = 8.0 # Tweek this number if orbs appear too close to walls
	query.shape = check_circle
	query.collide_with_bodies = true
	query.collide_with_areas = false
	# Nested For loop scan x & y cells
	for x in range(astar_grid.region.size.x):
		for y in range(astar_grid.region.size.y):
			var cell := Vector2i(x,y)
			var world_pos := astar_grid.get_point_position(cell)
			query.transform = Transform2D(0.0, world_pos)
			# If a Collider is at the cell's center, do not spawn orb. 
			if not space_state.intersect_shape(query).is_empty():
				astar_grid.set_point_solid(cell,true)
			else:
				# Else spawn orb
				var orb := orb_scene.instantiate()
				orb.global_position = world_pos
				orbs_container.add_child(orb)
	print("Total orbs: ", orbs_container.get_child_count())

# Next update enemy 
# Add point counter and remaining void orbs


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
#	pass
