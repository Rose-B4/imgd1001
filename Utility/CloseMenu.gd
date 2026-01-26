extends Node2D


func _on_button_pressed() -> void:
	Audio.play_sound("res://TitleScreen/menuButton.ogg")
	queue_free()
