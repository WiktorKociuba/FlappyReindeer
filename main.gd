extends Node2D

const iciclesScene = preload("res://icicles.tscn")
const SPACING = 450.0
const SPAWN_AHEAD = 1500.0
const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0
var next_icicle_x = 900.0
var icicleList = []

var score = 0
var game_over = false
var can_restart = false


@onready var player = $Player
@onready var borders = $Borders
@onready var score_label = $UI/ScoreLabel
@onready var message_label = $UI/MessageLabel

func _read() -> void:
	pass

func _process(delta: float) -> void:
	borders.position.x = player.position.x
	while next_icicle_x < player.position.x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += SPACING
		if icicleList.size() > 0 and icicleList[0].position.x < player.position.x - 1000.0:
			icicleList.pop_front().queue_free()

func spawn_icicles(x:float) -> void:
	var icicles = iciclesScene.instantiate()
	icicles.position = Vector2(x, randf_range(GAP_Y_MIN,GAP_Y_MAX))
	icicles.scored.connect(_on_scored)
	add_child(icicles)
	icicleList.append(icicles)

func _on_scored() -> void:
	score += 1
	score_label.text = str(score)
