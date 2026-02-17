extends "res://Scripts/UI/SceneLoadButton.gd"

enum sacrificeType{SPEED, HEALTH, DAMAGE, ATTACK}
@export var buttonType:sacrificeType = sacrificeType.SPEED

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sceneLink = GM.GameScene1

func _on_pressed():
	if buttonType == sacrificeType.SPEED:
		GM.PlayerSpeedMod /= GM.SacrificePercent
	if buttonType == sacrificeType.HEALTH:
		GM.PlayerHealthMod /= GM.SacrificePercent
	if buttonType == sacrificeType.DAMAGE:
		GM.PlayerDamageMod /= GM.SacrificePercent
	if buttonType == sacrificeType.ATTACK:
		GM.BulletSpeedMod /= GM.SacrificePercent
	get_parent().queue_free()
	_on_button_pressed()
