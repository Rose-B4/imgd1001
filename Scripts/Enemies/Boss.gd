class_name BossController

extends Enemy

func _ready() -> void:
	super()
	set_collision_layer_value(1, false)
	set_collision_layer_value(2, true)
	set_collision_mask_value(1, false)
	set_collision_mask_value(2, true)
	await get_tree().create_timer(3.0, false).timeout
	%Attack.ProcessAttack()
