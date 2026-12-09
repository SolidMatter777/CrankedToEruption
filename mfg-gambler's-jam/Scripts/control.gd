extends Control

@export var Play: Button
@export var Controls: Button
@export var Exit: Button
@export var ControlsList: VBoxContainer
@export var LoadingScreen: CanvasLayer
@export var MainMenuTheme: AudioStreamPlayer
var level1: String = "uid://b8qvhmlh5kcxv"

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_play_button_down() -> void:
	music_fade_out()
	AutoloadSceneManager.load_scene(level1)

func _on_exit_button_down() -> void:
	music_fade_out()
	LoadingScreen.show()
	LoadingScreen.animation.play("transition")
	await LoadingScreen.animation.animation_finished
	get_tree().quit()

func _on_controls_button_down() -> void:
	if ControlsList.visible == false:
		ControlsList.visible = true
	elif ControlsList.visible == true:
		ControlsList.visible = false
		
func music_fade_out() -> void:
	AutoloadMusicManager.music_fade_out(MainMenuTheme, 1.5)
	
