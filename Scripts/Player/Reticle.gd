extends CanvasLayer

var tracker = 0
@export var rotationSpeed : float = 50

func _physics_process(_delta: float) -> void:
	$Sprite2D.global_position = $Sprite2D.get_global_mouse_position()
	
	$Sprite2D.rotation_degrees += (rotationSpeed * _delta)
	
	
