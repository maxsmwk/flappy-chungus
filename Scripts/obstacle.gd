extends Area2D

signal hit
signal score

const SPEED = 250

func _process(delta: float) -> void:
	if is_instance_valid(self):
		self.position.x -= SPEED * delta

func _on_body_entered(body: Node2D) -> void:
	hit.emit()


func _on_scorearea_body_entered(body: Node2D) -> void:
	score.emit()
