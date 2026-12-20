# Shared enums for the project. Types only: never instanced, holds no state.
class_name Enums
extends RefCounted

enum Sides { LEFT, RIGHT }

enum GameStates {
	IDLE,     # Before the first serve
	PLAYING,  # Ball in play; goals count
	SCORED,   # Pause after a point; goals ignored
}
