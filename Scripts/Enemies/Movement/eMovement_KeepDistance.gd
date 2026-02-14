extends EnemyMovement

@export var innerRing : float
@export var outerRing : float

func ProcessMovement(delta : float) -> void:
	var distanceToPlayer : float = (parent.global_position - GM.Player.global_position).length()
	var direction : Vector2 = parent.global_position.direction_to(GM.Player.global_position)
	
	# move towards player
	if(distanceToPlayer > outerRing):
		pass
	elif(distanceToPlayer < outerRing && distanceToPlayer > innerRing):
		direction = Vector2.ZERO
	elif(distanceToPlayer < innerRing):
		direction = -direction
	
	parent.velocity = (direction * moveSpeed) * delta 
