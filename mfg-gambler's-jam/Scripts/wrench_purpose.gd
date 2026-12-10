extends ItemPurposeComponent

@export var USE: bool = false

func use_item_2():
	USE = true


func _on_wrench_body_entered(body: Node) -> void:
	if USE:
		
