extends CanvasLayer

@onready var score_label = $ScoreLabel
@onready var lives_label = $LivesLabel

func _ready():
	update_score(Game.score)
	update_lives(Game.lives)

func update_score(s):
	score_label.text = "SCORE: " + str(s)

func update_lives(l):
	lives_label.text = "VIES: " + str(l)
