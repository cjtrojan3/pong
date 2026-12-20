extends Node

@export var paddle: Paddle
# Input Map actions; set per instance so a second player only needs different actions
@export var up_action: StringName = &"p1_up"
@export var down_action: StringName = &"p1_down"

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed(up_action):
		paddle.movement_direction = -1
	elif Input.is_action_pressed(down_action):
		paddle.movement_direction = 1
	else:
		paddle.movement_direction = 0
