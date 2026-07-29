extends StaticBody2D

var used = false
@onready var coin_scene = preload("res://scenes/coin.tscn")

func _on_hit_area_body_entered(body):
	if body.name == "Player" and not used:
		if body.velocity.y < 0 and body.global_position.y > global_position.y:
			used = true
			$Visual/Block.color = Color(0.72, 0.53, 0.04, 1)
			$Visual/Label.text = ""
			Game.score += 100
			get_node("/root/World/HUD").update_score(Game.score)
			var coin = coin_scene.instantiate()
			coin.global_position = global_position + Vector2(0, -40)
			get_node("/root/World").add_child(coin)
			await get_tree().create_timer(0.4).timeout
			if is_instance_valid(coin):
				coin.queue_free()
