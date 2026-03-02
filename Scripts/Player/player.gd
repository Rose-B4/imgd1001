class_name PlayerController

extends CharacterBody2D

signal healthDepleated

const SACRIFICEUI = preload("res://Scenes/UI/Sacrifice.tscn")
const BLOOD_PARTICLE = preload("res://Scenes/Particles/BloodParticle.tscn")

#Replace all with references to game manager values
#GM.PlayerSpeedMod
#GM.PlayerHealthMod
#GM.PlayerDamageMod

@export var speed = 10000

var invincible = false

var canMove = true

func _ready() -> void:
	GM.Player = self
	%Camera.room_start_zoom()

# fixed update
func _physics_process(delta: float):
	if(Input.is_action_just_pressed("pause")):
		GM.PlaySound("uid://cum8qrp0a6l87")
		get_tree().paused = !get_tree().paused
		const PAUSE_MENU = preload("res://Scenes/UI/PauseMenu.tscn")
		var menu = PAUSE_MENU.instantiate()
		add_child(menu)
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed * GM.PlayerSpeedMod * delta
	if canMove == true:
		move_and_slide()
	
	if(velocity.length() > 0 && canMove && abs(velocity.x) > abs(velocity.y)):
		$PlayerSprite.play("walk_side");
		$PlayerSprite.flip_h = velocity.x < 0
	elif (velocity.length() > 0 && canMove && abs(velocity.x) <= abs(velocity.y)):
		if(velocity.y > 0):
			$PlayerSprite.play("walk_front")
		elif(velocity.y < 0):
			$PlayerSprite.play("walk_back")
	else:
		$PlayerSprite.pause()
	
func take_damage(damage_taken: float):
	if invincible:
		return
		
	if(damage_taken == 0):
		return
	
	invincible = true
	$Camera.apply_shake()
	$PlayerSprite.modulate = Color(1.0, 0.0, 0.0)
	var bloodParticle : Node2D = BLOOD_PARTICLE.instantiate()
	bloodParticle.global_position = global_position
	get_parent().add_child(bloodParticle)

	GM.PlayerCurrentHealth -= damage_taken
	if(GM.PlayerCurrentHealth > 0 && GM.PlayerCurrentHealth < 1):
		GM.PlayerCurrentHealth = 1
	GM.PlaySound("uid://cc6d7wsgujlsi",3)
	
	await get_tree().process_frame
	
	if(GM.PlayerCurrentHealth <= 0):
		const GAMEOVER_SCREEN = preload("res://Scenes/UI/GameOver.tscn")
		var gameOver = GAMEOVER_SCREEN.instantiate()
		get_parent().add_child(gameOver)
		get_tree().paused = true
		$PlayerSprite.visible = false
		healthDepleated.emit()
	
	await get_tree().create_timer(1.0, false).timeout
	invincible = false
	$PlayerSprite.modulate = Color(1.0, 1.0, 1.0, 1.0)
		
	
func shake_screen(amount = %Camera.randomStrength):
	%Camera.apply_shake(amount)
	
func tactical_zoom():
	%Camera.tactical_zoom()
