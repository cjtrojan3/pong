class_name Goal
extends Area2D

signal ball_entered(scoring_side: Enums.Sides)

# The side that gets the point when the ball enters this goal
@export var scoring_side: Enums.Sides

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body is Ball:
		ball_entered.emit(scoring_side)
