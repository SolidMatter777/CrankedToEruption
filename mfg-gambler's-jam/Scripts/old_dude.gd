extends Node3D

@export var Sprite: Sprite3D
@export var Player: CharacterBody3D
@export var DialogueManager: CanvasLayer
@export var Audio: AudioStreamPlayer
@export var Uncle: Node3D
var CanTalk: bool = true

func _ready() -> void:
	Uncle.visible = false
	Uncle.use_collision = false

func _physics_process(delta: float) -> void:
	Sprite.look_at(Player.global_position, Vector3.UP)

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player") and CanTalk:
		Uncle.visible = true
		Uncle.use_collision = true
		CanTalk = false
		Player.Listen = true
		Audio.play()
		var first_lines: Array[String] = [
			"Hey son",
			"The volcano...",
			"It needs to erupt",
			"You need to crank it",
			"However...",
			"We don't have a volcanic crank",
			"The infamous Volcos always try to defend their volcano",
			"The Volcos must have a volcanic crank",
			"Son, go to our teleporter",
			"The teleporter key is at your Uncle's",
			"Find your Uncle, he is somwhere out there"
		]
		DialogueManager.StartDialogue(first_lines)
