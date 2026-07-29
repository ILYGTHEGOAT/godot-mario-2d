extends Node2D

@onready var player_scene = preload("res://scenes/player.tscn")
@onready var goomba_scene = preload("res://scenes/goomba.tscn")
@onready var coin_scene = preload("res://scenes/coin.tscn")
@onready var ground_scene = preload("res://scenes/ground.tscn")
@onready var brick_scene = preload("res://scenes/brick.tscn")
@onready var qblock_scene = preload("res://scenes/question_block.tscn")
@onready var pipe_scene = preload("res://scenes/pipe.tscn")

func _ready():
	Game.reset()
	build_level()

func build_level():
	# Ciel bleu Mario
	var bg = ColorRect.new()
	bg.color = Color(0.36, 0.58, 0.99, 1)
	bg.position = Vector2(-1000, -1000)
	bg.size = Vector2(4000, 4000)
	bg.z_index = -100
	add_child(bg)

	# Sol
	for i in range(50):
		var g = ground_scene.instantiate()
		g.position = Vector2(i * 32, 400)
		add_child(g)

	# Tuyaux verts
	add_pipe(300, 400, 48, 48)
	add_pipe(500, 400, 48, 48)
	add_pipe(700, 400, 48, 80)

	# Briques en l'air
	for i in range(5):
		add_brick(200 + i * 32, 250)

	# Blocs ?
	add_qblock(400, 200)
	add_qblock(432, 200)

	# Plateformes
	for i in range(3):
		add_brick(600 + i * 32, 300)
	for i in range(4):
		add_brick(900 + i * 32, 250)
	for i in range(2):
		add_brick(1100 + i * 32, 180)

	# Goombas
	add_goomba(350, 368)
	add_goomba(550, 368)
	add_goomba(850, 368)

	# Pièces
	for i in range(5):
		add_coin(210 + i * 32, 220)
	add_coin(630, 270)
	add_coin(950, 220)

	# Joueur
	var player = player_scene.instantiate()
	player.position = Vector2(100, 300)
	player.name = "Player"
	add_child(player)

	# HUD
	var hud = preload("res://scenes/hud.tscn").instantiate()
	hud.name = "HUD"
	add_child(hud)

	# Caméra qui suit
	var cam = Camera2D.new()
	cam.limit_top = 0
	cam.limit_left = 0
	cam.limit_bottom = 480
	cam.limit_right = 2000
	cam.position_smoothing_enabled = true
	player.add_child(cam)

func add_pipe(x, y, w, h):
	var p = pipe_scene.instantiate()
	p.position = Vector2(x, y)
	p.pipe_width = w
	p.pipe_height = h
	add_child(p)

func add_brick(x, y):
	var b = brick_scene.instantiate()
	b.position = Vector2(x, y)
	add_child(b)

func add_qblock(x, y):
	var q = qblock_scene.instantiate()
	q.position = Vector2(x, y)
	add_child(q)

func add_goomba(x, y):
	var g = goomba_scene.instantiate()
	g.position = Vector2(x, y)
	add_child(g)

func add_coin(x, y):
	var c = coin_scene.instantiate()
	c.position = Vector2(x, y)
	add_child(c)
