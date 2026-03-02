class_name Potion
extends Area2D

func _ready() -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if(body is PlayerController):
		# play a sound
		GM.PlaySound("uid://uu3anrrsrtn")
		
		# create a particle effect
		const KEY_PARTICLE = preload("uid://dsd7ayj7bvwig")
		var particle : Node2D = KEY_PARTICLE.instantiate()
		particle.global_position = global_position
		get_parent().add_child(particle)
		
		if (GM.PlayerCurrentHealth < 50):
			GM.PlayerCurrentHealth += (GM.PlayerMaxHealth*.5) * GM.PlayerHealthMod
		
		# destroy the key
		queue_free()
