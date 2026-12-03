extends CharacterBody2D

@export var speed: float = 200.0

var arcade_curse_active: bool = false
var current_direction: Vector2 = Vector2.ZERO

# Movement
func _physics_process(_delta: float) -> void:
	if arcade_curse_active:
		_move_arcade()
	else:
		_move_free_roam()

# Hold to move
func _move_free_roam() -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	
	# Rotation
	if direction != Vector2.ZERO:
		rotation = direction.angle()
	
	velocity = direction * speed
	move_and_slide()

# Pacman arcade movement for later use
func _move_arcade() -> void:
	# Non-hold controls
	if Input.is_action_just_pressed("up"):
		current_direction = Vector2.UP
	if Input.is_action_just_pressed("down"):
		current_direction = Vector2.DOWN
	if Input.is_action_just_pressed("left"):
		current_direction = Vector2.LEFT
	if Input.is_action_just_pressed("right"):
		current_direction = Vector2.RIGHT
		
	# Rotation
	if current_direction != Vector2.ZERO:
		rotation = current_direction.angle()
		
	# Update velocity
	velocity = current_direction * speed
	move_and_slide()
