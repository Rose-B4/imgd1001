class_name EnemyProjectile
extends Area2D

@export var speed : float = 1000
@export var secondsAlive : float = 5
@export var damage : float = 2

var velocity : Vector2

func _ready() -> void:
	await get_tree().create_timer(secondsAlive, false).timeout
	queue_free()

func _physics_process(delta: float) -> void:
	var direction = Vector2.RIGHT.rotated(rotation)
	velocity = direction * speed * delta
	global_position += velocity

func _on_body_entered(body: Node2D) -> void:
	if(body is not Enemy):
		queue_free()
	if(body is PlayerController):
		var player : PlayerController = body

		if(player.invincible):
			return
		player.take_damage(damage)
