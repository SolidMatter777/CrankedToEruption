extends Node
class_name StateMachine

@export var target: Node
@export var initial_state: State
@export var label: Label

var active_state: State

func _ready():
	for child_state: State in get_children():
		child_state.switch_state.connect(change_state)
	active_state = initial_state
	active_state.enter_state()

func _process(delta: float):
	if active_state:
		active_state.update(delta)
	label.text = str("State: ", active_state.name)
		
func _physics_process(delta: float):
	if active_state:
		active_state.physics_update(delta)

func change_state(new_state: State):
	if new_state == active_state:
		return
	
	if active_state:
		active_state.exit_state()
	
	active_state = new_state
	active_state.enter_state()
	
