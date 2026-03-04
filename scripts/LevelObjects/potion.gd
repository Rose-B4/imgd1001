class_name Potion
extends Area2D

func _ready() -> void:
	$Sprite2D.play("default")

func _on_body_entered(body: Node2D) -> void:
	if(body is PlayerController):
		# play a sound
		GM.PlaySound("uid://bb3wtb1koifyr")
		
		# create a particle effect
		const KEY_PARTICLE = preload("uid://brj67vo7jujwh")
		var particle : Node2D = KEY_PARTICLE.instantiate()
		particle.global_position = global_position
		get_parent().add_child(particle)
		
		#if (GM.PlayerCurrentHealth < 50):
		GM.PlayerCurrentHealth += ((GM.PlayerMaxHealth*.5) * GM.PlayerHealthMod)
		if(GM.PlayerCurrentHealth > (GM.PlayerMaxHealth * GM.PlayerHealthMod)):
			GM.PlayerCurrentHealth = (GM.PlayerMaxHealth * GM.PlayerHealthMod)
		
		# destroy the key
		queue_free()
