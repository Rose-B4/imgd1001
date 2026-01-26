extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	Audio.play_sound("res://TitleScreen/startButton.ogg")
	get_tree().change_scene_to_file("res://game.tscn")


func _on_credits_pressed() -> void:
	Audio.play_sound("res://TitleScreen/menuButton.ogg")
	const CREDITS_SCENE = preload("uid://dpe5ymmb1mtbu")
	var credits = CREDITS_SCENE.instantiate()
	add_child(credits)
	pass # Replace with function body.


func _on_version_history_pressed() -> void:
	Audio.play_sound("res://TitleScreen/menuButton.ogg")
	const VERSION_SCENE = preload("uid://bu6d13ldaaxp")
	var version = VERSION_SCENE.instantiate()
	add_child(version)
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	Audio.play_sound("res://TitleScreen/menuButton.ogg")

	get_tree().quit()
