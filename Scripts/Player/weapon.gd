extends Node2D

#@onready var gunbarrel: Marker2D = $gunbarrel
@export var attackCooldown : float = 0.2
var canShoot : bool = true

const BULLET = preload("res://Scenes/Player/bullet.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	rotation_degrees = wrap(rotation_degrees, 0, 360)
	#if rotation_degrees > 90 and rotation_degrees < 270:
		#scale.y = -1dsaw
	#else:
		#scale.y = 1
	if(Input.is_action_pressed("shoot") && canShoot):
		shoot()

func shoot():
	if(!GM.Player.canMove):
		return
	var bullet_instance = BULLET.instantiate()
	get_parent().get_parent().add_child(bullet_instance)
	bullet_instance.global_position = global_position
	bullet_instance.rotation = rotation
	GM.PlaySound("uid://cspt1w6718fwi")
	canShoot = false
	GM.Player.shake_screen(1.5)
	await get_tree().create_timer(attackCooldown / GM.BulletSpeedMod, false).timeout
	canShoot = true
