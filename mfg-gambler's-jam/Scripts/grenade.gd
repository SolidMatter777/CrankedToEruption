extends RigidBody3D

@export var ThrowMultiplier: float 
@export var ExplodeTimer: Timer
@export var ItemPurposeComponent: ItemPurposeComponent

func use_item_1():
	ItemPurposeComponent.use_item_2()
	collision_layer = 2
	collision_mask = 2
