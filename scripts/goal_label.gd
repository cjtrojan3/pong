class_name GoalLabel
extends Label

const SIDE_NAMES := {
	Enums.Sides.LEFT: "Player 1",
	Enums.Sides.RIGHT: "Player 2",
}

# Hidden here rather than in the scene, so the label stays visible for layout in the editor
func _ready() -> void:
	hide()

# Parameters match goal_scored; scores are unused
func show_scorer(scorer: Enums.Sides) -> void:
	text = "%s scored" % SIDE_NAMES[scorer]
	show()
