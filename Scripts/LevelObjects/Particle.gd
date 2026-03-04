extends GPUParticles2D



func _on_timer_timeout() -> void:
	emitting = false
	await get_tree().create_timer(lifetime, false).timeout
	queue_free()
