extends EnemyAttack

@export var projectileUID : String

func ProcessAttack() -> void:
	var projectile = load(projectileUID)
	var instance : Node2D = projectile.instantiate()
	get_parent().get_parent().add_child(instance)
	instance.global_position = get_parent().global_position
	instance.look_at(GM.Player.global_position)

	pass
	# instantiate new projectile
