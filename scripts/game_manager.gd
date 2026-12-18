extends Node

@export var player_score = 0
@export var computer_score = 0
@onready var ball: RigidBody2D = $"../Ball"
@onready var timer: Timer = $Timer

# Guardrail: false while the pause after a point is running
var round_active := true

func _ready() -> void:
	timer.timeout.connect(_on_timer_timeout)

# Player goal
func _on_goal_zone_body_entered(body: Node2D) -> void:
	if not round_active:
		return
	computer_score = computer_score + 1
	end_round()

# Computer goal
func _on_computer_goal_body_entered(body: Node2D) -> void:
	if not round_active:
		return
	player_score = player_score + 1
	end_round()

func end_round() -> void:
	round_active = false
	print_score()
	ball.reset()  # parks the ball at the center, stopped
	timer.start()

func _on_timer_timeout() -> void:
	round_active = true
	ball.launch()

func print_score() -> void:
	print("Player score: %d - Computer score: %d" % [player_score, computer_score])
