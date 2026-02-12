class_name MusicPlayer
extends Node

var musicLayers : Array[MusicTrack] = []
@export var audibleLayers : int = 1
@export var fadeSpeed : float = 10

func _ready() -> void:
	for child in get_children():
		if(child is MusicTrack):
			musicLayers.append(child)
	updateNumLayers(audibleLayers)

func updateNumLayers(numLayers : int):
	if(numLayers > musicLayers.size()):
		printerr("Failed to update audio layers, too many layers requested. Max layers: "+str(musicLayers.size()) +" Requested: "+str(numLayers))
		return
	for i in range(0,numLayers):
		musicLayers[i].setVolume(0)
	for i in range(numLayers, musicLayers.size()):
		musicLayers[i].setVolume(-80)
	audibleLayers = numLayers

func addNextLayer():
	updateNumLayers(audibleLayers+1)

func removeTopLayer():
	updateNumLayers(audibleLayers-1)
