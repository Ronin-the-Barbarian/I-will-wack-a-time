extends Node2D


# Called when the node enters the scene tree for the first time.
@export var mute: bool = false
func _ready() -> void:
	if not mute:
		play_music() # Replace with function body.

func play_music():
	if not mute:
		$Music.play()
func play_jump() -> void:
	if not mute:
		$Jump.play()
# Called every frame. 'delta' is the elapsed time since the previous frame.
