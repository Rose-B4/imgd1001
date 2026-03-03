class_name BossController

extends Enemy

func _ready() -> void:
	super()
	set_collision_layer_value(1, false)
	set_collision_layer_value(2, true)
	set_collision_mask_value(1, false)
	set_collision_mask_value(2, true)
	$Sprite2D.play("default")
	await get_tree().create_timer(4.0, false).timeout
	%Attack.ProcessAttack()
	
func _physics_process(_delta: float) -> void:
	pass

func takeDamage(damage : float = 1):
	maxHealth-=damage
	modulate = Color(1.0, 0.0, 0.0)
	if(maxHealth <= 0):
		#GM.RemoveEnemy(self)
		const PARTICLE = preload("uid://nbbkbgjpjxbb")
		var newParticle = PARTICLE.instantiate()
		get_parent().add_child(newParticle)
		newParticle.global_position = global_position
		GM.Player.shake_screen(20)
		GM.Victory()
		
		queue_free()
	await get_tree().create_timer(.2, false).timeout
	modulate = Color(1.0, 1.0, 1.0, 1.0)
