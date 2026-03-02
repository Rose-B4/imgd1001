extends Node

@onready var audioBus : int = AudioServer.get_bus_index("Master")

func _ready() -> void:
	#Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if(%VolumeSlider):
		%VolumeSlider.value = db_to_linear(AudioServer.get_bus_volume_db(audioBus))
	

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
