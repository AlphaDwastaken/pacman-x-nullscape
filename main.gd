extends Node

@export var orb_scene: PackedScene
@export var grid_spacing: int = 12 #pixels between orbs

@onready var arena_map: Sprite2D = $ArenaMap
@onready var nav_region: NavigationRegion2D = $ArenaMap/MazeNavRegion
@onready var orbs_container: Node2D = $Orbs

var score: int = 0
var escape_active: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Wait for baked map to load & NavServer2D finishes its first sync
	var nav_map := nav_region.get_navigation_map()
	while NavigationServer2D.map_get_iteration_id(nav_map) == 0:
		await get_tree().physics_frame
	_auto_spawn_orbs()

func _auto_spawn_orbs() -> void:
	var nav_map := nav_region.get_navigation_map()
	# Auto-grabs the corner positions of the ArenaMap
	var sprite_rect := arena_map.get_rect()
	var top_left := arena_map.to_global(sprite_rect.position)
	var bottom_right := arena_map.to_global(sprite_rect.end)
	print("Scan box: ", top_left, " to ", bottom_right, " | NavRegion pos: ", nav_region.global_position, " scale: ", nav_region.global_scale)
	# Nested For loop scan x & y
	for x in range(int(top_left.x), int(bottom_right.x), grid_spacing):
		for y in range(int(top_left.y), int(bottom_right.y), grid_spacing):
			var check_pos := Vector2(x,y)
			var closest_to_path := NavigationServer2D.map_get_closest_point(nav_map, check_pos)
			# Every position, check whether it's appropriate to place orb
			if check_pos.distance_to(closest_to_path) < 4.0:
				var orb := orb_scene.instantiate()
				orb.position = check_pos
				orbs_container.add_child(orb)
	print("Total orbs: ", orbs_container.get_child_count())
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
#	pass
