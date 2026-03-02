extends Node

@onready var audioBus : int = AudioServer.get_bus_index("Master")

@export var closeOnEscape : bool = false

var timeAlive = 0

func _ready() -> void:
	print("HI")
	#Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if($Control/Buttons/Resume):
		$Control/Buttons/Resume.grab_focus()
		print("Resume")
	elif($Control/Buttons/Play):
		$Control/Buttons/Play.grab_focus()
		print("Play")
	elif($Control/Buttons/MainMenu):
		print("MainMenu")
		$Control/Buttons/MainMenu.grab_focus()


	
	if(%VolumeSlider):
		%VolumeSlider.value = db_to_linear(AudioServer.get_bus_volume_db(audioBus))
	
func _process(delta: float) -> void:
	timeAlive += delta
	if(Input.is_action_just_pressed("pause") && closeOnEscape && timeAlive > 0.1):
		_on_resume_pressed()

func _on_quit_pressed() -> void:
	GM.PlaySound("uid://cum8qrp0a6l87")

	get_tree().quit()

func _on_shader_toggle_pressed() -> void:
	CrtShaderOverlay.visible = !CrtShaderOverlay.visible
	
func _on_fullscreen_pressed() -> void:
	var mode = DisplayServer.WINDOW_MODE_FULLSCREEN if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_WINDOWED || DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MAXIMIZED else DisplayServer.WINDOW_MODE_WINDOWED 
	DisplayServer.window_set_mode(mode)


func _on_volume_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(audioBus, linear_to_db(value))
	pass # Replace with function body.


func _on_resume_pressed() -> void:
	get_tree().paused = false
	#Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	GM.PlaySound("uid://b7tbmbkf7w1lr")
	queue_free()
	
func resetGame() -> void:
	GM.PlayerHealthMod = 1
	GM.PlayerSpeedMod = 1
	GM.PlayerDamageMod = 1
	GM.BulletSpeedMod = 1
	GM.PlayerCurrentHealth = GM.PlayerMaxHealth
	MUSIC_PLAYER.updateNumLayers(1)
	GM.Enemies.clear()
	GM.CurrentLevelIndex = 0
