extends Area2D

func _physics_process(delta: float) -> void:
	var enemiesInRange = get_overlapping_bodies()
	if(enemiesInRange.size() != 0):
		var targetEnemy = enemiesInRange[0]
		look_at(targetEnemy.global_position)


func shoot():
	const BULLET = preload("uid://b5ixw66oaedki")
	
	var newBullet = BULLET.instantiate();
	$Pivot/Pistol/ShootPoint.add_child(newBullet)
	newBullet.global_position = $Pivot/Pistol/ShootPoint.global_position
	newBullet.global_rotation = $Pivot/Pistol/ShootPoint.global_rotation


func _on_timer_timeout() -> void:
	shoot()
