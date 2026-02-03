extends Node

#PLAYER CHARACTERISTICS
var PlayerHealth = 100.0
var PlayerSpeed = 10000
var PlayerDamage = 200
var BulletSpeed = 300


var Player : Node2D
func GetPlayer() -> Node2D:
	return Player
func SetPlayer(newPlayer:Node2D) -> void:
	Player = newPlayer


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
