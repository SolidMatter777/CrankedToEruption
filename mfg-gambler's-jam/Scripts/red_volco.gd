extends CharacterBody3D

@export var nav: NavigationAgent3D
@export var SPEED: float
@export var HEALTH: float = 100

func _physics_process(delta: float) -> void:
	if HEALTH <= 0:
		queue_free()
	if not is_on_floor():
		velocity += get_gravity() * delta
	var next_location = nav.get_next_path_position()
	var current_position = global_transform.origin
	var new_velocity = (next_location - current_position).normalized() * SPEED
	var look_pos = nav.target_position
	look_pos.y = global_position.y
	look_at(look_pos, Vector3.UP)
	velocity = velocity.move_toward(new_velocity, 0.25)
	
	move_and_slide()
	
func target_position(target):
	nav.target_position = target

func damaged(_damage: float):
	HEALTH = HEALTH - _damage
