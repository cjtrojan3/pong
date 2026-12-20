class_name Paddle
extends CharacterBody2D

@export var movement_speed := 350

# Runtime state set by a controller: -1 up, 1 down, 0 still
var movement_direction := 0

# The collision mask only includes Borders, so the walls stop the paddle and the ball can't push it
func _physics_process(_delta: float) -> void:
	velocity = Vector2(0, movement_direction * movement_speed)
	move_and_slide()
