extends Label

func _ready() -> void:
	modulate.a = 0.0

func _on_game_manager_goal_scored(_player_score: int, _computer_score: int, scorer_name: String) -> void:
	text = "%s scored" % scorer_name
	modulate.a = 1.0

func _on_game_manager_game_reset() -> void:
	modulate.a = 0.0
