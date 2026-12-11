extends CanvasLayer

@export var DialogueBox: Control
@export var DialogueText: Label
@export var Music: AudioStreamPlayer
@onready var Player = get_parent().Player


var DialogueLines: Array[String] = []
var CurrentLineIndex: int = 0
var DialogueActive: bool = false

func _ready() -> void:
	DialogueBox.visible = false

func StartDialogue(Lines: Array[String]):
	get_tree().paused = true
	
	DialogueLines = Lines
	CurrentLineIndex = 0
	DialogueActive = true
	DialogueBox.visible = true
	
	DialogueText.text = DialogueLines[CurrentLineIndex]

func _input(event) ->  void:
	if not DialogueActive:
		return
	if event.is_action_pressed("jump"):
		ContinueDialogue()
	
func ContinueDialogue():
	if CurrentLineIndex < DialogueLines.size() - 1:
		CurrentLineIndex +=  1
		DialogueText.text = DialogueLines[CurrentLineIndex]
	else:
		get_tree().paused = false
		DialogueActive = false
		DialogueBox.visible = false
		if Music:
			Music.stop()
		if Player:
			Player.Listen = false
