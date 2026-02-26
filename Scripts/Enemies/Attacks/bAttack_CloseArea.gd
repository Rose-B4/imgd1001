extends BossAttack

@export var attackStartup = 2

func ProcessAttack() -> void:
	const ATTACK_OBJECT = preload("uid://du2hcreoom1l6") # scenes enemies projectiles bossdrumslam
	var attack : Node2D = ATTACK_OBJECT.instantiate()
	add_child(attack)
	attack.position = Vector2.ZERO
	
	await get_tree().create_timer(attackStartup, false).timeout
	
	attack.get_child(1).get_child(0).disabled = false
	attack.get_child(1).get_child(1).disabled = false
	attack.get_child(1).get_child(2).disabled = false
	attack.get_child(1).get_child(3).disabled = false
	attack.get_child(1).get_child(4).visible = true
	
	
	await AttackFinished()
	
	attack.queue_free()
