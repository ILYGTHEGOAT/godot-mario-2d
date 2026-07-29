extends StaticBody2D

@export var pipe_width = 48
@export var pipe_height = 48

func _ready():
	var shape = RectangleShape2D.new()
	shape.size = Vector2(pipe_width, pipe_height)
	$CollisionShape2D.shape = shape
	$Visual/Body.size = Vector2(pipe_width, pipe_height)
	$Visual/Body.position = Vector2(-pipe_width/2, -pipe_height/2)
	$Visual/Top.size = Vector2(pipe_width + 8, 20)
	$Visual/Top.position = Vector2(-(pipe_width + 8)/2, -pipe_height/2 - 20)
