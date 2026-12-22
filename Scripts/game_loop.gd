extends Node2D


@export var obstacle: PackedScene
@onready var killzone: Area2D = $killzone
@onready var timer: Timer = $Timer

var ground_level: float
var obst_array: Array

const VIEWPORT_HEIGHT = 800.0
const VIEWPORT_WIDTH = 1200
const OBST_DELAY = 150
const PIPE_RANGE = 200
const SPEED = 200

func _ready() -> void:
	timer.start()
	generate_obst()
	
func _process(delta: float) -> void:
	for obst in obst_array:
		obst.position.x -= SPEED * delta
	
func _on_timer_timeout() -> void:
	generate_obst()
	
func generate_obst():
	var new_obst = obstacle.instantiate()
	print(new_obst.get_script())
	add_child(new_obst)
	obst_array.append(new_obst)
	new_obst.generate()
	
	new_obst.position.x = 400
	new_obst.position.y = VIEWPORT_HEIGHT / 2 + randi_range(-PIPE_RANGE, PIPE_RANGE)
	print(new_obst.position.x)
	print(new_obst.position.y)

	
