extends Node2D

@export var obstacle: PackedScene
@onready var killzone: Area2D = $killzone
var ground_level: int = screen_size[0]
var screen_size

const VIEWPORT_HEIGHT = 800

func _ready() -> void:
	screen_size = get_window().size
	ground_level = killzone.shape.get_
	
func _on_timer_timeout() -> void:
	generate_obst()
	
func generate_obst():
	var new_obst = obstacle.instantiate()
	
	new_obst.position = Vector2(0, 0)
	
	add_child(new_obst)
	
	new_obst.generate()
	print('newobst generated')
