extends ColorRect

func _ready() -> void:
	visible = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body is not PlayerController):
		return
	visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if(body is not PlayerController):
		return
	visible = false
