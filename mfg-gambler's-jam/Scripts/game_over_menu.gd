extends Control

@export var LoadingScreen: CanvasLayer
var level1: String = "uid://b8qvhmlh5kcxv"

func _on_restart_button_down() -> void:
	AutoloadSceneManager.load_scene(level1)


func _on_exit_button_down() -> void:
	#LoadingScreen.show()
	#LoadingScreen.layer = 10
	#LoadingScreen.animation.play("transition")
	#await LoadingScreen.animation.animation_finished
	get_tree().quit()
