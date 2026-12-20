class_name GameManager
extends Node

signal goal_scored(scores: Array[int], scorer: Enums.Sides)
signal score_changed(scores: Array[int])
signal round_started()

@onready var timer: Timer = $Timer

# Indexed by Enums.Sides
var scores: Array[int] = []

var state := Enums.GameStates.IDLE

func _ready() -> void:
	scores.resize(Enums.Sides.size())
	timer.timeout.connect(_on_timer_timeout)
	# Deferred so every node has finished _ready, and Main has connected the signals, first
	_emit_score_changed.call_deferred()
	start_round.call_deferred()

func start_round() -> void:
	state = Enums.GameStates.PLAYING
	round_started.emit()

# Called when a goal reports the ball entering it (wired up in main.gd)
func score_goal(scoring_side: Enums.Sides) -> void:
	if state != Enums.GameStates.PLAYING:
		return
	scores[scoring_side] += 1
	_emit_score_changed()
	end_round(scoring_side)

func end_round(scorer: Enums.Sides) -> void:
	state = Enums.GameStates.SCORED
	goal_scored.emit(scores.duplicate(), scorer)
	timer.start()

func _on_timer_timeout() -> void:
	start_round()

func _emit_score_changed() -> void:
	# Copy so listeners can't mutate the manager's state
	score_changed.emit(scores.duplicate())
