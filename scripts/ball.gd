class_name Ball
extends RigidBody2D

@export var speed := 800
@export var launch_max_y = 0.75
@export var launch_min_y = -0.75

var should_reset := false
var start_position: Vector2

func _ready() -> void:
	start_position = global_position
	launch()

# Called by the game manager. Only raises the flag; the move happens in _integrate_forces
# Parameters match goal_scored but are unused; defaults let it also be called with none
func reset(_scores: Array[int] = [], _scorer := Enums.Sides.LEFT) -> void:
	should_reset = true

# The safe place to move a RigidBody2D, because the physics engine is not overwriting it here
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if should_reset:
		state.transform = Transform2D(0.0, start_position)
		state.linear_velocity = Vector2.ZERO
		should_reset = false

func _physics_process(_delta: float) -> void:	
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
