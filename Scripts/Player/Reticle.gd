extends Node2D

var tracker = 0
@export var rotationSpeed : float = 50

func _physics_process(_delta: float) -> void:
	global_position = get_global_mouse_position()
	
	rotation_degrees += (rotationSpeed * _delta)
	
	
