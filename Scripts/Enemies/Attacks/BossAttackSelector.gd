extends EnemyAttack

var availableAttacks : Array[BossAttack]
var lastAttack : Array[int] = [-1,-1]

func _ready() -> void:
	var children = get_children()
	for child in children:
		if(child is BossAttack):
			for i in range(0,child.weight):
				availableAttacks.append(child)
	#print(availableAttacks)

func ProcessAttack() -> void:
	var selectedAttack = randi() % availableAttacks.size()
	print("chose attack: "+str(selectedAttack))
	while(selectedAttack == lastAttack[0] && selectedAttack == lastAttack[1]):
		selectedAttack = randi() % availableAttacks.size()
		print("rerolled for attack: "+str(selectedAttack))
	lastAttack[1] = lastAttack[0]
	lastAttack[0] = selectedAttack
	availableAttacks[selectedAttack].ProcessAttack()
