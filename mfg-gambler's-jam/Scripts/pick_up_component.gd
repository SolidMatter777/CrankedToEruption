extends Node3D
class_name PickUpComponent

signal UseItem

@export var Ray: RayCast3D
@export var Hand: Marker3D
@export var HandOccupied: bool = false
@export var HeldItem: Node3D
@export var Player: CharacterBody3D
@export var Camera: Camera3D
@export var ItemContainer: Node3D
@export var TalkLabel: Label
var forward

func _ready() -> void:
	ItemContainer = Player.ItemContainer
	
	
func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_pressed("interact"):
		if Ray.is_colliding():
			var object = Ray.get_collider()
			if object.is_in_group("Item"):
				if HandOccupied:
					Player.EQUIPPED_ITEM = object
					HandOccupied = true
					HeldItem.freeze = false
					HeldItem.reparent(ItemContainer)
					UseItem.connect(HeldItem.use_item_1)
					HeldItem = object
					object.freeze = true
					object.global_transform = Hand.global_transform
					object.reparent(self)
				elif !HandOccupied:
					Player.EQUIPPED_ITEM = object
					HandOccupied = true
					HeldItem = object
					UseItem.connect(HeldItem.use_item_1)
					object.freeze = true
					object.global_transform = Hand.global_transform
					object.reparent(self)
			else:
				if HeldItem:
					HeldItem.freeze = false
					HandOccupied = false
					HeldItem.reparent(ItemContainer)
					forward = -Camera.global_transform.basis.z.normalized()
					HeldItem.linear_velocity = forward * 3
					HeldItem = null
		else:
			if HeldItem:
				HeldItem.freeze = false
				HandOccupied = false
				HeldItem.reparent(ItemContainer)
				forward = -Camera.global_transform.basis.z.normalized()
				HeldItem.linear_velocity = forward * 3
				HeldItem = null
				
	if Input.is_action_just_pressed("shoot"):
		if HeldItem:
			UseItem.emit()
			HeldItem.freeze = false
			HandOccupied = false
			HeldItem.reparent(ItemContainer)
			forward = -Camera.global_transform.basis.z.normalized()
			HeldItem.linear_velocity = forward * HeldItem.ThrowMultiplier
			HeldItem = null


					#TalkLabel.text = "Your hand is occupied, you can't pick it up"
					#await get_tree().create_timer(3).timeout
					#TalkLabel.text = ""
