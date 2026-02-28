class_name Door
extends Node2D

var locked : bool = true

func _ready() -> void:
	GM.ExitDoor = self

func unlock() -> void:
	locked = false
	$AnimatedSprite2D.visible = true
	$AnimatedSprite2D.play("default")
	
func _physics_process(_delta: float) -> void:
	# check if the player pressed the interact button
	if(!Input.is_action_just_pressed("interact")):
		return
	# check if the player is touching the door
	if(!$Area2D.overlaps_body(GM.Player)):
		return
	# check if the door is locked
	if(locked):
		print("interacted with a locked door")
		# play locked animation
		# play locked sound
		return
	GM.Player.tactical_zoom()
	#Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	# instantate sacrifice menu
