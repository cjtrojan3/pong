extends RigidBody2D

@export var speed := 600
@export var launch_max_y = 0.75
@export var launch_min_y = -0.75

func _ready() -> void:
	#linear_velocity = Vector2(300, -400)
	launch()
	
func _physics_process(_delta: float) -> void:
	#print(linear_velocity.x)
	
	var normalized_linear_velocity = linear_velocity.normalized()
	
	# Too steep: widen x, but keep heading the same way (y is left alone)
	if normalized_linear_velocity.x >= 0 && normalized_linear_velocity.x < 0.5:
		normalized_linear_velocity.x = 0.5
	elif normalized_linear_velocity.x < 0 && normalized_linear_velocity.x > -0.5:
		normalized_linear_velocity.x = -0.5

	# The clamp can change the length, so normalize again before applying speed
	if linear_velocity.length() > 0:
		linear_velocity = normalized_linear_velocity.normalized() * speed

func launch() -> void:
	# Towards right or left
	var sides = [-1, 1]
	var random_side = sides.pick_random()
	
	var y_angle = randf_range(launch_min_y, launch_max_y)
	
	linear_velocity = Vector2(random_side, y_angle).normalized() * speed
