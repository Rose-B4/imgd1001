extends "res://Scripts/UI/SceneLoadButton.gd"

enum sacrificeType{SPEED, HEALTH, DAMAGE, ATTACK}
@export var buttonType:sacrificeType = sacrificeType.SPEED

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sceneLink = GM.GamePath[GM.CurrentLevelIndex+1]
	super()

func _on_pressed():
	# speed
	if buttonType == sacrificeType.SPEED:
		GM.PlayerSpeedMod *= GM.SacrificePercent
	# health
	if buttonType == sacrificeType.HEALTH:
		GM.PlayerHealthMod *= GM.SacrificePercent
		if(GM.PlayerCurrentHealth > (GM.PlayerMaxHealth * GM.PlayerHealthMod)):
			GM.PlayerCurrentHealth = (GM.PlayerMaxHealth * GM.PlayerHealthMod)
	# damage
	if buttonType == sacrificeType.DAMAGE:
		GM.PlayerDamageMod *= GM.SacrificePercent
	# attackSpeed
	if buttonType == sacrificeType.ATTACK:
		GM.BulletSpeedMod *= GM.SacrificePercent
	
	GM.CurrentLevelIndex += 1
	
	#Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	#print(str(GM.CurrentLevelIndex))
	GM.PlaySound(pressedSound)
	get_parent().get_parent().visible = false
	await GM.Camera.finish_zoom()
	_on_button_pressed(false)
	#get_parent().get_parent().queue_free()
	if(GM.MusicSwaps.has(GM.CurrentLevelIndex)):
		MUSIC_PLAYER.addNextLayer()
