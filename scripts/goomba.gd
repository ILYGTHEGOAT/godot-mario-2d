extends CharacterBody2D

const SPEED = 40
var direction = -1

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += 980 * delta

	velocity.x = direction * SPEED
	move_and_slide()

	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var normal = collision.get_normal()
		if abs(normal.x) > 0.5:
			direction *= -1
			break

func _on_hit_area_body_entered(body):
	if body.name == "Player":
		if body.velocity.y > 0 and body.global_position.y < global_position.y - 5:
			# Mario saute sur le Goomba
			body.velocity.y = -200
			Game.score += 100
			get_node("/root/World/HUD").update_score(Game.score)
			queue_free()
		else:
			body.die()
