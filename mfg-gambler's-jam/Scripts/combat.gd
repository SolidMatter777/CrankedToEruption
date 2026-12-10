extends Node3D

@export var target: CharacterBody3D

func _process(delta: float) -> void:
	get_tree().call_group("Enemy", "target_position", target.global_transform.origin)
