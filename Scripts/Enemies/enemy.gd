extends CharacterBody2D

@export var speed : float = 10000
@export var maxHealth : float = 3
@export var dealContactDamage : bool = true

@onready var player:Node2D

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	processMovement(delta)
	processAttack()
	move_and_slide()
	

func processMovement(delta: float) -> void:
	#var direction = global_position.direction_to(player.global_position)
	print("No movement implemented on "+ name)
	
func processAttack() -> void:
	print("No attack implemented on "+ name)

func takeDamage(damage : float = 1):
	maxHealth-=damage
	
	if(maxHealth <= 0):
		const EXPLOSION = preload("uid://dhmhmrth6rdce")
		var newExplosion = EXPLOSION.instantiate()
		get_parent().add_child(newExplosion)
		newExplosion.global_position = global_position
		queue_free()
	
