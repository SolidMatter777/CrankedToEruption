extends ItemPurposeComponent

@export var ExplodeTimer: Timer
@export var mesh: MeshInstance3D
@export var collision: CollisionShape3D
@export var AOE: float = 25
@export var damage: float = 50
@export var damagehitmultiplier: float = 2
var USE: bool = false
var ACTIVATED: bool = false

func use_item_2():
	USE = true

func _physics_process(delta: float) -> void:
	if USE:
		mesh.rotate_x(-50)

func _on_fireball_body_entered(body: Node) -> void:
	if body.is_in_group("Enemy") and not ACTIVATED:
		body.damaged(damage * damagehitmultiplier)
	elif body.is_in_group("Enemy") and ACTIVATED:
		body.damaged(damage)
	if USE:
		mesh.scale = Vector3(AOE, AOE, AOE)
		collision.scale = Vector3(AOE, AOE, AOE)
		ACTIVATED = true
		await get_tree().create_timer(1).timeout
		get_parent().queue_free()
