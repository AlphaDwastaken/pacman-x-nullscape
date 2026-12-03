extends CharacterBody2D

@export var speed: float = 140.0
@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D

var target_player: Node2D = null

func _ready() -> void:
	# Find Player in player group
	target_player = get_tree().get_first_node_in_group("player")
	
	# Activates _update_target_location every 0.25 seconds 
	var path_timer := Timer.new()
	path_timer.wait_time = 0.25
	path_timer.autostart = true
	path_timer.timeout.connect(_update_target_location)
	add_child(path_timer)

func _update_target_location() -> void:
	# If player exist, keep tracking via its global position
	if target_player:
		nav_agent.target_position = target_player.global_position

func _physics_process(_delta: float) -> void:
	# Detect if it has reached player's position (never)
	if nav_agent.is_navigation_finished():
		return
		
	var next_path_pos := nav_agent.get_next_path_position()
	var direction := global_position.direction_to(next_path_pos)
	
	velocity = direction * speed
	move_and_slide()
