extends CharacterBody3D

@export var nav: NavigationAgent3D
@export var SPEED: float

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	var next_location = nav.get_next_path_position()
	var current_position = global_transform.origin
	var new_velocity = (next_location - current_position).normalized() * SPEED
	#if nav.target_position == global_position:
		#return
	#else:
		#var CurrentZAxis = global_transform.basis.z
		#look_at(nav.target_position, Vector3.UP)
		#global_transform.basis.z = CurrentZAxis
		#velocity = velocity.move_toward(new_velocity, 0.25)
	
	move_and_slide()
	
func target_position(target):
	nav.target_position = target
