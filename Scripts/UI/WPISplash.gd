extends Node

func _ready() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("uid://dq2e1hsdajhr5")
