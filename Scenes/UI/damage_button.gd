extends "res://scripts/UI/SceneLoadButton.gd"

enum sacrificeType{SPEED, HEALTH, DAMAGE, ATTACK}
@export var buttonType:sacrificeType = sacrificeType.DAMAGE

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
