extends Node

@export var ball: Ball
@export var paddle: Paddle
@export var buffer: float = 50
# How close (horizontally) the ball must be before the paddle reacts
@export var reaction_distance := 300.0

func _physics_process(_delta: float) -> void:
	var paddle_position := paddle.global_position
	var ball_position := ball.global_position

	# Works on either side: the ball is heading toward the paddle when
	# its x velocity points the same way as the gap from ball to paddle
	var gap_x := paddle_position.x - ball_position.x
	var heading_toward_paddle := signf(ball.velocity.x) == signf(gap_x)
	var close_enough := absf(gap_x) < reaction_distance
	var should_react := heading_toward_paddle and close_enough

	if should_react and ball_position.y < paddle_position.y - buffer:
		paddle.movement_direction = -1
	elif should_react and ball_position.y > paddle_position.y + buffer:
		paddle.movement_direction = 1
	else:
		paddle.movement_direction = 0
