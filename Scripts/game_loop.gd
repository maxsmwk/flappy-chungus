extends Node2D


@onready var menu: Node2D = $"../menu"
@onready var game_loop: Node2D = $"."
@onready var musicforplaying: AudioStreamPlayer2D = $musicforplaying
var music_check = false
func _ready() -> void:
	game_loop.hide()

func _process(delta: float) -> void:
	if menu.is_visible_in_tree() == false:
		game_loop.visible = true
		if music_check == false:
			musicforplaying.play()
			music_check = true
