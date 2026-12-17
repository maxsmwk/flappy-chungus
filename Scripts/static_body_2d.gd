extends StaticBody2D


@onready var menu: Node2D = $".."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	input_pickable = true
	



func _on_mouse_entered() -> void:
	while input_pickable:
		if Input.is_action_just_pressed("click"):
			print('click')
