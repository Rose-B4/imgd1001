extends CanvasLayer




func _physics_process(delta: float) -> void:
	$Control/SpeedStat/Label.text = str(int(GM.PlayerSpeedMod * 100)) + "%"
	$Control/DamageStat/Label.text = str(int(GM.PlayerDamageMod * 100)) + "%"
	$Control/ATKSpeedStat/Label.text = str(int(GM.BulletSpeedMod * 100)) + "%"
	$Control/HealthStat/Label.text = str(int(GM.PlayerHealthMod * 100)) + "%"
	
	$Control/HealthBar.value = GM.PlayerCurrentHealth / (GM.PlayerMaxHealth * GM.PlayerHealthMod)
	$Control/HealthBar/Label.text = str(int(GM.PlayerCurrentHealth)) + "/" + str(int(GM.PlayerMaxHealth * GM.PlayerHealthMod))
	
