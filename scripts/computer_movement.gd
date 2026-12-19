extends Node

@export var ball: RigidBody2D
@export var paddle: CharacterBody2D
@export var buffer: float = 50
@export var ball_position_reactable = 200

func _physics_process(_delta: float) -> void:
	# Ball coming towards computer and close enough to react
	var computer_should_react = ball.linear_velocity.x > 0 && ball.position.x > ball_position_reactable
	
	if ball.position.y < paddle.position.y - buffer && computer_should_react:
		paddle.movement_direction = -1
	elif ball.position.y > paddle.position.y + buffer && computer_should_react:
		paddle.movement_direction = 1
	else:
		paddle.movement_direction = 0
