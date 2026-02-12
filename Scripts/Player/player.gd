class_name PlayerController

extends CharacterBody2D

signal healthDepleated

const SACRIFICEUI = preload("res://Scenes/UI/Sacrifice.tscn")

#Replace all with references to game manager values
#GM.PlayerSpeedMod
#GM.PlayerHealthMod
#GM.PlayerDamageMod

@export var speed = 10000
@export var maxHealth = 100.0
#@export var damage = 200
@onready var currentHealth = maxHealth

var invincible = false

var canMove = true

func _ready() -> void:
	GM.Player = self

# fixed update
func _physics_process(delta: float):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = (direction * speed * GM.PlayerSpeedMod) * delta
	if canMove == true:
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
	GM.PlaySound("uid://cc6d7wsgujlsi")
	await get_tree().create_timer(1.0).timeout
	invincible = false
		
	
	if(currentHealth <= 0):
		healthDepleated.emit()
		
func tactical_zoom():
	for i in range(15):
		$Camera2D.zoom.x += 1
		$Camera2D.zoom.y += 1
		await get_tree().create_timer(0.02).timeout
		
	canMove = false
	await get_tree().create_timer(1.0).timeout
	var sacrifice_instance = SACRIFICEUI.instantiate()
	get_tree().root.add_child(sacrifice_instance)
	sacrifice_instance.global_position = global_position
	
	#for i in range(15):
		#$Camera2D.zoom.x -= 1
		#$Camera2D.zoom.y -= 1
		#await get_tree().create_timer(0.02).timeout
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("sacrifice"):
		tactical_zoom()
	

	

	
