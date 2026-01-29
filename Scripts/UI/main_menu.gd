extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	Audio.play_sound("uid://b7tbmbkf7w1lr")
	get_tree().change_scene_to_file("uid://b3u84076due2")


func _on_credits_pressed() -> void:
	Audio.play_sound("uid://cum8qrp0a6l87")
	const CREDITS_SCENE = preload("uid://dbd85fcutlkim")
	var credits = CREDITS_SCENE.instantiate()
	add_child(credits)
	pass # Replace with function body.


func _on_version_history_pressed() -> void:
	Audio.play_sound("uid://cum8qrp0a6l87")
	const VERSION_SCENE = preload("uid://k6ymoihod1g3")
	var version = VERSION_SCENE.instantiate()
	add_child(version)
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	Audio.play_sound("uid://cum8qrp0a6l87")

	get_tree().quit()
