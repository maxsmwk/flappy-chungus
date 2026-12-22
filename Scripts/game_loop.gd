extends Node2D


@export var obstacle: PackedScene
@onready var killzone: Area2D = $killzone
@onready var timer: Timer = $Timer
@onready var score_label: Label = $score_label

var ground_level: float
var obst_array: Array
var score: int = 0

const VIEWPORT_HEIGHT = 800.0
const VIEWPORT_WIDTH = 1200
const OBST_DELAY = 150
const PIPE_RANGE = 200
const SPEED = 200

func _ready() -> void:
	timer.start()
	obst_array.clear()
	score = 0
	generate_obst()
	
func _process(delta: float) -> void:
	for obst in obst_array:
		obst.position.x -= SPEED * delta
	
func _on_timer_timeout() -> void:
	generate_obst()
	
func generate_obst():
	var new_obst = obstacle.instantiate()
	new_obst.hit.connect(chung_hit)
	new_obst.score.connect(chung_score)
	
	new_obst.position.x = VIEWPORT_WIDTH + OBST_DELAY
	new_obst.position.y = VIEWPORT_HEIGHT / 2 + randi_range(-PIPE_RANGE, PIPE_RANGE)
	add_child(new_obst)
	obst_array.append(new_obst)
	
func chung_hit():
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")
	
func chung_score():
	score += 1
