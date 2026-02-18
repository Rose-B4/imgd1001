extends Node2D

@export var damage : float = 5
var dealingDamage : bool = false 

func _physics_process(_delta: float) -> void:
	if(dealingDamage):
		GM.Player.take_damage(damage)


func _on_body_entered(body: Node2D) -> void:
	if(body is not PlayerController):
		return
	dealingDamage = true
		


func _on_body_exited(body: Node2D) -> void:
	if(body is not PlayerController):
		return
	dealingDamage = false
