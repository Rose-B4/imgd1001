extends EnemyMovement

func ProcessMovement(delta : float) -> void:
	var direction = parent.global_position.direction_to(GM.Player.global_position)
	parent.velocity = (direction * moveSpeed) * delta 
	pass
	
	
	
