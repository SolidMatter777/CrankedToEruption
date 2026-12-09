extends State

@export var MovingState: State
@export var JumpingState: State
@export var Anim: AnimationPlayer
var movement: Array[String] = ["forward", "backward", "straferight", "strafeleft"]

func _ready():
	Anim.play("Headbob")

func enter_state():
	Anim.speed_scale = 0.5

func update(delta):
	for action in movement:
		if Input.is_action_pressed(action):
			switch_state.emit(MovingState)
	if Input.is_action_just_pressed("jump"):
		switch_state.emit(JumpingState)

	
