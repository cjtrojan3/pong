extends Node

@export var player_score = 0
@export var computer_score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Player goal
func _on_goal_zone_body_entered(body: Node2D) -> void:
	computer_score = computer_score + 1
	print_score()

# Computer goal
func _on_computer_goal_body_entered(body: Node2D) -> void:
	player_score = player_score + 1
	print_score()

func print_score() -> void:
	# %d is replaced, in order, by the whole numbers in the list
	print("Player score: %d - Computer score: %d" % [player_score, computer_score])
