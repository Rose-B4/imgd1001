class_name PlayerController

extends CharacterBody2D

signal healthDepleated

#Replace all with references to game manager values
var speed = 25000
var health = 100.0
var damage = 200

var invincible = false

# fixed update
func _physics_process(delta: float):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = (direction * speed) * delta
	move_and_slide()
	
	#if(velocity.length() > 0):
		#$HappyBoo.play_walk_animation();
	#else:
		#$HappyBoo.play_idle_animation();
	
func take_damage(damage_taken: float):
	if invincible:
		return
		
	invincible = true
	health -= damage_taken
	await get_tree().create_timer(1.0).timeout
	invincible = false
		
	
	if(health <= 0):
		healthDepleated.emit()
	
