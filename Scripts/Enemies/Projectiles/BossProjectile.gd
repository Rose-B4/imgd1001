extends EnemyProjectile

func _on_body_entered(body: Node2D) -> void:
	if(body is PlayerController):
		var player : PlayerController = body

		if(player.invincible):
			return
		player.take_damage(damage)
