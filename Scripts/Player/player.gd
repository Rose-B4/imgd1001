class_name PlayerController

extends CharacterBody2D

signal healthDepleated

#Replace all with references to game manager values
#GM.PlayerSpeedMod
#GM.PlayerHealthMod
#GM.PlayerDamageMod

@export var speed = 10000
@export var maxHealth = 100.0
@export var damage = 200
@onready var currentHealth = maxHealth

var invincible = false

func _ready() -> void:
	GM.Player = self

# fixed update
func _physics_process(delta: float):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = (direction * speed * GM.PlayerSpeedMod) * delta
	move_and_slide()
	
	if(velocity.length() > 0):
		$PlayerSprite.play("walk_animation");
	else:
		$PlayerSprite.pause()
	
func take_damage(damage_taken: float):
	if invincible:
		return
		
	if(damage_taken == 0):
		return
	
	invincible = true
	currentHealth -= damage_taken
	await get_tree().create_timer(1.0).timeout
	invincible = false
		
	
	if(currentHealth <= 0):
		healthDepleated.emit()
	
