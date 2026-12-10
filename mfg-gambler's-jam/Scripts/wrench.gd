extends RigidBody3D

@export var ThrowMultiplier: float 
@export var ItemPurposeComponent: ItemPurposeComponent

func use_item_1():
	ItemPurposeComponent.use_item_2()
	collision_layer = 3
	collision_mask = 3
