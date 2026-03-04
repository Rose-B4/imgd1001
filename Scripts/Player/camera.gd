extends Camera2D
class_name MainCamera

@export var randomStrength: float = 30.0
@export var shakeFade: float = 5.0
var rng = RandomNumberGenerator.new()
var shake_strength: float = 0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GM.Camera = self

func apply_shake(amount = randomStrength):
	shake_strength += amount

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if shake_strength > 0:
		shake_strength = move_toward(shake_strength,0,shakeFade * delta)
		
		offset = randomOffset()
	
func randomOffset() -> Vector2:
	return Vector2(rng.randf_range(-shake_strength, shake_strength),rng.randf_range(-shake_strength, shake_strength))

func tactical_zoom():
	get_tree().paused = true
	while(zoom.x < 20):
		zoom.x += 1
		zoom.y += 1
		await get_tree().create_timer(0.02).timeout
		
	#canMove = false
	await get_tree().create_timer(1.0).timeout
	const SACRIFICEUI = preload("res://Scenes/UI/Sacrifice.tscn")
	var sacrifice_instance = SACRIFICEUI.instantiate()
	GM.Player.get_parent().add_child(sacrifice_instance)
	
func finish_zoom():
	while(zoom.x < 199):
		zoom = zoom.slerp(Vector2.ONE * 200, 0.1)
		await get_tree().create_timer(0.02).timeout
	await get_tree().create_timer(0.05).timeout
		
func room_start_zoom():
	get_tree().paused = true
	while (zoom > Vector2.ONE * 2.9):
		zoom = zoom.slerp(Vector2.ONE * 2.8, 0.1)
		await get_tree().create_timer(0.02).timeout
	zoom = Vector2.ONE * 2.8
	get_tree().paused = false
