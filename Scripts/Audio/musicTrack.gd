class_name MusicTrack

extends AudioStreamPlayer2D

@onready var parent : MusicPlayer = get_parent()

func setVolume(targetDB : float):
	if(targetDB > 0):
		printerr("Cannot change audio level to value greater than 0! Requested: " + str(targetDB))
		return
	while(volume_db != targetDB):
		volume_db = move_toward(volume_db, targetDB, parent.fadeSpeed)
		await get_tree().create_timer(0.05).timeout
