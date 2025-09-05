extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

@export var award_amount: int = 1 # Value awarded when collected


# Use a group to easily identify the player
func _on_body_entered(body):
	if body.is_in_group("player"):
		# A signal will be used to tell the game to update the score
		GameEvents.emit_signal("collectable_collected")
		call_deferred("queue_free") # Removes the collectable node from the scene
