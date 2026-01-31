extends CharacterBody2D

@export var speed : float = 10000
@export var maxHealth : float = 3
@export var dealContactDamage : bool = true

@onready var movement:EnemyMovement = %Movement
@onready var attack:EnemyAttack = %Attack

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	movement.ProcessMovement(0.0)
	move_and_slide()
	
func processAttack() -> void:
	attack.ProcessAttack()

func takeDamage(damage : float = 1):
	maxHealth-=damage
	
	if(maxHealth <= 0):
		const EXPLOSION = preload("uid://dhmhmrth6rdce")
		var newExplosion = EXPLOSION.instantiate()
		get_parent().add_child(newExplosion)
		newExplosion.global_position = global_position
		queue_free()
	
