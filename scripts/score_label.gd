extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "0 - 0"

func _on_game_manager_goal_scored(player_score: int, computer_score: int, _scorer_name: String) -> void:
	text = "%d - %d" % [player_score, computer_score]
