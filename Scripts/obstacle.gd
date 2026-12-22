extends Area2D

signal hit
signal score

func _on_body_entered(body: Node2D) -> void:
	hit.emit()

	


func _on_scorearea_body_entered(body: Node2D) -> void:
	score.emit()
