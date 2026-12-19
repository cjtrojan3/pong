extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "0 - 0"

func _on_game_manager_goal_scored(scores: Array[int], _scorer: Enums.Sides) -> void:
	text = "%d - %d" % [scores[Enums.Sides.LEFT], scores[Enums.Sides.RIGHT]]
