extends AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
@export var mute: bool = false
func _ready() -> void:
	if not mute:
		play_music() # Replace with function body.
