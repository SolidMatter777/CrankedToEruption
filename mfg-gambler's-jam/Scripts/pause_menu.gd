extends Control

@export var Player: CharacterBody3D
@export var ControlsList: VBoxContainer
@export var Crosshair: TextureRect
@export var LoadingScreen: CanvasLayer
@export var InsideVolcano1FirstArea: AudioStreamPlayer
var Level1: String = "uid://b8qvhmlh5kcxv"
var MainMenu: String = "uid://bk56r1qdjr06r"



#func _process(delta: float) -> void:
	#if self.visible == true:
		#Crosshair.visible = false
	#else:
		#Crosshair.visible = true


func _on_exit_button_down() -> void:
	#LoadingScreen.show()
	#LoadingScreen.layer = 10
	#LoadingScreen.animation.play("transition")
	#await LoadingScreen.animation.animation_finished
	get_tree().quit()


func _on_resume_game_button_down() -> void:
	Player.set_paused(false)

func _on_controls_button_down() -> void:
	if ControlsList.visible:
		ControlsList.hide()
	else:
		ControlsList.show()

func _on_restart_button_down() -> void:
	if get_tree().paused == true:
		get_tree().paused = false
	#AutoloadMusicManager.music_fade_out(InsideVolcano1FirstArea, 1.5)
	#LoadingScreen.layer = 10
	#AutoloadMusicManager.music_fade_out(InsideVolcano1FirstArea, 1.5)
	AutoloadSceneManager.load_scene(Level1)


func _on_back_to_main_menu_button_down() -> void:
	#AutoloadMusicManager.music_fade_out(InsideVolcano1FirstArea, 1.5)
	#LoadingScreen.layer = 10
	AutoloadSceneManager.load_scene(MainMenu)
