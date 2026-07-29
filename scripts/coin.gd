extends Area2D

func _on_body_entered(body):
	if body.name == "Player":
		Game.score += 50
		get_node("/root/World/HUD").update_score(Game.score)
		queue_free()
