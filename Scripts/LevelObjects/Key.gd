class_name Key
extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if(body is PlayerController):
		const KEY_PARTICLE = preload("uid://dsd7ayj7bvwig")
		var particle : Node2D = KEY_PARTICLE.instantiate()
		particle.global_position = global_position
		get_parent().add_child(particle)
		queue_free()
