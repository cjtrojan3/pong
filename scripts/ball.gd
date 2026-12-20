class_name Ball
extends CharacterBody2D

# Emitted on every paddle or wall bounce, for future effects (speed-up, shake, hit count)
signal bounced(collider: Node2D)

@export var speed := 800.0
@export var launch_max_y := 0.75
@export var launch_min_y := -0.75
# Smallest share of the direction that must be horizontal, so the ball can't go too steep
@export var min_horizontal := 0.5

var start_position: Vector2

@onready var paddle_hit_sound: AudioStreamPlayer2D = $PaddleHitSound
@onready var wall_hit_sound: AudioStreamPlayer2D = $WallHitSound

func _ready() -> void:
	start_position = global_position

# Parameters match goal_scored but are unused; defaults let it also be called with none
func reset(_scores: Array[int] = [], _scorer := Enums.Sides.LEFT) -> void:
	global_position = start_position
	velocity = Vector2.ZERO

func launch() -> void:
	velocity = _random_launch_direction() * speed

func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if collision:
		velocity = _constrain_velocity(velocity.bounce(collision.get_normal()))
		_on_bounce(collision.get_collider() as Node2D)

# Goals are Area2Ds, so the only things the ball can collide with are paddles and borders
func _on_bounce(collider: Node2D) -> void:
	if collider is Paddle:
		paddle_hit_sound.play()
	else:
		wall_hit_sound.play()
	bounced.emit(collider)

func _random_launch_direction() -> Vector2:
	var x_direction: float = [-1.0, 1.0].pick_random()
	var y_direction := randf_range(launch_min_y, launch_max_y)
	return Vector2(x_direction, y_direction).normalized()

# Keeps a moving ball at a constant speed and never steeper than min_horizontal allows
func _constrain_velocity(new_velocity: Vector2) -> Vector2:
	if new_velocity.is_zero_approx():
		return new_velocity

	var direction := new_velocity.normalized()
	if absf(direction.x) < min_horizontal:
		# Widen x but keep heading the same way (straight up/down counts as right)
		direction.x = min_horizontal if direction.x >= 0.0 else -min_horizontal

	# Widening x changes the length, so normalize again before applying speed
	return direction.normalized() * speed
