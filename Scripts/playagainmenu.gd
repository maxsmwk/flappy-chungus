extends StaticBody2D


@onready var playagainmenu: Node2D = $".."
@onready var game_loop: Node2D = $"../../game loop"
@onready var fancy_chungus: CharacterBody2D = $"../../game loop/fancy_chungus"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	playagainmenu.hide()
	input_pickable = true
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click"):
		playagainmenu.hide()
		game_loop.visible = true
