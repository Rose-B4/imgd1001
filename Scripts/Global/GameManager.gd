class_name GameManager
extends Node

#PLAYER CHARACTERISTICS
var PlayerHealthMod: float = 1.0
var PlayerSpeedMod: float = 1.0
var PlayerDamageMod: float = 1.0
var BulletSpeedMod: float = 1.0

@export var PlayerMaxHealth : float = 100
@onready var PlayerCurrentHealth : float = PlayerMaxHealth

var SacrificePercent: float = 1.5

# GAME SCENES

var Levels : Array[String] = [
	"res://Scenes/Levels/Level0-Dummy.tscn", # level 0 - dummy
	"res://Scenes/Levels/Level2-IntroCharger.tscn", # level 2 - intro charger
	"res://Scenes/Levels/Level3-IntroShooter.tscn", # level 3 - intro shooter
	"res://Scenes/Levels/Level4-SkullTomb.tscn", # level 4 - skull tomb
	"res://Scenes/Levels/Level5-Pyramid.tscn", # level 5 - pyramid
	"res://Scenes/Levels/BossArena.tscn" # boss fight
]
@onready var MusicSwaps : Array[int] = [
	1,
	3,
	Levels.size() - 1
]
var CurrentLevelIndex : int = 0

# GAME OBJECTS
var Player : PlayerController
var Hud : HUD
var Reticle : CanvasLayer
var Enemies : Array[Enemy] = []
var ExitDoor : Door

func _ready() -> void:
	var reticleScene = preload("uid://coc7hs1qlq1oc") #res/Scenes/Player/Reticle.tscn
	Reticle = reticleScene.instantiate()
	add_child(Reticle)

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
