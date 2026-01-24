extends Area2D

const SPEED = 1500
const RANGE = 1000

var distanceTraveled = 0

func _physics_process(delta: float) -> void:
	var direction = Vector2.RIGHT.rotated(rotation)
	position += (direction * SPEED) * delta
	distanceTraveled += (SPEED * delta)
	
	if(distanceTraveled > RANGE):
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if(body.has_method("takeDamage")):
		body.takeDamage()
	queue_free()
