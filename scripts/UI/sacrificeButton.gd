extends "res://Scripts/UI/SceneLoadButton.gd"

enum sacrificeType{SPEED, HEALTH, DAMAGE, ATTACK}
@export var buttonType:sacrificeType = sacrificeType.SPEED

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sceneLink = GM.Levels[GM.CurrentLevelIndex+1]

func _on_pressed():
	# speed
	if buttonType == sacrificeType.SPEED:
		GM.PlayerSpeedMod /= GM.SacrificePercent
	# health
	if buttonType == sacrificeType.HEALTH:
		GM.PlayerHealthMod /= GM.SacrificePercent
		if(GM.PlayerCurrentHealth > (GM.PlayerMaxHealth * GM.PlayerHealthMod)):
			GM.PlayerCurrentHealth = (GM.PlayerMaxHealth * GM.PlayerHealthMod)			
	# damage
	if buttonType == sacrificeType.DAMAGE:
		GM.PlayerDamageMod /= GM.SacrificePercent
	# attackSpeed
	if buttonType == sacrificeType.ATTACK:
		GM.BulletSpeedMod /= GM.SacrificePercent
	get_parent().queue_free()
	GM.CurrentLevelIndex += 1
	_on_button_pressed()
