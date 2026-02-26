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

# fixed update
func _physics_process(delta: float):
	if(Input.is_action_just_pressed("pause")):
		GM.PlaySound("uid://cum8qrp0a6l87")
		get_tree().paused = !get_tree().paused
		const PAUSE_MENU = preload("res://Scenes/UI/PauseMenu.tscn")
		var menu = PAUSE_MENU.instantiate()
		add_child(menu)
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = (direction * speed * GM.PlayerSpeedMod) * delta
	if canMove == true:
		move_and_slide()
	
	if(velocity.length() > 0 && canMove):
		$PlayerSprite.play("walk_animation");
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
	GM.PlaySound("uid://cc6d7wsgujlsi")
	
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
	while($Camera.zoom.x < 20):
		$Camera.zoom.x += 1
		$Camera.zoom.y += 1
		await get_tree().create_timer(0.02, false).timeout
		
	canMove = false
	await get_tree().create_timer(1.0, false).timeout
	var sacrifice_instance = SACRIFICEUI.instantiate()
	get_tree().root.add_child(sacrifice_instance)
	
	#for i in range(15):
		#$Camera2D.zoom.x -= 1
		#$Camera2D.zoom.y -= 1
		#await get_tree().create_timer(0.02).timeout
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("sacrifice"):
		tactical_zoom()
