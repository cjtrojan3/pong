class_name ScoreLabel
extends Label

# No default text: the game manager sends the starting score once the scene is ready
func show_score(scores: Array[int]) -> void:
	text = "%d - %d" % [scores[Enums.Sides.LEFT], scores[Enums.Sides.RIGHT]]
