class_name BossController

extends Enemy

func _ready() -> void:
	super()
	await get_tree().create_timer(3.0).timeout
	%Attack.ProcessAttack()
