extends BossAttack

@export var attackStartup : float = 2
@export var numSlams = 1

func ProcessAttack() -> void:
	for i in range(0,numSlams):
		RunAttack(i)

func RunAttack(i) -> void:
	const ATTACK_OBJECT = preload("uid://kr2ar10e1ny8") # scenes enemies projectiles bossdrumslam
	var attack : Node2D = ATTACK_OBJECT.instantiate()
	add_child(attack)
	attack.position = Vector2.ZERO
	var playerOffset : float = atan2(GM.Player.global_position.y - global_position.y, GM.Player.global_position.x - global_position.x) * (180.0/PI)
	attack.rotation_degrees = ((360/numSlams)* i) + playerOffset
	
	attack.find_child("AnimationPlayer").play("AttackFadeIn", -1, 1/attackStartup)
	
	await get_tree().create_timer(attackStartup, false).timeout
	
	#GM.Player
	attack.get_child(1).get_child(0).disabled = false
	attack.get_child(1).get_child(1).visible = true
	
	GM.Player.shake_screen(8)
	
	await AttackFinished(i == 0)
	
	attack.queue_free()
