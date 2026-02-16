extends Node2D

var tracker = 0

func _physics_process(_delta: float) -> void:
	global_position = get_global_mouse_position()
	
	rotation_degrees += 0.5
	
	
