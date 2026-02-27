class_name BossAttack

extends EnemyAttack

@export var endLag : float = 1
@export var weight : int = 1

func AttackFinished(restartAttackSelection : bool = true) -> void:
	if(restartAttackSelection):
		GM.Player.shake_screen(8)
		GM.PlaySound("uid://ducyp77evv0ue", -3.0)
	await get_tree().create_timer(endLag, false).timeout
	if(restartAttackSelection):
		%Attack.ProcessAttack()
