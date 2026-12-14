extends Node

@export var ball: RigidBody2D
@export var paddle: CharacterBody2D
@export var buffer: float = 25

func _physics_process(_delta: float) -> void:
	if ball.position.y < paddle.position.y - buffer:
		paddle.movement_direction = -1
	elif ball.position.y > paddle.position.y + buffer:
		paddle.movement_direction = 1
	else:
		paddle.movement_direction = 0
