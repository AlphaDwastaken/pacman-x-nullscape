extends Area2D

@export var points: int = 10

func _on_body_entered(body: Node2D) -> void:
	print("Touched by: ", body.name)
	# If touched specifically by player
	if body.is_in_group("player"):
		get_tree().call_group("game_manager", "add_score", points)
		queue_free() # Deletes the orb when touched
		
# Called when the node enters the scene tree for the first time.
#func _ready() -> void:
#	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
#	pass
