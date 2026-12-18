extends Node2D

func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_play_pressed() -> void:
	print('clicked')
	get_tree().change_scene_to_file('res://Scenes/game_loop.tscn')
	queue_free()
