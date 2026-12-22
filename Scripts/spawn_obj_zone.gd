extends Area2D

@onready var obstacle_var: Node2D = $Obstacle

var obstacle = preload("res://Scenes/obstacle.tscn")

func _ready() -> void:
	obstacle_var.generate()
	
func spawn_obst():
	var new_obst = obstacle.instantiate()
	
	new_obst.position = Vector2(0, 0)
	
	add_child(new_obst)
	
	new_obst.generate()
	print('newobst generated')
