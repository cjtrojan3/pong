extends Label

const SIDE_NAMES := {
	Enums.Sides.LEFT: "Player 1",
	Enums.Sides.RIGHT: "Player 2",
}

func _ready() -> void:
	modulate.a = 0.0

func _on_game_manager_goal_scored(_scores: Array[int], scorer: Enums.Sides) -> void:
	text = "%s scored" % SIDE_NAMES[scorer]
	modulate.a = 1.0

func _on_game_manager_game_reset() -> void:
	modulate.a = 0.0
