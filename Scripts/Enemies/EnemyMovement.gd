class_name EnemyMovement

extends Node

@export var moveSpeed : float = 5

@onready var parent : Enemy = get_parent()

func ProcessMovement(delta : float) -> void:
	print("WARNING: No movement implemented on " + get_parent().name)
