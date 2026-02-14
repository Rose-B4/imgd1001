extends EnemyAttack

var availableAttacks : Array[BossAttack]

func _ready() -> void:
	var children = get_children()
	for child in children:
		if(child is BossAttack):
			availableAttacks.append(child)

func ProcessAttack() -> void:
	var selectedAttack = randi() % availableAttacks.size()
	availableAttacks[selectedAttack].ProcessAttack()
