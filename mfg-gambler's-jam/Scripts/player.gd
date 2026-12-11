extends CharacterBody3D

@export var ItemLabel: Label
@export var PauseMenu: CanvasLayer
@export var GameOver: CanvasLayer
@export var SPEED: float = 8.0
@export var JUMP_VELOCITY: float = 8.0
@export var SENS: float = 0.002
@export var Camera: Camera3D
@export var Alive: bool = true
@export var Ray: RayCast3D
@export var Hand: Marker3D
@export var HandOccupied: bool = false
@export var ItemContainer: Node3D
@export var Crosshair: TextureRect
@export var InsideVolcano1FirstArea: AudioStreamPlayer
@export var CharMesh: MeshInstance3D
@export var	Anim: AnimationPlayer
@export var Listen: bool = false
var pausemenu_on : bool = false

@export var EQUIPPED_ITEM: Node3D


func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	if EQUIPPED_ITEM:
		ItemLabel.text = EQUIPPED_ITEM.name
		
	if Input.is_action_just_pressed("pause"):
		set_paused(not get_tree().paused)
		
	if Alive == false:
		return

	if pausemenu_on:
		return
		
	if Listen:
		return
		
#region movement
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("strafeleft", "straferight", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	move_and_slide()


#endregion

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Alive:
			rotate_y(-event.relative.x * SENS)
			Camera.rotate_x(-event.relative.y * SENS)
			Camera.rotation.x = clamp(Camera.rotation.x, deg_to_rad(-90), deg_to_rad(90))
	
	
func set_paused(value: bool) -> void:
	get_tree().paused = value
	pausemenu_on = value
	PauseMenu.visible = value
	Input.mouse_mode = (
		Input.MOUSE_MODE_VISIBLE if value
		else Input.MOUSE_MODE_CAPTURED
	)
	
	
func die():
	Alive = false
	Anim.stop()
	Anim.play("die")
	Anim.speed_scale = 0.8
	var tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.set_parallel(true)
	tween.tween_property(Camera, "position:y", 4.0, 3.25)
	tween.tween_property(Camera, "position:z", 4.0, 3.25)
	tween.tween_property(Camera, "rotation:x", deg_to_rad(-30.0), 3.25)
	await tween.finished
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	GameOver.show()
	
	
