extends Node

signal goal_scored(scores: Array[int], scorer: Enums.Sides)
signal game_reset()

@onready var timer: Timer = $Timer

# Indexed by Enums.Sides
var scores: Array[int] = []

# Guardrail: false while the pause after a point is running
var round_active := true

func _ready() -> void:
	scores.resize(Enums.Sides.size())
	timer.timeout.connect(_on_timer_timeout)

func _on_goal_ball_entered(scoring_side: Enums.Sides) -> void:
	if not round_active:
		return
	scores[scoring_side] += 1
	end_round(scoring_side)

func end_round(scorer: Enums.Sides) -> void:
	round_active = false
	goal_scored.emit(scores.duplicate(), scorer)
	timer.start()

func _on_timer_timeout() -> void:
	round_active = true
	game_reset.emit()
