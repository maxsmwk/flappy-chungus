extends Area2D

@onready var obstacle: Node2D = $"../spawn_obj_zone/Obstacle"

func _on_area_entered(area: Area2D) -> void:
	obstacle.unloaded()
	area.queue_free()
