extends Node

@onready var paddle: CharacterBody2D = $".."

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("ui_up"):
		paddle.movement_direction = -1
	elif Input.is_action_pressed("ui_down"):
		paddle.movement_direction = 1
	else:
		paddle.movement_direction = 0
