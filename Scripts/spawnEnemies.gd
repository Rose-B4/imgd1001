extends Node2D

func spawnEnemy() -> void:
		%PathFollow2D.progress_ratio = randf()
		const ENEMY_SCENE = preload("uid://v45siqi72g4b")
		var newEnemy = ENEMY_SCENE.instantiate()
		add_child(newEnemy)
		newEnemy.global_position = %PathFollow2D.global_position
	


func _on_timer_timeout() -> void:
	spawnEnemy()


func _on_player_health_depleated() -> void:
	%GameOver.visible = true
	get_tree().paused = true
