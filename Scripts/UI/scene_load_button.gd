extends TextureButton

@export var sceneLink = ""
@export var pressedSound = "uid://cum8qrp0a6l87"

func _on_button_pressed():
	if(sceneLink != ""):
		get_tree().change_scene_to_file(sceneLink)
		Audio.play_sound(pressedSound)
	else:
		print("Scene not set")
