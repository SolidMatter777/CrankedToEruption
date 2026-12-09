extends State

@export var IdleState: State
@export var JumpingState: State
@export var Anim: AnimationPlayer
var movement: Array[String] = ["forward", "backward", "straferight", "strafeleft"]

func enter_state():
	Anim.speed_scale = 1.5
	

func update(delta):
	for action in movement:
		if Input.is_action_just_released(action):
			switch_state.emit(IdleState)
	if Input.is_action_just_pressed("jump"):
		switch_state.emit(JumpingState)
