class_name MusicPlayer
extends Node

var musicLayers : Array[MusicTrack] = []
@export var audibleLayers : int = 1
@export var fadeSpeed : float = 10

func _ready() -> void:
	for child in get_children(): # get all children
		if(child is MusicTrack): # check if the child is an audio emitter
			musicLayers.append(child) # store the child to a list
			musicLayers[0].volume_db = -80 # mute the track
	updateNumLayers(audibleLayers) # set the volume of all of the children to the default state

func updateNumLayers(numLayers : int):
	if(numLayers > musicLayers.size() || numLayers < 0):
		printerr("Failed to update audio layers. Max layers: "+str(musicLayers.size()) +" Requested: "+str(numLayers))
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
