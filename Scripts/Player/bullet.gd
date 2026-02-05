extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

#GM.BulletSpeedMod
@export var speed = 300


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += transform.x * speed * GM.BulletSpeedMod * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	
