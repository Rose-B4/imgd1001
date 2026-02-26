class_name BossAttack

extends EnemyAttack

@export var endLag : float = 1
@export var weight : int = 1

func AttackFinished(restartAttackSelection : bool = true) -> void:
	await get_tree().create_timer(endLag, false).timeout
	if(restartAttackSelection):
		%Attack.ProcessAttack()
