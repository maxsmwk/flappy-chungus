extends Node2D

@onready var spawn_obj_zone: Area2D = $spawn_obj_zone
@onready var obstacle: Node2D = $spawn_obj_zone/Obstacle

func _ready() -> void:
	pass # Replace with function body.




func _on_detect_obst_area_entered(area: Area2D) -> void:
	spawn_obj_zone.spawn_obst()
