class_name Key
extends Area2D

func _ready() -> void:
	$AnimationPlayer.play("keyLoad")

func _on_body_entered(body: Node2D) -> void:
	if(body is PlayerController):
		# play a sound
		GM.PlaySound("uid://uu3anrrsrtn", -3.0)
		
		# create a particle effect
		const KEY_PARTICLE = preload("uid://dsd7ayj7bvwig")
		var particle : Node2D = KEY_PARTICLE.instantiate()
		particle.global_position = global_position
		get_parent().add_child(particle)
		
		# unlock the door
		if(GM.ExitDoor):
			GM.ExitDoor.unlock()
		
		#show the key on the HUD
		GM.Hud.addKey()
		
		# destroy the key
		queue_free()
