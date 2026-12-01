extends CharacterBody2D

@export var speed: float = 200.0
var current_direction: Vector2 = Vector2.ZERO
var next_direction: Vector2 = Vector2.ZERO

# Basic movement
func _physics_process(_delta: float) -> void:
	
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
	
	# Buffer Attempt
	if next_direction != Vector2.ZERO and next_direction != current_direction:
		if not test_move(global_transform, next_direction * 4.0):
			current_direction = next_direction
	
	# Update velocity
	velocity = current_direction * speed
	move_and_slide()
