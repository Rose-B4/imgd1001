class_name GameManager
extends Node

#PLAYER CHARACTERISTICS
var PlayerHealthMod: float = 1.0
var PlayerSpeedMod: float = 1.0
var PlayerDamageMod: float = 1.0
var BulletSpeedMod: float = 1.0

@export var PlayerMaxHealth : float = 100
@onready var PlayerCurrentHealth : float = PlayerMaxHealth

@export var SacrificePercent: float = 0.75

# GAME SCENES

var Levels : Array[String] = [
	########### OPENING SEQUENCE ###########
	"res://Scenes/Levels/GamePath/Level0-Tuitorial.tscn", # opening tutorial
	"res://Scenes/Levels/Level0-Dummy.tscn", # training dummy
	"res://Scenes/Levels/GamePath/Level1-Turrets.tscn", # turret demo
	"res://Scenes/Levels/Level2-IntroCharger.tscn", # charger demo
	"res://Scenes/Levels/Level3-IntroShooter.tscn", # shooter demo
	########### GENERAL LEVELS ###########
	"res://Scenes/Levels/Level4-SkullTomb.tscn", # skull tomb
	"res://Scenes/Levels/Level5-Pyramid.tscn", # pyramid
	"res://Scenes/Levels/GamePath/Level-Oasis.tscn", # oasis (ungodly amount of turrets)
	"res://Scenes/Levels/Level-Flask.tscn", # upside down flask
	"res://Scenes/Levels/Level-HShape.tscn", # H shape
	"res://Scenes/Levels/Level-Spiral.tscn", # spiral
	"res://Scenes/Levels/Level-WideFace.tscn", # wide face (geomatry dash)
	########### BOSS FIGHT ###########
	"res://Scenes/Levels/BossArena.tscn" # boss fight
]
@onready var MusicSwaps : Array[int] = [
	2,
	Levels.size() / 2,
	Levels.size() - 1
]
var CurrentLevelIndex : int = 0

# GAME OBJECTS
var Player : PlayerController
var Camera : MainCamera
var Hud : HUD
var Reticle : CanvasLayer
var Enemies : Array[Enemy] = []
var ExitDoor : Door

func _ready() -> void:
	var reticleScene = preload("uid://coc7hs1qlq1oc") #res/Scenes/Player/Reticle.tscn
	Reticle = reticleScene.instantiate()
	add_child(Reticle)
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

# called by enemies whenever they die. removes the enemy from the array of enemies
# and instantiates a key if there are no enemies left in the room
func RemoveEnemy(enemy : Enemy) -> bool:
	Enemies.remove_at(Enemies.find(enemy))
	if(Enemies.size() == 0):
		const KEY_SCENE = preload("uid://dnelr7g3e0fwn")
		var key : Node2D = KEY_SCENE.instantiate()
		Player.get_parent().add_child(key)
		key.global_position = enemy.global_position
		return true
	return false

func Victory() -> void:
	await get_tree().create_timer(1.5, false).timeout
	get_tree().paused = true
	const VICTORYSCREEN = preload("uid://rhhtb8jgg7wh")
	var victoryScreen = VICTORYSCREEN.instantiate()
	GM.Player.add_child(victoryScreen)


func PlaySound(sound: String, volume_db:=0.0, pitch_scale:=1.0, max_polyphony:=1, bus:="Master"):
	# instantiate the audio emitter
	var soundinstance = AudioStreamPlayer.new()
	add_child(soundinstance)
	# set the parameters of the audio emitter
	soundinstance.stream = load(sound)
	soundinstance.bus = bus
	soundinstance.volume_db = volume_db
	soundinstance.pitch_scale = pitch_scale
	soundinstance.max_polyphony = max_polyphony
	# play the sound
	soundinstance.play()
	await soundinstance.finished
	soundinstance.queue_free()
