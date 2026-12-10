extends ItemPurposeComponent

@export var USE: bool = false
@export var ITEM: Node

func use_item_2():
	USE = true


func _on_wrench_body_entered(body: Node) -> void:
	if USE:
		if body.is_in_group('Enemy'):
			body.damaged(50)
			Item.set_collision_layer_value(3, false)
			Item.set_collision_mask_value(3, false)
