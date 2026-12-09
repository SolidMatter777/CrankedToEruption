extends ItemPurposeComponent

@export var ExplodeTimer: Timer
@export var mesh: MeshInstance3D
var USE: bool

func use_item_2():
	USE = true


func _on_grenade_body_entered(body: Node) -> void:
	if USE:
		mesh.scale = Vector3(25.5, 25.5, 25.5)
		await get_tree().create_timer(0.5).timeout
		mesh.scale = Vector3(1.0, 1.0, 1.0)
func _physics_process(delta: float) -> void:
	if USE:
		print("rotating")
		mesh.rotate_x(-50)
