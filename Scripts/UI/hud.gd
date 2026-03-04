class_name HUD
extends CanvasLayer

func _ready() -> void:
	GM.Hud = self


func _physics_process(_delta: float) -> void:
	$Control/SpeedStat/Label.text = str(int(GM.PlayerSpeedMod * 100)) + "%"
	$Control/DamageStat/Label.text = str(int(GM.PlayerDamageMod * 100)) + "%"
	$Control/ATKSpeedStat/Label.text = str(int(GM.BulletSpeedMod * 100)) + "%"
	$Control/HealthStat/Label.text = str(int(GM.PlayerHealthMod * 100)) + "%"
	
	$Control/HealthBar.value = GM.PlayerCurrentHealth / (GM.PlayerMaxHealth * GM.PlayerHealthMod)
	$Control/HealthBar/Label.text = str(int(GM.PlayerCurrentHealth)) + "/" + str(int(GM.PlayerMaxHealth * GM.PlayerHealthMod))
	
func addKey() -> void:
	const KEY = preload("res://Scenes/LevelObjects/Key.tscn")
	var key : Node2D = KEY.instantiate()
	key.global_scale = Vector2.ONE * 6
	%KeyContainer.add_child(key)
	key.global_position = %KeyContainer.global_position
