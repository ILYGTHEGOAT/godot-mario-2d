extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -350.0
const GRAVITY = 980.0

var is_dead = false

@onready var visual = $Visual

func _physics_process(delta):
	if is_dead:
		velocity.y += GRAVITY * delta
		move_and_slide()
		if position.y > 600:
			respawn()
		return

	# Gravité
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Saut (Espace ou Haut)
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Mouvement latéral
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		visual.scale.x = direction
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func die():
	if is_dead:
		return
	is_dead = true
	Game.lives -= 1
	get_node("/root/World/HUD").update_lives(Game.lives)
	velocity.y = -200
	$CollisionShape2D.set_deferred("disabled", true)
	if Game.lives <= 0:
		await get_tree().create_timer(1.5).timeout
		get_tree().reload_current_scene()

func respawn():
	if Game.lives <= 0:
		get_tree().reload_current_scene()
	else:
		position = Vector2(100, 300)
		is_dead = false
		$CollisionShape2D.set_deferred("disabled", false)
		velocity = Vector2.ZERO
