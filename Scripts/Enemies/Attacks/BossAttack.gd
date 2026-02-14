class_name BossAttack

extends EnemyAttack

@export var endLag : float = 1

func AttackFinished() -> void:
	await get_tree().create_timer(endLag).timeout
	%Attack.ProcessAttack()
