extends Node2D


func _ready() -> void:
	GM.Player = $Player


#func _input(event: InputEvent) -> void:
	#if event is InputEventMouseMotion:
		#GM.Player.global_position = event.position
