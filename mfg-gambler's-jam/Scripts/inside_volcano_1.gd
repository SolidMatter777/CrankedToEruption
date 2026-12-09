extends Node3D

@export var Player: CharacterBody3D
@export var InsideVolcano1FirstArea: AudioStreamPlayer

func _ready() -> void:
	AutoloadMusicManager.music_fade_in(InsideVolcano1FirstArea, 1.5)
	
