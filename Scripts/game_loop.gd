extends Node2D


@onready var menu: Node2D = $"../menu"
@onready var game_loop: Node2D = $"."

func _ready() -> void:
	game_loop.hide()

func _process(delta: float) -> void:
	if menu.is_visible_in_tree() == false:
		game_loop.visible = true
