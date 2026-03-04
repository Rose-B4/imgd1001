extends TextureButton


@export var sceneLink : String = ""
@export var pressedSound : String = "uid://cum8qrp0a6l87"
@export var hideCursorOnPress : bool = false

func _ready() -> void:
	await  get_tree().create_timer(0.1).timeout
	if(get_viewport().gui_get_focus_owner() == null):
		grab_focus()

func _on_button_pressed(playSFX : bool = true):
	get_tree().paused = false
	GM.Enemies.clear()
	#if(hideCursorOnPress):
		#Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	if(sceneLink != ""):
		if(sceneLink == "start"):
			sceneLink = GM.GamePath[0]
		get_tree().change_scene_to_file(sceneLink)
		if(playSFX):
			GM.PlaySound(pressedSound)
	else:
		printerr("Scene not set")
