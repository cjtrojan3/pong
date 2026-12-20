class_name HUD
extends CanvasLayer

# The HUD's public interface. Main talks to these methods, never to the labels directly,
# so the labels can be rearranged or replaced without touching anything outside this scene.

@onready var score_label: ScoreLabel = $ScoreLabel
@onready var goal_label: GoalLabel = $GoalLabel

func show_score(scores: Array[int]) -> void:
	score_label.show_score(scores)

# Parameters match goal_scored; scores are unused
func show_scorer(_scores: Array[int], scorer: Enums.Sides) -> void:
	goal_label.show_scorer(scorer)

func hide_scorer() -> void:
	goal_label.hide()
