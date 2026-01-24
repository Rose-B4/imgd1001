extends CharacterBody2D

const speed = 10000
var health = 3

@onready var player:Node2D = get_node("/root/Game/Player")

func _ready() -> void:
	$Slime.play_walk()

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	velocity = (direction * speed) * delta
	move_and_slide()
	


func takeDamage():
	health-=1
	$Slime.play_hurt()
	
	if(health <= 0):
		const EXPLOSION = preload("uid://dhmhmrth6rdce")
		var newExplosion = EXPLOSION.instantiate()
		get_parent().add_child(newExplosion)
		newExplosion.global_position = global_position
		queue_free()
	
