extends BossAttack

@export var attackStartup = 2

func ProcessAttack() -> void:
	const ATTACK_OBJECT = preload("uid://x63d7p2n4s8y") # scenes enemies projectiles bossdrumslam
	var attack : Node2D = ATTACK_OBJECT.instantiate()
	add_child(attack)
	attack.position = Vector2.ZERO
	
	await get_tree().create_timer(attackStartup, false).timeout
	
	attack.get_child(1).get_child(0).disabled = false
	attack.get_child(1).get_child(1).visible = true
	
	
	await AttackFinished()
	
	attack.queue_free()
