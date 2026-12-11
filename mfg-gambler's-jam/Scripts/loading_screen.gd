extends CanvasLayer

signal loading_screen_ready

@export var label: Label
@export var animation: AnimationPlayer
var Number: float = 0

func _ready() -> void:
	await animation.animation_finished
	loading_screen_ready.emit()
	
func _on_progress_changed(newvalue: float) -> void:
	Number += 1
	label.text = str(Number)

func _on_load_finished() -> void:
	animation.play_backwards("transition")
	await animation.animation_finished
	queue_free()
	
	
	
