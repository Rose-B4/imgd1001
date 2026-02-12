extends CanvasLayer




func _physics_process(delta: float) -> void:
	$StatContainer/MoveSpeed.text = "MoveSpeed:" + str(GM.PlayerSpeedMod)
	$StatContainer/Damage.text = "Damage:" + str(GM.PlayerDamageMod)
	$StatContainer/BulletSpeed.text = "BulletSpeed:" + str(GM.BulletSpeedMod)
	$StatContainer/MaxHealth.text = "MaxHealth:" + str(GM.PlayerHealthMod)
	
	$ProgressBar.value = GM.Player.currentHealth / (GM.Player.maxHealth - GM.PlayerHealthMod)
