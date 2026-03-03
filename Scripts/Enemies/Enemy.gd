class_name Enemy
extends CharacterBody2D



@export var maxHealth : float = 3
@onready var currentHealth : float = maxHealth
@export var contactDamage : float = 0
@export var canDropPotions : bool = true

@onready var movement:EnemyMovement = $Movement
@onready var attack:EnemyAttack = $Attack

var dealingContactDamage = false

func _ready() -> void:
	GM.Enemies.append(self)
	set_collision_layer_value(1, false)
	set_collision_layer_value(2, true)
	set_collision_mask_value(1, true)
	set_collision_mask_value(2, true)

func _physics_process(delta: float) -> void:
	movement.ProcessMovement(delta)
	move_and_slide()
	if(dealingContactDamage):
		GM.Player.take_damage(contactDamage)
	
	if(velocity == Vector2.ZERO):
		$Sprite2D.pause()
	elif (abs(velocity.x) > abs(velocity.y)):
		$Sprite2D.play("walk_side")
		$Sprite2D.flip_h = velocity.x < 0
	elif (abs(velocity.x) < abs(velocity.y)):
		if(velocity.y > 0):
			$Sprite2D.play("walk_front")
		else:
			$Sprite2D.play("walk_back")
			
	
func processAttack() -> void:
	attack.ProcessAttack()

func takeDamage(damage : float = 1):
	maxHealth-=damage
	modulate = Color(1.0, 0.0, 0.0)

	if(maxHealth <= 0):
		GM.RemoveEnemy(self)
		const PARTICLE = preload("res://Scenes/Particles/EnemyDeathParticle.tscn")
		var newParticle = PARTICLE.instantiate()
		get_parent().add_child(newParticle)
		newParticle.global_position = global_position
		queue_free()
		
		if(randi() % 10 == 0 && canDropPotions):
			const POTION = preload("uid://er4snc082fho")
			var newPotion = POTION.instantiate()
			get_parent().add_child(newPotion)
			newPotion.global_position = global_position
	await get_tree().create_timer(.2, false).timeout
	modulate = Color(1.0, 1.0, 1.0, 1.0)

func _on_contact_damage_hitbox_entered(body: Node2D) -> void:
	if(body is not PlayerController):
		return
	dealingContactDamage = true


func _on_contact_damage_hitbox_exited(body: Node2D) -> void:
	if(body is not PlayerController):
		return
	dealingContactDamage = false
