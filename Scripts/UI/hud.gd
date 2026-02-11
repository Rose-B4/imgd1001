extends Control




func _physics_process(delta: float) -> void:
	$MoveSpeed.text = "MoveSpeed:" + str(GM.PlayerSpeedMod)
	$Damage.text = "Damage:" + str(GM.PlayerDamageMod)
	$BulletSpeed.text = "BulletSpeed:" + str(GM.BulletSpeedMod)
	$MaxHealth.text = "MaxHealth:" + str(GM.PlayerHealthMod)
