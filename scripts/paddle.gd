extends CharacterBody2D

@export var movement_speed := 350
@export var y_max := 180
@export var y_min := -180
@export var movement_direction := 0 # -1 for up, 1 for down, 0 for not moving. Multiply by movement_speed to get direction
var x_value : float

func _ready() -> void:
	x_value = position.x

func _physics_process(_delta: float) -> void:
	
	# Only block movement that would push further past a limit
	var blocked_at_top := movement_direction < 0 and position.y <= y_min
	var blocked_at_bottom := movement_direction > 0 and position.y >= y_max
	if blocked_at_top or blocked_at_bottom:
		movement_direction = 0
	
	velocity = Vector2(0, movement_direction * movement_speed)
	move_and_slide()
	position.x = x_value
