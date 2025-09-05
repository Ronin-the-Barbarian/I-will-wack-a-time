extends Node # Or whatever your main scene root is

@onready var score_label = $Player/Camera2D/ScoreLabel
var score = 0
func _ready():
	# Connect the custom signal
	score_label.text = "Time: 0:00"

	GameEvents.connect("collectable_collected", _on_collectable_collected)

func _on_collectable_collected():
	score += 1
	score_label.text = "Time: " + str(score) + ":00"
