extends CharacterBody2D

@export var speed : float = 10000
@export var health : float = 3

#@onready var player:Node2D = 

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	#var direction = global_position.direction_to(player.global_position)
	move_and_slide()
	

func processPhysics(delta: float) -> void:
	pass

func takeDamage():
	health-=1
	
	if(health <= 0):
		const EXPLOSION = preload("uid://dhmhmrth6rdce")
		var newExplosion = EXPLOSION.instantiate()
		get_parent().add_child(newExplosion)
		newExplosion.global_position = global_position
		queue_free()
	
