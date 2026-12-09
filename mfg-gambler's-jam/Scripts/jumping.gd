extends State

@export var IdleState: State
@export var MovingState: State
@export var Anim: AnimationPlayer

func enter_state():
	Anim.speed_scale = 0.1
	
func update(delta):
	if target.is_on_floor():
		switch_state.emit(IdleState)
