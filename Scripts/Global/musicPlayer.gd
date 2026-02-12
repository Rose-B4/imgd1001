extends Node

var musicLayers : Array[AudioStreamPlayer] = []
var audibleLayers : int = 0

func _ready() -> void:
	for child in get_children():
		if(child is AudioStreamPlayer):
			musicLayers.append(child)

func updateNumLayers(numLayers : int):
	for i in range(0,numLayers):
		musicLayers[i].volume_db = 0.0
