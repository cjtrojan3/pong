extends Node

@export var player_score = 0
@export var computer_score = 0
@onready var timer: Timer = $Timer

signal goal_scored(player_score: int, computer_score: int, scorer_name: String)
signal game_reset()

# Guardrail: false while the pause after a point is running
var round_active := true

func _ready() -> void:
	timer.timeout.connect(_on_timer_timeout)

# Player goal
func _on_goal_zone_body_entered(_body: Node2D) -> void:
	if not round_active:
		return
	computer_score = computer_score + 1
	end_round("Computer")

# Computer goal
func _on_computer_goal_body_entered(_body: Node2D) -> void:
	if not round_active:
		return
	player_score = player_score + 1
	end_round("Player")

func end_round(scorer: String) -> void:
	round_active = false
	print_score()
	goal_scored.emit(player_score, computer_score, scorer)
	timer.start()

func _on_timer_timeout() -> void:
	round_active = true
	game_reset.emit()

func print_score() -> void:
	print("Player score: %d - Computer score: %d" % [player_score, computer_score])
