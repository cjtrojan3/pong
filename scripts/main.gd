extends Node2D

# Wires the scene together: every signal connection between separate nodes lives here.
# Sub-scenes wire their own internals (Goal -> body_entered, GameManager -> Timer)
# and expose a small interface (e.g. HUD.show_score), so this file only connects whole scenes.

@export var game_manager: GameManager
@export var ball: Ball
@export var goals: Array[Goal]
@export var hud: HUD

# Runs after every child's _ready, but before the GameManager's deferred first serve
func _ready() -> void:
	for goal in goals:
		goal.ball_entered.connect(game_manager.score_goal)

	game_manager.score_changed.connect(hud.show_score)

	game_manager.goal_scored.connect(ball.reset)
	game_manager.goal_scored.connect(hud.show_scorer)

	game_manager.round_started.connect(ball.launch)
	game_manager.round_started.connect(hud.hide_scorer)
